"""Paint the ground of a whole terrain into one texture, a mega-map, from its heightmap and terrain map.

The mega-map is stretched once over the terrain, by `terrainfu brushes`'s --texture-span, so it shows no repeat
from any height. Its first texel lies at the terrain's north-west corner, where the heightmap's first
pixel lies, and each texel is coloured by the heightmap and the terrain map at its center.

The farmland preset paints the Western Front: a patchwork of fields, most of them in long strips of
crops, fallow, meadow and ploughed earth, in greens, yellows and browns; wet meadow along the rivers,
dark water in them, forest floor under the woods, pale dirt roads, and bare chalky earth on the steepest
slopes. The terrain map's channels are roads (R), woods (G) and rivers (B), as `terrainfu map` writes them.

The alpine preset paints mountains: farmland in the valley floors, giving way up the slopes to pasture, rock on the
cliffs, and woods that are still bare high up in spring. A faint blue in its terrain map, under half and so no water,
is the shingle of a river's bed. --snowline lays snow above a height, in any preset.

No light is painted in: the engine lights the ground, and casts the sun's shadows on it. The colours are
those of an aerial photograph of farmland (FlightGear's uk_countryside textures were measured for them):
saturated greens, straw, and pinkish-brown earth, with wide differences of lightness from field to field.
Each field has its own texture too: mottled patches, rows of crop or furrows that run with its strips,
the pale tramlines of the sprayer, fine grain, and a hedge along most of its edges.

The same seed paints the same land at any size, the finer the sharper, and a finer texture shows what a coarser one
can not hold: at 8192 over cappy's 16 km, a texel is 2 units across, and the rows are sharper, balks of grass part
the strips, headlands run about the fields, bushes and trees stand in the hedges and crowns in the woods, verges and
ruts run along the roads and reeds along the rivers, and the gun pits' floors and paths show.

It may write the mega-map's normal map and specular map too, which the engine finds by their _norm and
_spec suffixes and stores in the layers it gives every material, so that they cost no more memory. They may be
smaller than the texture, which the engine stretches them to as it loads them. The
normal map shows the relief finer than the terrain's cells, which its faces already show: the land's
smaller rises and hollows, the crops' rows and furrows, the hedges and the woods standing above the
fields, and the rivers and roads sunk into them. The specular map shines the water, the roads a little, and the fields and woods hardly at all.

Reading and writing the images needs Pillow, and the rest numpy and scipy.
"""

import sys

import numpy as np

import mapfile
from toolcommon import load_gray, load_rgb, smoothstep

from . import country
from .front import FRONT, Front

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
    # show, from 0 to 1. Summer's greens, the crops', the meadows', the woods' and the hedges', are rich, deep and
    # dark, darker than spring's fresh ones, among the straw and the earth
    "crops": (
      ((172, 152, 104), 0.16, 1.0, 0.7),  # ripe wheat
      ((63, 102, 29), 0.09, 0.7, 0.6),  # green wheat
      ((134, 128, 82), 0.14, 0.8, 0.7),  # oats and barley
      ((47, 84, 21), 0.08, 0.4, 1.0),  # beet and potatoes
      ((64, 110, 31), 0.10, 0.3, 0.1),  # meadow
      ((120, 122, 76), 0.14, 0.2, 0.2),  # fallow
      ((130, 106, 82), 0.12, 0.0, 1.0),  # ploughed loam
      ((170, 150, 120), 0.05, 0.0, 0.9),  # ploughed over chalk
      ((52, 94, 24), 0.06, 0.4, 0.3),  # clover and lucerne
    ),
    "wet_meadow": (63, 108, 40),
    "forest_floor": (34, 62, 20),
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
    "hedge": ((30, 54, 18), 4.5, 3.0),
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
    # what a texel a few units across shows, and a coarser one shows less of or none: the grass verges either side of
    # the roads, their colour and width, in units; the reeds and mud along the rivers' banks; the balks of grass
    # between a field's strips, and their half-width; the headland about each field, where the plough turned, its
    # width and how much paler it is; and the wheel ruts along the roads, how much darker, and how far in from the
    # road's edge they run
    "detail": {
      "verge": ((112, 124, 70), 3.0),
      "bank": ((56, 86, 38), 2.5),
      "balk": ((82, 112, 50), 0.6),
      "headland": (9.0, 0.06),
      "ruts": (0.16, 2.2),
    },
  },
}


# mountains: farmland where the ground is low and gentle, and above that the upland's keys, heights in metres
PRESETS["alpine"] = {
  **PRESETS["farmland"],
  "bare_slope": (60.0, 75.0),  # its cliffs are the upland's rock, not farmland's chalk
  "shingle": (176, 170, 154),  # where the terrain map's blue is faint
  "upland": {
    "height": (350.0, 700.0),  # between which the fields give way to pasture, however gentle the ground
    "slope": (9.0, 18.0),  # and the slopes, in degrees, between which they give way, however low
    "pasture": ((86, 118, 46), (112, 116, 68)),  # pasture low and high
    "high": (1000.0, 1600.0),  # between which it turns from the one to the other
    "rock": (36.0, 50.0),  # the slopes, in degrees, between which bare rock shows
    "rock_colour": (140, 136, 126),
    "conifer": (38, 58, 36),  # fir and pine, patched among the woods from
    "conifers": (700.0, 1100.0),  # between these heights up
    "leaf": None,  # between which the beech woods turn bare, and their colour there
    "bare_woods": (108, 94, 78),
  },
}

# the Somme's chalk in the war, Cappy's: what photographs of the time and of the country today show of it. Its fields
# are narrow strips with pale tracks among them, chalk shows on their rises and damp in their hollows, its villages
# stand in a ring of paddocks and orchards, and its front is white with what the shells threw out. The greens are
# the farmland preset's, which are richer than a photograph's: `terrainfu ground` keys beyond farmland's are
# `country`'s, and `tracks`, `squares` and `row_breaks` here
PRESETS["picardy"] = {
  **PRESETS["farmland"],
  "strips": 0.7,
  "strip_width": (18.0, 52.0),
  "main_crop": 0.62,
  "crops": (
    ((184, 158, 106), 0.15, 1.0, 0.5),  # ripe wheat
    ((63, 102, 29), 0.09, 0.7, 0.5),  # green wheat
    ((164, 146, 98), 0.12, 0.8, 0.6),  # oats and barley, turning
    ((47, 84, 21), 0.08, 0.4, 0.8),  # beet and potatoes
    ((64, 110, 31), 0.10, 0.3, 0.1),  # meadow
    ((120, 122, 76), 0.11, 0.2, 0.2),  # fallow
    ((122, 102, 84), 0.10, 0.0, 1.0),  # ploughed loam
    ((182, 170, 146), 0.05, 0.0, 0.9),  # ploughed over chalk
    ((52, 94, 24), 0.06, 0.4, 0.3),  # clover and lucerne
    ((178, 160, 122), 0.12, 0.1, 0.7),  # stubble
  ),
  "chalk": (196, 188, 166),
  "tramlines": 0.0,  # no sprayer
  "rows": 0.075,
  "row_spacing": (6.0, 8.0),  # work lines, which only the finest texture holds, and only near
  "row_breaks": True,
  # the pale cart tracks along some of the parcels' edges: their colour, half-width, and the share of edges with one
  "tracks": ((198, 188, 162), 1.7, 0.3),
  # a village's square is trodden earth worn into grass, not one pale disc: the grass, and how much of it shows
  "squares": ((104, 112, 62), 0.75),
  "detail": {**PRESETS["farmland"]["detail"], "headland": (13.0, 0.09), "balk": ((122, 122, 84), 0.45)},
  "lie": {
    "chalk": (200, 192, 170),
    "crop_chalk": (146, 138, 92),  # as it shows through a thin crop
    "strength": (0.7, 0.4),  # on bare ground and straw, and on a crop
    "span": 90.0,  # units, across which a rise or a hollow is judged
    "rise": (0.15, 2.2),  # metres above its surroundings from where the chalk begins to show to where it is plain
    "hollow": (0.4, 2.8),  # and below them, from where the damp begins to where it is full
    "damp": (0.80, 0.87, 0.82),  # what damp leaves of each channel
    "blotches": 0.075,
  },
  "girdle": {
    "village": (0.015, 0.07),  # the share of built ground about a place that makes it a little, and all, of a village
    "reach": (9.0, 30.0, 190.0),  # units from the walls: yards, gardens, and a village's paddocks
    "close": 58.0,
    "orchards": 0.45,  # the share of paddocks planted
    "trees": 10.0,
    "hedged": 0.75,
    "paths": 0.3,
    "gardens": ((74, 104, 44), (88, 110, 52), (62, 92, 36), (112, 104, 74), (96, 108, 62), (118, 112, 82)),
    "pasture": (126, 126, 78),
    "orchard": (76, 104, 40),
    "crown": (46, 70, 28),
    "hedge": (48, 68, 30),
    "path": (184, 170, 140),
    "yard": (164, 148, 118),
  },
  "scatter": {
    "cell": 12.0,  # units: a hole at most in each square of them
    "share": 0.09,  # the chance of one at the front's edge
    "reach": 420.0,  # units behind it in which the chance falls to a third
    "radius": (1.8, 5.2),
    "pale": (224, 216, 194),
    "dark": (104, 90, 68),
  },
  "front": {
    **FRONT,
    "earth": ((150, 132, 104), (116, 98, 74), (140, 132, 116), (98, 82, 60)),
    "mud": (84, 70, 52),
    "chalk": (214, 206, 186),
    "lime": (1.5, 1.35),
    "parapet": (8.0, 0.9),
    "water": (100, 102, 88),
    "pools": 0.08,
    "depth": (0.14, 0.23),
    "ragged": 0.45,
    "shine": {"earth": 0.06, "mud": 0.16, "water": 0.5},
  },
}

# the picardy preset's own seasons: its closes and squares turn with the year, and its front stays chalk, which the
# farmland's seasons would brown
PRESETS["picardy"]["seasons"] = {
  "autumn": {
    "chalk": (174, 166, 144),
    "squares": ((100, 98, 62), 0.7),
    "girdle": {
      "pasture": (116, 112, 72),
      "orchard": (108, 100, 48),
      "crown": (116, 80, 36),
      "hedge": (80, 68, 32),
      "gardens": ((96, 96, 52), (112, 92, 62), (88, 70, 50), (130, 108, 80), (104, 98, 60), (136, 120, 88)),
    },
    "front": {"chalk": (200, 192, 170), "lime": (1.5, 1.35), "water": (78, 80, 68), "pools": 0.2},
  },
  "winter": {
    "snow": 0.72,  # less than the farmland's, so that the strips show
    "squares": ((166, 162, 154), 0.8),  # trodden snow
    "scatter": {"pale": (150, 134, 112), "dark": (58, 48, 38)},
    "girdle": {
      "pasture": (108, 104, 84),
      "orchard": (100, 96, 76),
      "crown": (70, 58, 46),
      "hedge": (66, 56, 44),
      "gardens": ((100, 96, 76), (96, 82, 66), (80, 68, 56), (112, 100, 80), (104, 100, 82), (124, 114, 94)),
    },
    "front": {"chalk": (178, 172, 158), "lime": (1.2, 1.1)},
  },
  "spring": {
    "chalk": (192, 182, 158),
    "squares": ((114, 134, 68), 0.75),
    "girdle": {
      "pasture": (112, 138, 74),
      "orchard": (100, 134, 62),
      "crown": (132, 158, 100),  # apple and pear in blossom
      "hedge": (66, 100, 42),
      "gardens": ((100, 144, 58), (132, 168, 86), (84, 122, 46), (112, 86, 62), (120, 148, 80), (146, 124, 96)),
    },
    "front": {"chalk": (204, 196, 174), "lime": (1.5, 1.35), "water": (92, 96, 82), "pools": 0.2},
  },
}

# what each season changes of the alpine preset's upland
UPLAND_SEASONS = {
  "summer": {},
  "spring": {"pasture": ((100, 146, 58), (146, 132, 88)), "leaf": (650.0, 1050.0)},
  "autumn": {"pasture": ((122, 118, 62), (138, 112, 70)), "leaf": (1200.0, 1600.0), "bare_woods": (112, 82, 52)},
  "winter": {"pasture": ((112, 108, 82), (116, 106, 88)), "leaf": (0.0, 1.0), "bare_woods": (96, 86, 76)},
}

# and of the farmland in its valleys: in spring mostly meadow, young wheat and vines just breaking, little plough
VALLEY_SEASONS = {
  "spring": {
    "water": (66, 118, 122),  # snow melt over limestone
    # new leaf, a tree and a stand at a time, among what is not yet out
    "woods_palette": ((78, 114, 46), (110, 140, 60), (62, 94, 40), (128, 138, 78), (92, 104, 58), (104, 96, 68)),
    "crops": (
      ((96, 150, 60), 0.30, 0.2, 0.1),  # meadow
      ((126, 164, 82), 0.14, 0.2, 1.0),  # young wheat
      ((104, 150, 64), 0.12, 0.3, 0.7),  # wheat
      ((128, 126, 84), 0.22, 0.6, 1.0),  # vines, just breaking, in rows
      ((132, 108, 82), 0.12, 0.0, 1.0),  # ploughed for maize
      ((86, 140, 58), 0.10, 0.3, 0.3),  # clover
    ),
  },
}

# how far above its spring height --snowline lies in each season; summer has none, and winter's is everywhere
SNOWLINE_RISE = {"spring": 0.0, "autumn": 600.0}
SNOW_WHITE = (232, 236, 242)

SEASONS = ("summer", "autumn", "winter", "spring")

# what each season changes of the farmland preset, which is summer's. A key replaces the preset's; "front", "shine"
# and "detail" change some of theirs. Only a season's own keys are here, and the preset's seed is its own for every
# season, so that the fields, strips and hedges lie where they do in summer, and are only otherwise coloured.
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
    "detail": {"verge": ((124, 118, 74), 3.0), "bank": ((88, 82, 52), 2.5), "balk": ((118, 112, 72), 0.6)},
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
    # the verges, banks and balks lie under the snow, and the ruts are trodden darker into it
    "detail": {"verge": ((118, 112, 92), 3.0), "bank": ((86, 82, 70), 2.5), "balk": ((112, 108, 86), 0.6),
               "ruts": (0.26, 2.2)},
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
    "detail": {"verge": ((106, 140, 72), 3.0), "bank": ((70, 112, 58), 2.5), "balk": ((100, 146, 66), 0.6)},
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
  merged = ("shine", "front", "detail")
  out = {**preset, **{k: v for k, v in changes.items() if k not in merged}}
  for k in merged:
    out[k] = {**preset[k], **changes.get(k, {})}
  # a preset's own seasons, over these: the keys of its own, and what of the front's is its country's in any weather
  for key, value in preset.get("seasons", {}).get(season, {}).items():
    out[key] = {**out[key], **value} if isinstance(value, dict) else value
  if "upland" in preset:
    out.update(VALLEY_SEASONS.get(season, {}))
    out["upland"] = {**preset["upland"], **UPLAND_SEASONS[season]}
  out["season"] = season
  return out


class GroundError(ValueError):
  pass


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


def blobs(rng, pixels: int, size: float, wavelength: float):
  """Smooth noise from about -1 to 1, with round features about `wavelength` units across, as `noise` has, but filtered
  from white noise at the texels: at a few texels across, `noise`'s grid beats with theirs in a plaid, and this is
  round however fine. It is drawn anew for each size, so it is for details that only the finest sizes show."""
  from scipy.ndimage import gaussian_filter
  field = gaussian_filter(rng.standard_normal((pixels, pixels), dtype=np.float32), 0.3 * wavelength * pixels / size)
  return field / np.float32(2.5 * field.std())


def shows(period, texel: float):
  """How plainly a pattern that repeats every `period` units, or a noise whose features are half that across, shows
  in texels `texel` units across, from 0 to 1: not at all within 2.5 texels, near where it would alias, and fully from
  3.5. The ground's finest details fade in by it, so that a coarser texture has none of their aliasing, and a finer one
  paints the same land with more of it."""
  return smoothstep(2.5, 3.5, period / texel)


def cover(distance, half: float, texel: float):
  """How much of a texel `texel` units across a line covers, `half` units either side of its middle, at the texel's
  distance from its middle, in units: their overlap, so that a line narrower than a texel covers it only in part."""
  d = np.abs(distance)
  return (np.clip(np.minimum(d + 0.5 * texel, half) - np.maximum(d - 0.5 * texel, -half), 0.0, None) / texel).astype(np.float32)


def edge_distance(density, texel: float, level: float = 0.5):
  """The distance, in units, of each texel from the edge of where a smooth density at the texels is `level` or more:
  negative within it and positive without. Within a texel or so of the edge the density says where it lies, finer than
  a texel; farther off the distance is to the texels beside it, smoothed, so that what runs along the edge follows it,
  not the texels' steps."""
  from scipy.ndimage import distance_transform_edt, gaussian_filter
  within = density >= level
  if not within.any() or within.all():
    return np.full(density.shape, -1e4 if within.any() else 1e4, dtype=np.float32)
  # the edge lies half way between a texel within and the one beside it without
  d = distance_transform_edt(~within).astype(np.float32)
  d -= distance_transform_edt(within).astype(np.float32)
  d -= np.where(within, -0.5, 0.5).astype(np.float32)
  # and near it, where the density falls through the level, by as much as it falls in a texel
  south, east = np.gradient(density.astype(np.float32))
  slope = np.hypot(south, east)
  del south, east
  near = (level - density) / np.maximum(slope, 1e-6)
  d = np.where((np.abs(near) < 1.5) & (slope > 1e-3), near, d)
  del near, slope
  return gaussian_filter(d, 0.5) * np.float32(texel)


def resample(image, pixels: int):
  """An image at a texture's texels, bilinearly at the texels of another, `pixels` square, over the same extent."""
  from scipy.ndimage import map_coordinates
  k = ((np.arange(pixels) + 0.5) * image.shape[0] / pixels - 0.5).astype(np.float32)
  r, c = np.meshgrid(k, k, indexing="ij")
  return map_coordinates(image, (r, c), order=1, mode="nearest").astype(np.float32)


def shrink(image, k: int):
  """An image at a texture's texels, each square of k by k of them averaged, for a texture k times coarser."""
  if k == 1:
    return image
  n = image.shape[0] // k
  return image.reshape(n, k, n, k, *image.shape[2:]).mean(axis=(1, 3), dtype=np.float32)


def ice_sheet(seed: int, pixels: int, big: float, share: float):
  """How much of the water is ice, from 0 to 1: patches of it, about `share` of the whole, the same for the texture
  and its specular map."""
  rng = np.random.default_rng(seed + 53)
  return smoothstep(-0.1, 0.2, noise(rng, pixels, big, 90.0) + 2.0 * (share - 0.5) + 0.25 * noise(rng, pixels, big, 25.0))


class Parcels:
  """Land cut into parcels about points jittered from a grid `spacing` units apart, over a terrain `size` across.

  The first thing it draws from `rng` is the points, so that the same seed cuts the same parcels for whatever draws
  from it after: `terrainfu ground`'s fields, and `terrainfu detail`'s hedgerows along their edges."""

  def __init__(self, rng, size, spacing):
    self.spacing = spacing
    self.lo = (int(np.floor(-size[0] / 2 / spacing)) - 2, int(np.floor(-size[1] / 2 / spacing)) - 2)
    self.span = (int(np.ceil(size[0] / spacing)) + 5, int(np.ceil(size[1] / spacing)) + 5)
    self.jitter = rng.uniform(0.1, 0.9, (2, self.span[1], self.span[0])).astype(np.float32)

  def nearest(self, x, y):
    """Of the parcels at each point, the nearest's and the next's grid cells and points, as (cx, cy, px, py), the
    points in units of the spacing, and the distance to the edge between them, in units."""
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
    (cx1, cy1, px1, py1), (cx2, cy2, px2, py2) = best_xy, second_xy
    apart = np.hypot(px2 - px1, py2 - py1)
    edge = (second - best) / (2 * np.maximum(apart, 1e-6)) * self.spacing
    return best_xy, second_xy, edge


class Fields(Parcels):
  """The fields: parcels of land around jittered points, most of them farmed in strips of one crop each.

  Strips run with the lie of the land, which turns slowly from parcel to parcel. Each parcel grows a few
  crops, and each strip one of them, by a hash of the parcel and the strip. Where a texel straddles the
  edge of a strip or of a parcel, it takes the colours on either side as they cover it, so that the edges
  are smooth rather than stepped.
  """

  def __init__(self, rng, size, preset):
    from scipy.ndimage import gaussian_filter
    super().__init__(rng, size, preset["parcel"])
    self.preset = preset
    shape = (self.span[1], self.span[0])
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
    edge, the point's distance across its rows, the rows' spacing and the parcel's tint, from -1 to 1;
    the distance to the edge of its strip, in units, or 1e4 if it is not farmed in strips; and, on one side of each
    edge alone, a number from 0 to 1 that the edge's points share, or 2, by which a track runs beside some edges."""
    (cx1, cy1, _, _), (cx2, cy2, _, _), edge = self.nearest(x, y)
    cover = np.clip(0.5 + edge / texel, 0.5, 1.0)[..., None]
    blend = self.parcel(cx1, cy1, x, y, texel) * cover + self.parcel(cx2, cy2, x, y, texel) * (1 - cover)
    theta = self.angle[cy1, cx1]
    across = x * np.cos(theta) + y * np.sin(theta)
    width = self.width[cy1, cx1]
    frac = np.mod(across / width + self.phase[cy1, cx1], 1.0)
    gap = np.where(self.striped[cy1, cx1], np.minimum(frac, 1.0 - frac) * width, 1e4)
    one, two = cy1.astype(np.int64) * self.span[0] + cx1, cy2.astype(np.int64) * self.span[0] + cx2
    shared = (((np.minimum(one, two) * 73856093) ^ (np.maximum(one, two) * 19349663)) & 0x7fffffff) % 1000 / 1000.0
    extra = np.stack((edge, across, self.spacings[cy1, cx1], self.tint[cy1, cx1], gap,
                      np.where(one < two, shared, 2.0)), axis=-1)
    return np.concatenate((blend, extra.astype(np.float32)), axis=-1)


GARDEN = 9.0  # the width of a back garden's plot, in units
PAVEMENT = 5.0  # the width of a pavement beside a street of a city of gardens


def gardens(xs, ys, preset: dict, seed: int):
  """The colours of back gardens at the texels whose centres are at `xs` by `ys`, from 0 to 255: plots of lawn and of
  the season's crops, a few strides across, on a grid that lies askew."""
  x, y = np.meshgrid(xs, ys)
  cos, sin = 0.94, 0.34
  u, v = (x * cos + y * sin) / GARDEN, (y * cos - x * sin) / GARDEN
  # each row of plots starts where it will, so that no line runs across them all
  row = np.floor(v).astype(np.int64)
  col = np.floor(u + ((row * 2654435761) % 997) / 997.0).astype(np.int64)
  mixed = ((col * 73856093) ^ (row * 19349663) ^ (seed * 83492791)) & 0x7fffffff
  palette = np.array([preset["wet_meadow"]] * len(preset["crops"]) + [crop[0] for crop in preset["crops"]], dtype=np.float32)
  shade = 0.86 + ((mixed // 7) % 29) / 100.0
  return palette[mixed % len(palette)] * shade[..., None]


def keep_off(paths):
  """What no shell hole falls on and no paddock lies on: the airfields, as (x0, y0, x1, y1), and the gun pits, of
  the scenario files that hold them, each a little larger than itself."""
  boxes = []
  for path in paths:
    for entity in mapfile.read_map(path):
      name = entity.classname
      gun = name.startswith(("func_artillery", "func_flak", "func_machine_gun"))
      if not gun and not name.startswith("func_aerodrome"):
        continue
      origin = [float(v) for v in entity.keys.get("origin", "0 0 0").split()]
      if gun:
        boxes.append((origin[0] - 22.0, origin[1] - 22.0, origin[0] + 22.0, origin[1] + 22.0))
      elif "mins" in entity.keys and "maxs" in entity.keys:
        mins, maxs = ([float(v) for v in entity.keys[k].split()] for k in ("mins", "maxs"))
        boxes.append((origin[0] + mins[0] - 30.0, origin[1] + mins[1] - 30.0,
                      origin[0] + maxs[0] + 30.0, origin[1] + maxs[1] + 30.0))
  return boxes


def kept_mask(boxes, size, pixels: int):
  """A mask of the boxes at `pixels` square, from the terrain's north-west corner."""
  out = np.zeros((pixels, pixels), dtype=bool)
  for x0, y0, x1, y1 in boxes:
    c0, c1 = (int((v + size[0] / 2) / size[0] * pixels) for v in (x0, x1))
    r0, r1 = (int((size[1] / 2 - v) / size[1] * pixels) for v in (y1, y0))
    out[max(r0, 0):max(r1 + 1, 0), max(c0, 0):max(c1 + 1, 0)] = True
  return out


def ground(heights, terrain, size, z_range, pixels: int, preset: dict, seed: int, front=None, city=None,
           garden_city=None, snowline=None, buildings=None, boxes=()):
  """The mega-map, `pixels` square, as an array of RGB from 0 to 1; the height of the crops, their rows
  and the hedges at its texels, in units; and the terrain map's roads, woods and rivers at them, as the
  woods are painted, or None without a terrain map.

  `front` is a mask of no man's land over the terrain's extent, as `terrainfu front` draws: wherever it is
  white the fields give way to cratered, trench-cut earth, and the crops' height to the craters', and the
  woods to stumps. The `Front` painted is then a fourth of the terrain's maps returned, for `relief`.

  The same seed paints the same land at any size: every random number is drawn from the world, not from the
  texels, or else from a stream of its own that nothing after it draws from. A finer texture shows what a coarser
  one can not hold, as `shows` fades it in: finer mottling, sharper rows, balks between the strips, headlands,
  bushes and trees along the hedges, crowns in the woods, verges along the roads, ruts in them and reeds along the
  rivers. At 8192 over cappy's 16 km, a texel is 2 units across.

  `snowline` is the height in metres above which snow lies in spring; the season's preset raises it, or has none.
  `buildings`, as `chart.read_buildings` reads them from the .map, and `boxes`, as `keep_off` reads the airfields and
  gun pits, are for a preset that paints what lies about a village and behind the front (see `country`)."""
  from scipy.ndimage import gaussian_filter
  rng = np.random.default_rng(seed)
  sx, sy = size
  lo, hi = z_range
  big = max(sx, sy)
  detail = preset["detail"]

  def own(k: int):
    """A stream of random numbers of a detail's own, so that whether a size draws it moves nothing else."""
    return np.random.default_rng([seed, 71, k])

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
  headlands = np.empty((pixels, pixels), dtype=np.float32)
  tracks = preset.get("tracks")
  track = np.empty((pixels, pixels), dtype=np.float32) if tracks else None
  balk_colour, balk = detail["balk"]
  balk_colour = np.array(balk_colour, dtype=np.float32) / 255.0
  headland, paler = detail["headland"]

  def ridges(turns, spacing):
    """The rows' profile at points `turns` rows across them, `spacing` units apart: a wave, sharpened by its
    harmonics where the texels can hold them."""
    phase = 2 * np.pi * turns
    out = np.cos(phase)
    for k, weight in ((2, 0.5), (3, 0.25)):
      sharp = shows(spacing / k, texel)
      if sharp.any():
        out += weight * sharp * np.cos(k * phase)
    return out

  for row in range(0, pixels, 256):
    x, y = np.meshgrid(xs, ys[row:row + 256])
    f = farm.colour(x, y, texel)
    band = slice(row, row + 256)
    colour[band], crops[band], edges[band] = f[..., :3], f[..., 3], f[..., 5]
    amplitude[band] = 0.7 + 0.5 * f[..., 8]
    # rows run with the strips, a crop's as ridges, a ploughed field's as furrows; the sprayer's
    # tramlines run every eighth row, in the crops that stand
    turns = f[..., 6] / f[..., 7]
    # but about the field's edge, in its headland, where the plough turned, they run along the edge
    head = np.clip(0.5 + (headland - f[..., 5]) / texel, 0.0, 1.0)
    furrows[band] = f[..., 4] * (ridges(turns, f[..., 7]) * (1 - head) + ridges(f[..., 5] / f[..., 7], f[..., 7]) * head)
    tramlines[band] = (f[..., 4] * smoothstep(0.9, 1.0, np.cos(2 * np.pi * turns / 8)) * np.minimum(1.0, f[..., 3] * 2)
                       * (1 - head))
    headlands[band] = head
    if preset.get("row_breaks"):
      # rows closer than a texel can hold fade, rather than alias
      furrows[band] *= shows(f[..., 7], texel).astype(np.float32)
    if tracks:
      # a cart track a little way in from one side of the edge, where a hedge does not stand over it
      _, half, share = tracks
      track[band] = cover(f[..., 5] - 6.5, half, texel) * (f[..., 10] < share)
    # a balk of grass between strips, which a coarse texel shows faintly, or not at all
    lie = cover(f[..., 9], balk, texel) * 0.8
    colour[band] += (balk_colour - colour[band]) * lie[..., None]
  del x, y, f, turns, head, lie

  vary = 1.0 + preset["variation"] * (noise(rng, pixels, big, 1200.0) + 0.5 * noise(rng, pixels, big, 250.0))
  colour *= vary[..., None]
  del vary

  # the finest noise, crowns and clods a few units across, where the texels can hold it, mottling the fields, the
  # hedges and the woods
  fine = None
  if shows(7.0, texel) > 0:
    fine = blobs(own(1), pixels, big, 3.5) * np.float32(shows(7.0, texel))

  # the fields' own texture: patches of lighter, warmer, drier ground and darker, greener, damper, then
  # fine grain, each field with a strength of its own
  mottle = 0.5 * noise(rng, pixels, big, 500.0) + 0.8 * noise(rng, pixels, big, 150.0) + \
           0.6 * noise(rng, pixels, big, 45.0) + 0.4 * noise(rng, pixels, big, 14.0)
  if shows(14.0, texel) > 0:
    mottle += 0.3 * np.float32(shows(14.0, texel)) * noise(own(2), pixels, big, 7.0)
  if fine is not None:
    mottle += 0.25 * fine
  mottle *= preset["mottle"] * amplitude
  del amplitude
  # the grain is a texel's own, and so a stream's own, so that it moves nothing drawn after it
  grain = gaussian_filter(own(0).standard_normal((pixels, pixels), dtype=np.float32), 0.6)
  grain *= preset["grain"] / grain.std()
  light = 1.0 + mottle + grain + preset["rows"] * furrows + preset["tramlines"] * tramlines + paler * headlands
  warm = 0.2 * mottle
  colour[..., 0] *= light + warm
  colour[..., 1] *= light
  colour[..., 2] *= light - warm
  del mottle, grain, light, warm, headlands
  if preset.get("row_breaks"):
    furrows *= smoothstep(-0.45, 0.35, noise(own(6), pixels, big, 45.0))
  crops += preset["row_relief"] * furrows
  snow = preset.get("snow", 0.0)
  rows = furrows if snow else None
  del furrows, tramlines

  def paint(where, rgb):
    nonlocal colour
    colour += (np.asarray(rgb, dtype=np.float32) / 255.0 - colour) * where[..., None]

  # the chalk on the rises, the damp in the hollows, and a crop's blotches
  if "lie" in preset:
    country.lie(colour, heights, size, z_range, preset, seed)
  if tracks:
    paint(track * 0.85, tracks[0])
    crops *= 1.0 - 0.6 * track
    del track

  # a hedge along the edges of the parcels, with gaps; where the texels can hold them, its bushes swell and narrow it
  hedge_colour, half, tall = preset["hedge"]
  width = half
  if shows(12.0, texel) > 0:
    width = half * (1.0 + 0.25 * np.float32(shows(12.0, texel)) * noise(own(3), pixels, big, 6.0))
  standing = smoothstep(-0.6, 0.0, noise(rng, pixels, big, 300.0))
  hedge = smoothstep(width, 0.45 * width, edges) * standing
  hedge *= 0.8 + 0.2 * noise(rng, pixels, big, 20.0)
  del width
  # and trees grow out of it here and there, crowns darker and a little wider than it, and taller
  trees = np.zeros_like(hedge)
  if shows(18.0, texel) > 0:
    trees += smoothstep(0.35, 0.6, noise(own(4), pixels, big, 9.0)) * smoothstep(2.2 * half, 1.0 * half, edges) * standing
    trees *= np.float32(shows(18.0, texel))
  del standing
  paint(hedge * 0.9, hedge_colour)
  paint(trees * 0.92, np.asarray(hedge_colour) * 0.85)
  if fine is not None:
    colour *= (1.0 + 0.3 * np.maximum(hedge, trees) * fine)[..., None]
  crops += hedge * tall + trees * 2.0 * tall
  hedged = np.maximum(hedge, trees) if snow else None
  del edges, hedge, trees

  # the slope of the ground, in degrees
  h, w = heights.shape
  gy, gx = np.gradient(lo + (hi - lo) * heights, sy / (h - 1), sx / (w - 1))
  slope = at_texels(np.degrees(np.arctan(np.hypot(gx, gy))), pixels)
  paint(smoothstep(*preset["bare_slope"], slope) * 0.7, preset["chalk"])

  # what goes by the ground's height: the upland of a mountain preset, and snow above a snowline. Its noise has a stream
  # of its own, so that it moves nothing else
  upland = preset.get("upland")
  rise = SNOWLINE_RISE.get(preset.get("season", "summer")) if snowline is not None else None
  rock = line = None
  if upland or rise is not None:
    urng = np.random.default_rng(seed + 53)
    level = at_texels(lo + (hi - lo) * heights, pixels)
    broad = noise(urng, pixels, big, 600.0)
    rough = noise(urng, pixels, big, 90.0)
    # how far a slope faces north, where snow holds on lower
    north = at_texels(gy / np.sqrt(gx * gx + gy * gy + 1.0), pixels)

  def mix(rgb, amount):
    nonlocal colour
    colour += (rgb - colour) * amount[..., None]

  def shade(name):
    return np.asarray(upland[name], dtype=np.float32) / 255.0

  if upland:
    pasture = np.maximum(smoothstep(*upland["height"], level + 120.0 * broad),
                         smoothstep(*upland["slope"], slope + 3.0 * rough)).astype(np.float32)
    low, high = np.asarray(upland["pasture"], dtype=np.float32) / 255.0
    grass = low + (high - low) * smoothstep(*upland["high"], level + 150.0 * broad)[..., None]
    grass *= (1.0 + 0.11 * noise(urng, pixels, big, 170.0) + 0.07 * noise(urng, pixels, big, 30.0))[..., None]
    mix(grass, pasture * 0.95)
    crops *= 1.0 - pasture
    del grass
    rock = smoothstep(*upland["rock"], slope + 5.0 * rough).astype(np.float32)
    strata = 1.0 + 0.13 * noise(urng, pixels, big, 45.0) + 0.08 * noise(urng, pixels, big, 12.0)
    mix(shade("rock_colour") * strata[..., None], rock * 0.95)
    del strata, pasture
  if rise is not None:
    s = snowline + rise
    line = smoothstep(s - 180.0, s + 260.0, level + 190.0 * broad + 90.0 * rough + 260.0 * north).astype(np.float32)
    line *= 1.0 - 0.8 * smoothstep(40.0, 55.0, slope + 6.0 * rough)
    white_line = np.asarray(SNOW_WHITE, dtype=np.float32) / 255.0

  # snow, laid after the fields' colours and their texture, so that their strips, furrows and hedges show faintly
  # through it, and not so thickly on the steepest slopes; the seasons' own noise has a stream of its own, so that they
  # paint the fields as summer does
  srng = np.random.default_rng(seed + 31)
  lay_snow = None
  if snow:
    white = np.array(preset["snow_colour"], dtype=np.float32) / 255.0
    cover_ = snow * (1.0 - 0.65 * smoothstep(26.0, 44.0, slope)) * (0.94 + 0.06 * noise(srng, pixels, big, 160.0))
    cover_ = (cover_ * (1.0 - 0.55 * hedged)).astype(np.float32)
    drift = 1.0 + 0.025 * noise(srng, pixels, big, 40.0) + 0.04 * rows
    del hedged, rows

    def lay_snow():
      nonlocal colour
      colour += (white * drift[..., None] - colour) * cover_[..., None]
  elif line is not None:
    white = white_line
    drift_line = 1.0 + 0.025 * noise(urng, pixels, big, 40.0)

    def lay_snow():
      mix(white * drift_line[..., None], line * 0.97)
  del slope

  # what stands out of snow of the villages' ground and the shell holes
  through = np.zeros((pixels, pixels), dtype=np.float32) if snow and ("girdle" in preset or "scatter" in preset) else None
  if "girdle" in preset and buildings:
    airfields = [b for b in boxes if b[2] - b[0] > 100.0]
    beds = {"wet_meadow": preset["girdle"]["gardens"][0], "crops": [(c,) for c in preset["girdle"]["gardens"][1:]]}
    country.girdle(colour, crops, buildings, size, preset, seed, lambda x, y: gardens(x, y, beds, seed),
                   kept_mask(airfields, size, 2048) if airfields else None, through)
  if "scatter" in preset and front is not None:
    keep = kept_mask(boxes, size, 2048)
    if terrain is not None:
      from scipy.ndimage import maximum_filter
      at = ((np.arange(2048) + 0.5) / 2048 * terrain.shape[0]).astype(np.int64)
      keep |= maximum_filter((terrain[..., 0] > 0.2) | (terrain[..., 2] > 0.2), size=max(3, terrain.shape[0] // 512) | 1)[at][:, at]
    if buildings:
      from scipy.ndimage import maximum_filter
      keep |= maximum_filter(country.footprints(buildings, size, 2048), size=max(3, int(round(30.0 * 2048 / size[0])) | 1))
    country.holes(colour, crops, front, keep, size, preset, seed, through)
  if through is not None:
    cover_ *= 1.0 - through
    del through

  if terrain is None and front is not None:
    terrain = np.zeros((2, 2, 3), dtype=np.float32)
  if terrain is None and lay_snow:
    lay_snow()
  if terrain is not None:
    scene = at_texels(terrain, pixels)
    roads, woods, rivers = scene[..., 0], scene[..., 1], scene[..., 2]
    banks = np.clip(gaussian_filter(rivers, 20.0 * pixels / sx) * 4.0, 0.0, 1.0)
    paint(banks * 0.8, preset["wet_meadow"])
    del banks
    if "shingle" in preset:
      bed = smoothstep(0.1, 0.2, rivers) * (1.0 - smoothstep(0.42, 0.55, rivers))
      paint(bed * (0.82 + 0.18 * noise(np.random.default_rng(seed + 59), pixels, big, 14.0)), preset["shingle"])
      del bed
    # a city of gardens has them in the fields' place, under any snow
    if garden_city is not None:
      inside = at_texels(garden_city, pixels)
      for row in range(0, pixels, 256):
        band = slice(row, row + 256)
        colour[band] += (gardens(xs, ys[band], preset, seed) / 255.0 - colour[band]) * (inside[band] * 0.92)[..., None]
      del inside
    # the roads' and the rivers' edges, as distances, so that their own edges are as crisp as a texel, and a grass verge
    # runs along the roads and reeds and mud along the rivers, under any snow. The terrain map draws a road a pixel or
    # two wide, which at a texel a few units across shows its steps, and narrows where it falls between two columns
    # or rows of pixels: blurred over three quarters of a pixel, and taken where that is 0.36, it runs smoothly, as
    # wide whichever way it runs, a little wider than where the map's red is a half: 11 units at cappy's 2048 pixels.
    # The rivers are wide enough to keep a half of their blue, where `terrainfu brushes` carves their water
    road_edge = edge_distance(at_texels(gaussian_filter(terrain[..., 0], 0.75), pixels, order=3), texel, 0.36)
    river_edge = edge_distance(at_texels(terrain[..., 2], pixels, order=3), texel)
    verge_colour, verge = detail["verge"]
    paint(cover(road_edge - verge / 2, verge / 2, texel) * 0.75, verge_colour)
    bank_colour, bank = detail["bank"]
    paint(cover(river_edge - bank / 2, bank / 2, texel) * 0.8, bank_colour)
    if lay_snow:
      lay_snow()
    # the terrain map keeps its woods off the roads and rivers that cross them, but the forest floor runs
    # on under their edges, so that the water and the roads, painted over it, meet it without a seam
    from scipy.ndimage import maximum_filter
    near = np.maximum(roads, rivers) > 0.02
    woods = np.where(near, maximum_filter(woods, size=7), woods)
    del near
    # crowns stand out of a wood's edge, and gaps open in it, where the texels can hold them
    if shows(16.0, texel) > 0:
      ragged = noise(own(5), pixels, big, 8.0) * np.float32(shows(16.0, texel))
      woods = np.clip(woods + 0.8 * woods * (1.0 - woods) * ragged, 0.0, 1.0)
      del ragged
    if front is not None:
      # no fields, hedges or woods in no man's land: the earth is painted over them, after the woods and
      # before the roads and water, which cross it
      shelled = Front(front, size, pixels, preset, seed, woods, rivers)
      woods = woods * (1.0 - shelled.alpha)
    canopy = smoothstep(0.3, 0.7, woods)
    paint(canopy * (0.85 + 0.15 * noise(rng, pixels, big, 60.0)), preset["forest_floor"])
    # the rest of the city, where only a part of it is gardens
    paved = None if city is None or garden_city is city else city if garden_city is None else \
        np.where(garden_city > 0.5, 0.0, city)
    if garden_city is not None:
      # its pavements, along the streets, trodden clear of most of any snow
      paving = np.asarray(preset.get("city", (176, 166, 146)), dtype=np.float32)
      if snow:
        paving = paving + (np.asarray(preset["snow_colour"], dtype=np.float32) - paving) * 0.35
      paint(at_texels(garden_city, pixels) * (1.0 - woods) * cover(road_edge - PAVEMENT / 2, PAVEMENT / 2, texel) * 0.9,
            paving)
    if paved is not None:
      # a city's ground: paved, sandy brown and light grey like its roads, over the fields and the gardens, but
      # not the parks, which are woods, nor the roads and water, which are painted after
      inside = at_texels(paved, pixels)
      paint(inside * (1.0 - woods) * 0.95, preset.get("city", (176, 166, 146)))
    if upland:
      woods_high = canopy * (1.0 - 0.7 * rock)
      if upland["leaf"]:
        mix(shade("bare_woods"), 0.9 * woods_high * smoothstep(*upland["leaf"], level + 150.0 * broad))
      firs = smoothstep(0.05, 0.45, noise(urng, pixels, big, 260.0) + 0.3 * noise(urng, pixels, big, 70.0))
      mix(shade("conifer"), 0.85 * woods_high * firs * smoothstep(*upland["conifers"], level + 150.0 * broad))
      del woods_high, firs
    if "woods_palette" in preset:
      # the crowns turn, a tree at a time and a stand at a time
      palette = np.array(preset["woods_palette"], dtype=np.float32) / 255.0
      at = np.clip(0.5 + 0.5 * (0.8 * noise(srng, pixels, big, 110.0) + 0.5 * noise(srng, pixels, big, 400.0)), 0.0, 1.0)
      at *= len(palette) - 1
      first = np.minimum(at.astype(np.int32), len(palette) - 2)
      turned = palette[first] + (palette[first + 1] - palette[first]) * (at - first)[..., None]
      colour += (turned - colour) * (canopy * 0.92)[..., None]
      del at, first, turned
    # the crowns, dappled, and where the texels can hold them, a crown at a time
    dapple = 0.35 * noise(rng, pixels, big, 18.0) + 0.2 * noise(rng, pixels, big, 7.0)
    if fine is not None:
      dapple += 0.3 * fine
    colour *= (1.0 + canopy * dapple)[..., None]
    del dapple
    if snow:
      # snow among the bare trees, in specks
      speck = smoothstep(-0.2, 0.5, noise(srng, pixels, big, 9.0) + 0.4 * noise(srng, pixels, big, 3.0))
      colour += (white - colour) * (canopy * preset["woods_snow"] * speck)[..., None]
      del speck
    elif line is not None:
      # above the snowline the woods stand out of the snow, which lies in specks among them
      speck = smoothstep(-0.3, 0.4, noise(urng, pixels, big, 9.0) + 0.4 * noise(urng, pixels, big, 3.0))
      mix(white, canopy * line * 0.6 * speck)
      del speck
    del canopy
    paved = np.clip(0.5 - road_edge / texel, 0.0, 1.0)
    if front is not None:
      colour += (shelled.colour - colour) * shelled.alpha[..., None]
      if line is not None:  # snow lies on no man's land too, thinner, its craters showing through
        mix(white, shelled.alpha * line * 0.62)
      crops *= 1.0 - shelled.alpha
      crops += shelled.height
      # a road through the front is churned, and broken by craters, but still shows
      track = paved * (1.0 - 0.7 * shelled.alpha)
      del shelled.colour
    else:
      track = paved
    del paved
    # the wheels wear two darker lanes along a road, a little in from its edges, with its crown between them, where
    # the texels are finer than the lanes lie in from the edge; but not about a village's square, which is no road
    road = np.array(preset["road"], dtype=np.float32) / 255.0
    darker, inset = detail["ruts"]
    worn = np.ones(track.shape, dtype=np.float32)
    rutted = smoothstep(1.5, 1.0, texel / inset)
    if rutted > 0:
      widest = maximum_filter(np.maximum(-road_edge, 0.0), size=max(3, int(round(12.0 / texel)) | 1))
      lanes = smoothstep(9.0, 6.5, widest) * rutted
      del widest
      worn -= lanes * darker * cover(road_edge + inset, 0.8, texel)
      worn += lanes * 0.05 * smoothstep(inset + 1.0, inset + 2.0, -road_edge)
      del lanes
    if preset.get("ruts"):
      # a road in snow is a dark, trodden line, ruts darker and lighter by turns
      worn *= np.clip(1.15 - preset["ruts"] * (0.5 + 0.9 * noise(srng, pixels, big, 5.0) + 0.5 * noise(srng, pixels, big, 30.0)),
                      1.15 - preset["ruts"], 1.15)
    colour += (road * worn[..., None] - colour) * track[..., None]
    if "girdle" in preset:
      # a road is flat where it runs through a village's closes, whose hedges and trees would else shade it
      crops *= 1.0 - np.clip(track, 0.0, 1.0)
    if "squares" in preset:
      grass, share = preset["squares"]
      square = smoothstep(9.0, 13.0, maximum_filter(np.maximum(-road_edge, 0.0), size=max(3, int(round(12.0 / texel)) | 1)))
      patch = smoothstep(-0.35, 0.45, noise(own(7), pixels, big, 13.0) + 0.5 * noise(own(8), pixels, big, 5.0))
      paint((square * track * patch * share).astype(np.float32), grass)
      del square, patch
    del worn, road_edge
    wet = np.clip(0.5 - river_edge / texel, 0.0, 1.0)
    paint(wet, preset["water"])
    if preset.get("ice"):
      paint(wet * ice_sheet(seed, pixels, big, preset["ice"]), preset["ice_colour"])
    del wet, river_edge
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


def shrink_maps(maps, k: int):
  """The terrain's maps that `ground` returns, for `relief`, each square of k by k texels averaged, for a normal map and
  a specular map k times coarser than the texture: the roads, woods and rivers, and of the front only what `relief`
  reads, how much of each texel it is and its shine."""
  if maps is None or k == 1:
    return maps
  from types import SimpleNamespace
  out = tuple(shrink(m, k) for m in maps[:3])
  if len(maps) > 3:
    out += (SimpleNamespace(alpha=shrink(maps[3].alpha, k), specular=shrink(maps[3].specular, k)),)
  return out


def save_with_height(normal, height, path: str) -> None:
  """Writes a normal map as a PNG with the height in its alpha, as matfu merges them, where parallax reads it."""
  from PIL import Image
  rgba = np.dstack((normal, height))
  Image.fromarray(np.round(np.clip(rgba, 0.0, 1.0) * 255).astype(np.uint8), "RGBA").save(path, optimize=True)

EPILOG = ("The texture's first texel lies at the terrain's north-west corner, where the heightmap's first pixel "
          "lies. Stretch it over the terrain with `terrainfu brushes --texture-span`.")


def add_arguments(p):
  p.add_argument("--city", metavar="MASK",
                 help="a city's mask from `terrainfu map --city-mask` or `terrainfu xcf`, white inside it: its ground is paved, not fields")
  p.add_argument("--gardens", nargs="?", const=True, metavar="MASK",
                 help="the --city, or with a MASK that part of it, is back gardens with pavements beside its streets, not "
                      "paving: for a town built up in terraces")
  p.add_argument("heightmap", help="a grayscale heightmap, 16 or 8 bit")
  p.add_argument("output", help="the JPEG to write")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent, square")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--terrain", help="a terrain map over the same extent: roads (R), woods (G), rivers (B)")
  p.add_argument("--pixels", type=int, default=4096, help="the texture's width and height (default 4096)")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland",
                 help="the ground's kind (default farmland): or alpine, mountains above farmed valleys")
  p.add_argument("--snowline", type=float, metavar="METRES",
                 help="lay snow above this height in spring, and higher in autumn; summer has none, and winter's covers all")
  p.add_argument("--season", choices=SEASONS, default="summer",
                 help="the ground's season (default summer, the preset as it is): autumn, with stubble, fresh ploughland "
                      "and turned woods; winter, under snow; or spring, in fresh greens. The fields lie where they do in summer")
  p.add_argument("--seed", type=int, help="the random seed (default: the preset's)")
  p.add_argument("--map", help="the generated .map, whose buildings the preset paints yards, gardens and paddocks about")
  p.add_argument("--buildings", help="the buildings' manifest, buildings.json, which --map needs")
  p.add_argument("--keep-off", nargs="+", default=[], metavar="ENT",
                 help="scenario files whose airfields and guns no shell hole or paddock is painted on")
  p.add_argument("--front", metavar="MASK",
                 help="a grayscale mask over the same extent, as `terrainfu front` draws: where it is white, paint no man's "
                      "land, cratered and trench-cut, in place of the fields, fading out where it does")
  p.add_argument("--quality", type=int, default=90, help="the JPEG's quality (default 90)")
  p.add_argument("--normalmap", metavar="IMAGE",
                 help="also write the mega-map's normal map: a PNG holds the relief's height in its alpha, which "
                      "parallax reads, as matfu merges a heightmap into a normal map; a JPEG holds none")
  p.add_argument("--specularmap", metavar="JPEG", help="also write the mega-map's specular map")
  p.add_argument("--relief-pixels", type=int, metavar="PIXELS",
                 help="the normal map's and the specular map's width and height, which --pixels must be a multiple of: "
                      "each of their texels is the texture's under it, averaged (default --pixels)")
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
    coarse = args.pixels if args.relief_pixels is None else args.relief_pixels
    if coarse < 16 or args.pixels % coarse:
      raise GroundError(f"the normal and specular maps need at least 16 pixels across, and {args.pixels} must be a "
                        f"multiple of their {coarse}")
    if args.size[0] != args.size[1] or args.size[0] <= 0:
      raise GroundError("the terrain's extent must be square: woods, villages and fields are sized from its x")
    heights = load_gray(args.heightmap, GroundError)
    terrain = load_rgb(args.terrain, GroundError, dtype=np.float32) if args.terrain else None
    front = load_gray(args.front, GroundError) if args.front else None
    city = load_gray(args.city, GroundError) if getattr(args, "city", None) else None
    gardens_ = getattr(args, "gardens", None)
    garden_city = city if gardens_ is True else load_gray(gardens_, GroundError) if gardens_ else None
    built = None
    if getattr(args, "map", None):
      if not args.buildings:
        raise GroundError("--map needs --buildings, the manifest that gives the buildings' footprints")
      from .chart import read_buildings
      built = read_buildings(args.map, args.buildings)
    rgb, crops, masks = ground(heights, terrain, args.size, args.z_range, args.pixels, preset, seed, front, city,
                               garden_city, getattr(args, "snowline", None), built,
                               keep_off(getattr(args, "keep_off", [])))
    save(rgb, args.output, args.quality)
    del rgb
    if args.normalmap or args.specularmap:
      k = args.pixels // coarse
      crops, masks = shrink(crops, k), shrink_maps(masks, k)
      normal, specular, height = relief(heights, crops, masks, args.size, args.z_range, args.cell, coarse, preset, seed)
      if args.normalmap:
        if args.normalmap.lower().endswith(".png"):
          save_with_height(normal, height, args.normalmap)
        else:
          save(normal, args.normalmap, args.quality)
      if args.specularmap:
        save(specular, args.specularmap, args.quality)
  except (GroundError, OSError) as e:
    print(f"terrainfu ground: {e}", file=sys.stderr)
    return 1
  maps = f", its normal and specular maps {coarse} x {coarse}" if (args.normalmap or args.specularmap) and coarse != args.pixels else ""
  print(f"terrainfu ground: wrote {args.output}, {args.pixels} x {args.pixels}{maps}, {args.preset}, {args.season}, seed {seed}",
        file=sys.stderr)
  return 0

