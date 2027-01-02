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
greens, straw, and pinkish-brown earth, with wide differences of lightness from field to field. A preset's "greens"
turns the finished ground's greens down from how richly they are written.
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
from toolcommon import load_gray, load_rgb, open_image, reflectance, save_image, smoothstep

from . import country, par
from .front import FRONT, Front
from .window import Window, keyed_normal, remembered, remembered_of
from .roadwidths import ROAD_MAIN_OVER, ROAD_NOMINAL, ROAD_SQUARE, RoadWidths, from_arguments, narrowed_roads

PRESETS = {
  # the fields, woods, roads and rivers of the Western Front
  "farmland": {
    "seed": 1918,
    "front": FRONT,
    # the spacing of the parcels of land, in units. `terrainfu detail` plants a map's hedgerows along their edges, by
    # this and the seed, so a preset that paints a map so planted keeps both, and cuts what it needs within them
    "parcel": 520.0,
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
    "greens": 0.8,  # the saturation of every green in the finished ground, lightness kept (Jay's choice)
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


# London: the farmland about it, and in its city the colours that `london` paints, with --survey and --houses. Its
# streets are granite setts, and its main roads wood block and tar
PRESETS["london"] = {
  **PRESETS["farmland"],
  "road": (140, 135, 124),
  # the Thames, for the ring, which paints the river where it leaves the map: the brown that the map's own water is drawn at (aces/water-london), which is
  # lighter than its texture's average, 98 86 62, by the sky's reflection. Set from the stills of the seam, 300 and 1500 m up, at noon and at 17:15 in
  # summer: the two within 5 a channel late, and within 13 at noon, when the map's water is lighter far off and the ring's near
  "water": (120, 111, 91),
  # the river's walls and wharves, in place of a bank of reeds
  "detail": {**PRESETS["farmland"]["detail"], "bank": ((122, 114, 100), 4.0)},
  "london": {
    "main": (112, 101, 90),
    "plot": 6.0,  # the width of a yard's plot, where no house's lies
    # the open ground of the inner city that no park holds: its middle, in units, and how far out it reaches; farther,
    # the fields are fields
    "inner": (-1500.0, 0.0, 5500.0, 8000.0),
    "waste": ((136, 124, 100), (90, 82, 70), (108, 112, 72)),  # trodden earth, cinders and rough grass
    "plots": {
      "pavement": (156, 149, 135), "lawn": (96, 122, 62), "grass": (118, 132, 72), "vegetables": (80, 108, 50),
      "beds": (108, 102, 60), "earth": (112, 92, 68), "flags": (128, 120, 106), "shrubs": (52, 72, 38),
      "shed": (96, 88, 78), "slate": (78, 80, 86), "brown": (94, 80, 68), "tile": (132, 80, 60),
    },
    "grass": ((104, 122, 66), (126, 126, 76), (88, 108, 56)),
    "path": (178, 164, 130),
    "crown": (50, 70, 36),
    "shadow": (30, 42, 24),
    "bank": (86, 90, 56),
    "ballast": (94, 86, 76),
    "line": (156, 150, 136),
  },
}

# London's own seasons, over the farmland's: its streets and river walls, and its yards and greens as they turn
PRESETS["london"]["seasons"] = {
  "autumn": {
    "road": (132, 126, 114),
    "water": (146, 137, 119),
    "detail": {"bank": ((112, 104, 90), 4.0)},
    "london": {
      "plots": {**PRESETS["london"]["london"]["plots"], "lawn": (106, 116, 62), "grass": (130, 122, 72),
                "vegetables": (108, 88, 60), "beds": (116, 92, 58), "shrubs": (104, 78, 40)},
      "grass": ((112, 118, 66), (136, 120, 74), (96, 102, 54)),
      "crown": (112, 80, 36),
    },
  },
  "winter": {
    "road": (108, 104, 100),
    "water": (120, 111, 91),  # the Thames has no winter or spring texture: the summer one, brown
    "detail": {"bank": ((104, 100, 92), 4.0)},
    "london": {
      # the pavements are swept and trodden through the snow
      "plots": {**PRESETS["london"]["london"]["plots"], "pavement": (188, 190, 196)},
      "main": (92, 84, 76), "path": (196, 196, 200), "crown": (80, 70, 60), "ballast": (112, 108, 106),
      "line": (70, 66, 64),
    },
  },
  "spring": {
    "road": (144, 138, 126),
    "water": (120, 111, 91),  # the Thames has no winter or spring texture: the summer one, brown
    "detail": {"bank": ((122, 114, 100), 4.0)},
    "london": {
      "plots": {**PRESETS["london"]["london"]["plots"], "lawn": (106, 140, 66), "grass": (126, 148, 74),
                "vegetables": (122, 100, 74), "beds": (112, 96, 68), "shrubs": (78, 108, 46)},
      "grass": ((112, 144, 68), (134, 146, 80), (96, 130, 58)),
      "crown": (102, 122, 58),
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

# Flanders in the war, the Ypres salient's and its hinterland's: small fields cut in blocks, a ditch or a hedge on
# nearly every edge of them, farms with their ponds and orchards scattered all over, and no chalk at all. Its clay is
# brown-grey, its shell holes hold muddy water, and its low ground floods in winter. Greens are richer than a
# photograph's, as every preset's are
PRESETS["flanders"] = {
  **PRESETS["farmland"],
  "strips": 0.96,
  "strip_width": (28.0, 66.0),
  "lengths": (70.0, 180.0),  # the pieces a strip is cut into, along it
  "strip_turn": 0.2,
  "main_crop": 0.25,
  "crops": (
    ((64, 108, 30), 0.25, 0.2, 0.15),  # pasture
    ((56, 98, 28), 0.07, 0.4, 0.3),  # clover
    ((62, 100, 32), 0.10, 0.7, 0.6),  # oats and barley, green
    ((47, 84, 21), 0.11, 0.4, 0.9),  # roots
    ((172, 144, 94), 0.13, 1.0, 0.7),  # ripe wheat
    ((154, 140, 100), 0.11, 0.1, 0.8),  # stubble
    ((108, 112, 66), 0.07, 0.2, 0.2),  # rough grass
    ((126, 106, 80), 0.11, 0.0, 1.0),  # plough
    ((104, 86, 64), 0.05, 0.0, 1.0),  # clay turned up damp
  ),
  "variation": 0.08,
  "mottle": 0.14,
  "rows": 0.065,
  "row_spacing": (6.0, 8.0),
  "row_breaks": True,
  "tramlines": 0.0,
  "chalk": (150, 134, 106),  # the sandy loam of the steepest slopes
  "road": (184, 170, 142),
  "water": (68, 70, 56),
  "wet_meadow": (66, 106, 40),
  "hedge": ((36, 56, 24), 3.2, 2.6),
  "tracks": ((176, 164, 136), 1.6, 0.16),
  "squares": ((104, 112, 62), 0.75),
  "detail": {
    "verge": ((108, 118, 62), 3.0),
    "bank": ((92, 88, 58), 3.0),
    "balk": ((92, 112, 48), 0.8),
    "headland": (10.0, 0.06),
    "ruts": (0.16, 2.2),
  },
  # a ditch along most lines between fields, with a margin of grass: its half-width and the margin's width in units,
  # how far up the noise the ditches begin, its depth, and how much it shines, as water
  "ditch": {"half": 1.2, "margin_width": 2.4, "on": -0.16, "depth": 0.8, "wet": 0.35,
            "water": (62, 66, 50), "margin": (94, 114, 48), "margin_strength": 0.5},
  # ponds by the farms: the square that makes one farm's buildings, the share of farms with one, and its radius
  "ponds": {"farm": 70.0, "share": 0.4, "radius": (6.0, 13.0), "water": (78, 80, 66), "bank": (128, 108, 78)},
  "rubble": {"reach": 9.0, "colour": (152, 138, 118), "brick": (132, 86, 68)},
  "paths": {"behind": 450.0, "per_km2": 30.0, "boards_per_km2": 18.0, "length": (90.0, 380.0),
            "colour": (170, 154, 120), "board": (180, 170, 142), "strength": 0.45},
  "lie": {
    "chalk": (168, 150, 118),  # the dry sandy loam of its slight rises
    "crop_chalk": (118, 112, 70),
    "strength": (0.45, 0.2),
    "span": 90.0,
    "rise": (0.15, 1.2),
    "hollow": (0.12, 1.0),
    "damp": (0.82, 0.85, 0.80),
    "blotches": 0.06,
  },
  "girdle": {
    "village": (0.006, 0.05),
    "reach": (10.0, 28.0, 110.0),
    "close": 62.0,
    "orchards": 0.55,
    "trees": 9.0,
    "hedged": 0.8,
    "paths": 0.25,
    "gardens": ((70, 102, 40), (86, 110, 50), (60, 92, 34), (108, 96, 68), (94, 106, 60), (116, 108, 78)),
    "pasture": (92, 112, 46),
    "orchard": (70, 104, 36),
    "crown": (44, 66, 28),
    "hedge": (46, 64, 30),
    "path": (170, 156, 122),
    "yard": (122, 100, 72),
  },
  "scatter": {
    "cell": 12.0,
    "share": 0.10,
    "reach": 600.0,
    "radius": (2.2, 4.8),
    "pale": (152, 136, 104),
    "dark": (72, 60, 46),
    "open_from": 1.6,  # small holes show their dark middles too: the clay keeps them
    "ring": (0.2, 0.4),
  },
  "front": {
    **FRONT,
    "earth": ((154, 136, 106), (88, 74, 54), (132, 118, 94), (68, 58, 44)),
    "mud": (66, 58, 44),
    "chalk": (172, 156, 122),  # what the shells throw out and the breastworks are heaped of: clay
    "lime": (0.9, 1.0),
    "parapet": (9.0, 1.4),  # built up, for the ground is wet
    "water": (86, 84, 68),
    "pools": 0.65,
    "radii": ((2.2, 0.36), (3.4, 0.34), (5.0, 0.24), (7.5, 0.13), (12.0, 0.06)),
    "depth": (0.17, 0.27),
    "ragged": 0.45,
    "shine": {"earth": 0.1, "mud": 0.3, "water": 0.92},
  },
}

PRESETS["flanders"]["seasons"] = {
  "autumn": {
    "crops": (
      ((80, 100, 52), 0.27, 0.2, 0.15),  # pasture
      ((98, 112, 64), 0.08, 0.2, 0.5),  # sown again
      ((86, 104, 48), 0.09, 0.4, 0.9),  # roots, late
      ((158, 138, 102), 0.20, 0.1, 0.7),  # stubble
      ((142, 124, 90), 0.10, 0.1, 0.7),  # stubble, rain-darkened
      ((105, 88, 66), 0.18, 0.0, 1.0),  # plough
      ((110, 112, 66), 0.08, 0.2, 0.2),  # rough grass
    ),
    "wet_meadow": (84, 98, 52),
    "chalk": (142, 128, 102),
    "road": (150, 134, 108),
    "water": (92, 80, 60),
    "hedge": ((66, 66, 30), 3.2, 2.6),
    "squares": ((104, 98, 64), 0.7),
    "ditch": {"wet": 0.6, "water": (96, 84, 62), "margin": (104, 108, 60)},
    "flood": {"span": 420.0, "depth": 1.3, "reach": 130.0, "colour": (118, 106, 82), "opaque": 0.85},
    "ponds": {"water": (100, 88, 66)},
    "girdle": {
      "pasture": (94, 102, 52),
      "orchard": (104, 96, 46),
      "crown": (112, 80, 34),
      "hedge": (80, 66, 30),
      "gardens": ((92, 92, 50), (110, 90, 60), (86, 68, 48), (126, 106, 78), (100, 96, 58), (130, 116, 86)),
    },
    "front": {"earth": ((128, 112, 88), (84, 72, 54), (110, 98, 80), (66, 58, 44)), "mud": (58, 50, 38),
              "chalk": (150, 134, 104), "water": (116, 102, 78), "pools": 0.65,
              "shine": {"earth": 0.14, "mud": 0.36, "water": 0.92}},
  },
  "winter": {
    "crops": (
      ((82, 94, 62), 0.32, 0.1, 0.1),  # dull pasture
      ((108, 108, 76), 0.12, 0.1, 0.6),  # winter corn, thin over the soil
      ((90, 76, 58), 0.26, 0.0, 1.0),  # wet plough
      ((120, 108, 84), 0.14, 0.1, 0.8),  # stubble
      ((102, 96, 72), 0.16, 0.1, 0.2),  # rough grass
    ),
    "snow": 0.6,  # less than the farmland's, so that the fields show
    "chalk": (150, 140, 116),
    "road": (96, 84, 68),
    "water": (96, 90, 70),
    "hedge": ((72, 62, 48), 3.2, 2.6),
    "squares": ((166, 162, 154), 0.8),
    # the reeds along the ditches stand buff out of the snow
    "ditch": {"wet": 0.6, "water": (138, 126, 98), "margin": (164, 154, 126)},
    "flood": {"span": 420.0, "depth": 0.9, "reach": 170.0, "colour": (140, 134, 116), "opaque": 0.92},
    "ponds": {"water": (150, 158, 160)},
    "scatter": {"pale": (150, 134, 108), "dark": (54, 46, 36)},
    "girdle": {
      "pasture": (100, 98, 74),
      "orchard": (96, 90, 68),
      "crown": (66, 56, 44),
      "hedge": (64, 54, 42),
      "yard": (112, 94, 72),
      "gardens": ((96, 92, 72), (94, 80, 62), (78, 66, 52), (108, 96, 76), (100, 96, 78), (118, 108, 88)),
    },
    "front": {"chalk": (150, 136, 112), "lime": (0.7, 0.8), "water": (66, 62, 52), "pools": 0.55, "frozen": 0.3,
              "snow": 0.3, "ice": (132, 140, 144)},
  },
  "spring": {
    "crops": (
      ((100, 126, 54), 0.30, 0.2, 0.15),  # pasture
      ((88, 118, 52), 0.22, 0.2, 1.0),  # corn, its rows showing
      ((112, 94, 72), 0.22, 0.0, 1.0),  # bare loam
      ((150, 136, 108), 0.10, 0.0, 0.9),  # loam, drying
      ((84, 128, 50), 0.08, 0.3, 0.3),  # clover
      ((110, 108, 70), 0.08, 0.1, 0.2),  # rough grass
    ),
    "chalk": (168, 152, 124),
    "road": (170, 156, 128),
    "water": (92, 90, 70),
    "hedge": ((88, 102, 52), 3.2, 2.6),
    "squares": ((114, 134, 68), 0.75),
    "ditch": {"wet": 0.55, "water": (90, 88, 70), "margin": (108, 134, 58)},
    "girdle": {
      "pasture": (108, 132, 60),
      "orchard": (104, 134, 60),
      "crown": (146, 166, 112),  # apple and pear in blossom
      "hedge": (76, 100, 44),
      "gardens": ((100, 142, 58), (128, 162, 84), (84, 120, 46), (112, 88, 62), (116, 144, 78), (140, 122, 94)),
    },
    "front": {"chalk": (172, 156, 124), "water": (112, 104, 82), "pools": 0.55},
  },
}

# the country of the Meuse, the Argonne's, Saint-Mihiel's and Verdun's: narrow strips in furlongs at all angles with no
# hedge between them, meadows unbroken down the valley floors with the old courses of their rivers in them, pale marl
# on the rises and damp in the hollows, and no chalk
_MEUSE = {
  **PRESETS["picardy"],
  "strips": 0.96,
  "main_crop": 0.25,
  "strip_width": (14.0, 46.0),
  "lengths": (110.0, 340.0),
  "strip_turn": 0.7,
  "hedge": ((42, 60, 26), 2.0, 1.6),
  "tracks": ((204, 194, 168), 1.7, 0.25),
  "meadows": {"colour": (70, 106, 36), "old": (52, 88, 30), "span": 420.0, "depth": 1.0, "reach": 210.0,
              "opaque": 0.92},
}


def _meuse(plough, wet, marl, spoil, **over):
  """A map of the Meuse country, by the colour of its ploughland, dry and wet, of the marl on its rises and of what the
  shells throw out."""
  preset = {
    **_MEUSE,
    "crops": (
      ((170, 150, 108), 0.17, 1.0, 0.5),  # ripe wheat
      ((172, 158, 128), 0.14, 0.1, 0.7),  # stubble
      ((62, 100, 32), 0.13, 0.6, 0.5),  # green corn
      ((48, 84, 24), 0.08, 0.4, 0.8),  # roots
      ((66, 108, 32), 0.11, 0.3, 0.1),  # meadow
      ((118, 118, 78), 0.12, 0.2, 0.2),  # fallow
      (plough, 0.16, 0.0, 1.0),
      (wet, 0.07, 0.0, 1.0),
      ((56, 96, 28), 0.07, 0.4, 0.3),  # clover
    ),
    "chalk": marl,
    "lie": {"chalk": marl, "crop_chalk": (136, 136, 90), "strength": (0.55, 0.3), "span": 90.0,
            "rise": (0.4, 3.0), "hollow": (0.5, 3.5), "damp": (0.80, 0.87, 0.84), "blotches": 0.07},
    "scatter": {**PRESETS["picardy"]["scatter"], "pale": spoil, "dark": (80, 68, 52), "radius": (1.8, 4.6),
                "ring": (0.25, 0.45), "open_from": 2.0},
    "front": {**PRESETS["picardy"]["front"], "chalk": spoil, "lime": (1.1, 1.0), "water": (88, 90, 76),
              "pools": 0.25},
  }
  for key, value in over.items():
    preset[key] = {**preset[key], **value} if isinstance(value, dict) and key in preset else value
  return preset


PRESETS["argonne"] = _meuse((170, 156, 134), (132, 118, 100), (188, 180, 160), (182, 172, 150))
PRESETS["st-mihiel"] = _meuse(
  (150, 118, 102), (100, 84, 74), (186, 176, 152), (148, 136, 118),
  # the Woevre's clay is drained by raised beds, on the plain; the Cotes' foot is a belt of fruit trees in strips; and
  # its ponds have their reeds
  ridges={"share": 0.35, "spacing": 10.0, "below": 258.0, "strength": 0.13},
  girdle={"reach": (9.0, 30.0, 300.0), "orchards": 0.75, "hedged": 0.45},
  reeds={"colour": (88, 100, 58), "width": 34.0})
PRESETS["verdun"] = _meuse(
  (142, 130, 108), (104, 94, 80), (196, 190, 172), (188, 180, 162),
  # the heights about Verdun are destroyed by the square kilometre: holes rim against rim, thick far behind
  # Verdun's front is Jay's own painting: its edge stays as he drew it
  front={"ragged": 0.0, "radii": ((2.5, 0.30), (4.0, 0.34), (6.5, 0.28), (11.0, 0.18), (18.0, 0.08), (30.0, 0.03)),
         "pools": 0.35, "depth": (0.19, 0.31), "earth": ((150, 136, 112), (100, 88, 68), (134, 126, 108), (84, 72, 56)),
         "mud": (74, 64, 50)},
  scatter={"share": 0.17, "reach": 560.0})


def _season(crops, meadow, old, marl, **over):
  return {"crops": crops, "meadows": {"colour": meadow, "old": old}, "chalk": marl, **over}


_AUTUMN = (((148, 126, 96), 0.22, 0.1, 0.7), ((112, 96, 74), 0.24, 0.0, 1.0), ((98, 110, 62), 0.10, 0.2, 0.5),
           ((86, 102, 48), 0.10, 0.4, 0.9), ((100, 108, 56), 0.20, 0.2, 0.2), ((138, 120, 88), 0.14, 0.1, 0.6))
_WINTER = (((126, 112, 88), 0.20, 0.1, 0.7), ((94, 80, 64), 0.30, 0.0, 1.0), ((106, 110, 76), 0.14, 0.1, 0.6),
           ((112, 108, 80), 0.36, 0.1, 0.2))
_SPRING = (((100, 130, 56), 0.20, 0.2, 0.2), ((90, 120, 54), 0.24, 0.2, 1.0), ((120, 102, 80), 0.22, 0.0, 1.0),
           ((166, 154, 120), 0.12, 0.0, 0.9), ((84, 128, 50), 0.12, 0.3, 0.3), ((112, 110, 72), 0.10, 0.1, 0.2))
for _name in ("argonne", "st-mihiel", "verdun"):
  PRESETS[_name]["seasons"] = {
    "autumn": _season(_AUTUMN, (92, 108, 52), (76, 92, 44), (166, 156, 134), water=(70, 70, 56),
                      hedge=((74, 66, 30), 2.0, 1.6),
                      girdle={**PRESETS["picardy"]["seasons"]["autumn"]["girdle"]}),
    "winter": _season(_WINTER, (104, 100, 72), (90, 90, 70), (160, 154, 138), snow=0.64,
                      hedge=((68, 58, 46), 2.0, 1.6),
                      flood={"span": 420.0, "depth": 1.2, "reach": 160.0, "colour": (104, 108, 100), "opaque": 0.9},
                      girdle={**PRESETS["picardy"]["seasons"]["winter"]["girdle"]},
                      scatter={"pale": (150, 140, 120), "dark": (56, 48, 40)},
                      front={"chalk": (160, 152, 134), "lime": (0.8, 0.8), "water": (64, 64, 56), "frozen": 0.35,
                             "snow": 0.32}),
    "spring": _season(_SPRING, (90, 130, 50), (70, 108, 42), (182, 174, 152),
                      hedge=((80, 100, 48), 2.0, 1.6),
                      girdle={**PRESETS["picardy"]["seasons"]["spring"]["girdle"]}),
  }
  if _name == "st-mihiel":
    for _season_name, _colour in (("autumn", (112, 96, 60)), ("winter", (122, 104, 70)), ("spring", (126, 112, 76))):
      PRESETS[_name]["seasons"][_season_name]["reeds"] = {"colour": _colour}

# the southern Vosges and the Alsace plain under them, Thann-Soultz: a plain of narrow strips with many trees, meadows
# in the valleys, vineyards on walled terraces at the foot of the slopes, forest, and above it open pasture mottled with
# heath and grey stone. No chalk
PRESETS["vosges"] = {
  **PRESETS["alpine"],
  "strips": 0.85,
  "strip_width": (12.0, 40.0),
  "lengths": (100.0, 320.0),
  "strip_turn": 0.8,
  "rows": 0.07,
  "row_spacing": (6.0, 8.0),
  "row_breaks": True,
  "tramlines": 0.0,
  "crops": (
    ((166, 146, 104), 0.14, 1.0, 0.5),  # ripe wheat
    ((174, 162, 134), 0.12, 0.1, 0.7),  # stubble
    ((64, 102, 36), 0.14, 0.6, 0.5),  # green corn
    ((52, 86, 30), 0.08, 0.4, 0.8),  # roots and hemp
    ((74, 110, 38), 0.24, 0.3, 0.1),  # meadow
    ((142, 142, 108), 0.10, 0.2, 0.3),  # mown meadow
    ((150, 130, 108), 0.12, 0.0, 1.0),  # plough
    ((112, 112, 74), 0.06, 0.2, 0.2),  # fallow
  ),
  "chalk": (146, 134, 122),
  "hedge": ((40, 58, 28), 3.0, 2.4),
  "tracks": ((196, 184, 162), 1.6, 0.18),
  "squares": ((104, 112, 62), 0.75),
  "detail": {**PRESETS["farmland"]["detail"], "headland": (11.0, 0.06), "balk": ((106, 114, 66), 0.5)},
  "meadows": {"colour": (80, 112, 40), "old": (62, 94, 34), "span": 320.0, "depth": 3.0, "reach": 150.0,
              "opaque": 0.85},
  "lie": {"chalk": (168, 152, 128), "crop_chalk": (128, 128, 82), "strength": (0.4, 0.2), "span": 90.0,
          "rise": (0.6, 4.0), "hollow": (0.6, 4.0), "damp": (0.82, 0.87, 0.84), "blotches": 0.07},
  "girdle": {**PRESETS["picardy"]["girdle"], "orchards": 0.75, "reach": (9.0, 28.0, 230.0), "trees": 11.0},
  "upland": {
    **PRESETS["alpine"]["upland"],
    "height": (520.0, 900.0),
    "slope": (17.0, 28.0),  # the foot hills' fields climb slopes that the alpine's would give to pasture
    "pasture": ((82, 112, 46), (116, 110, 74)),
    "high": (900.0, 1180.0),
    "rock": (38.0, 52.0),
    "rock_colour": (150, 148, 142),
    "conifer": (36, 48, 36),
    "conifers": (420.0, 700.0),
  },
  "summits": {"above": 1100.0, "heath": (100, 86, 74), "blotch": (146, 128, 92),
              "stone": {"share": 0.05, "colour": (164, 160, 150)}},
  "terraces": {"band": (290.0, 470.0), "slope": (7.0, 30.0), "step": 5.0, "parcel": 46.0, "walled": 0.7,
               "all_round": 0.2, "patches": (0.1, 0.4),
               "benches": ((78, 100, 50), (112, 116, 62), (92, 108, 58), (152, 126, 96), (120, 122, 78), (66, 90, 44)),
               "wall": (66, 58, 48), "top": (176, 164, 142)},
  "front": {**PRESETS["picardy"]["front"], "earth": ((150, 138, 124), (110, 96, 82), (146, 142, 134), (92, 80, 66)),
            "mud": (80, 68, 54), "chalk": (170, 160, 146), "lime": (0.8, 0.8), "water": (86, 84, 70), "pools": 0.12},
  "scatter": {**PRESETS["picardy"]["scatter"], "pale": (162, 148, 130), "dark": (78, 66, 52), "ring": (0.25, 0.4)},
}

# Monte Grappa and the Piave: the river's white braided bed, a plain of fields planted with rows of vine-bearing trees,
# walled terraces on the lower slopes, and high bare karst, white limestone through the turf, with round cattle ponds
PRESETS["grappa"] = {
  **PRESETS["alpine"],
  "strips": 0.8,
  "strip_width": (30.0, 80.0),
  "lengths": (100.0, 300.0),
  "tramlines": 0.0,
  "rows": 0.075,
  "row_spacing": (6.0, 8.0),
  "row_breaks": True,
  "crops": (
    ((64, 104, 34), 0.26, 0.3, 0.1),  # meadow
    ((58, 96, 30), 0.18, 0.7, 0.8),  # maize and corn
    ((172, 152, 104), 0.14, 0.8, 0.6),  # ripe corn and stubble
    ((132, 112, 92), 0.14, 0.0, 1.0),  # plough
    ((112, 90, 62), 0.05, 0.3, 0.3),  # crimson clover
    ((120, 122, 80), 0.12, 0.2, 0.2),  # fallow
    ((148, 142, 122), 0.11, 0.0, 0.9),  # pale stony soil
  ),
  "chalk": (172, 166, 150),
  "shingle": (170, 162, 148),
  "tracks": ((198, 190, 176), 1.6, 0.2),
  "braids": {"run": 40.0, "water": (76, 110, 102), "scrub": (66, 78, 36)},
  "planted": {"below": 260.0, "rows": 22.0, "trees": 6.0, "share": 0.75, "crown": (58, 74, 36)},
  "terraces": {"band": (180.0, 720.0), "slope": (14.0, 38.0), "step": 4.0, "parcel": 52.0, "walled": 0.75,
               "all_round": 0.35, "patches": (0.15, 0.4),
               "benches": ((106, 108, 66), (132, 114, 80), (90, 104, 56), (146, 128, 96), (78, 96, 50)),
               "wall": (78, 70, 58), "top": (196, 188, 170)},
  "upland": {
    **PRESETS["alpine"]["upland"],
    "pasture": ((86, 114, 46), (122, 118, 68)),
    "rock_colour": (168, 164, 154),
  },
  "squares": ((104, 112, 62), 0.75),
  "girdle": {**PRESETS["picardy"]["girdle"], "orchards": 0.5, "reach": (9.0, 26.0, 160.0), "hedged": 0.4},
  "summits": {"above": 1150.0, "blotch": (122, 112, 70), "stone": {"share": 0.08, "colour": (178, 172, 154)},
              "ponds": {"per_km2": 1.5, "ring": (176, 168, 148), "water": (58, 48, 40)}},
  "front": {**PRESETS["picardy"]["front"], "earth": ((156, 148, 130), (116, 104, 84), (164, 160, 150), (96, 86, 70)),
            "mud": (92, 82, 68), "chalk": (196, 190, 172), "lime": (1.4, 1.3), "water": (88, 90, 78), "pools": 0.1},
  "scatter": {**PRESETS["picardy"]["scatter"], "pale": (192, 186, 170), "dark": (90, 80, 64)},
}

for _name in ("vosges", "grappa"):
  PRESETS[_name]["seasons"] = {
    "autumn": {"squares": ((100, 98, 62), 0.7),
               "girdle": {**PRESETS["picardy"]["seasons"]["autumn"]["girdle"]},
               "summits": {"blotch": (150, 112, 74), "heath": (112, 76, 56)} if _name == "vosges"
                          else {"blotch": (150, 124, 72)}},
    "winter": {"squares": ((166, 162, 154), 0.8), "snow": 0.68,
               "girdle": {**PRESETS["picardy"]["seasons"]["winter"]["girdle"]},
               "scatter": {"pale": (150, 140, 120), "dark": (56, 48, 40)},
               "planted": {"crown": (74, 60, 46)},
               "front": {"chalk": (168, 162, 150), "lime": (0.8, 0.8), "water": (64, 66, 60), "frozen": 0.35,
                         "snow": 0.32}},
    "spring": {"squares": ((114, 134, 68), 0.75),
               "girdle": {**PRESETS["picardy"]["seasons"]["spring"]["girdle"]},
               "planted": {"crown": (112, 118, 78)}},
  }
  if "planted" not in PRESETS[_name]:
    for _season_name in ("winter", "spring"):
      del PRESETS[_name]["seasons"][_season_name]["planted"]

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


# The earth of the eight maps, as Jay chose it from the films of 28 Dec 2026: the lightness's power and the saturation's factor (see
# `deepen`), and no man's land's own, deeper again, in place of it. Winter has none: the earth lies under snow, or is frozen dark.
EARTH = {"summer": (1.5, 1.45), "autumn": (1.25, 1.25), "spring": (1.25, 1.22), "winter": None}
FRONT_EARTH = {"summer": (2.0, 1.5), "autumn": (1.6, 1.4), "spring": (1.6, 1.4), "winter": None}
for _name in ("picardy", "verdun", "st-mihiel", "argonne", "flanders", "vosges", "grappa", "london"):
  PRESETS[_name]["earth"] = EARTH["summer"]
  PRESETS[_name]["front_earth"] = FRONT_EARTH["summer"]
  # a preset's own seasons are copied first: some share their dict with the preset they were made from
  PRESETS[_name]["seasons"] = {k: {**v} for k, v in PRESETS[_name].get("seasons", {}).items()}
  for _season in ("spring", "autumn", "winter"):
    PRESETS[_name]["seasons"].setdefault(_season, {}).update(earth=EARTH[_season], front_earth=FRONT_EARTH[_season])


# Grappa's rivers in the ring. They were the alpine preset's, a dark green-grey in every season, that the specular map's shine of 0.85 lifted to a pale grey
# (summer drawn 128 125 114, where the map's is 48 56 41), and in winter the map's water is ice and the ring's was not. So the ring's shine of water is low,
# and each season's water is set from what is drawn: the stills of the river's mouth, 700 m up at 12:30, the map's water and the ring's, which agree to within
# 3 in each channel (the ring's picture was tried with a colour added to its water, and the painter run once with the colour found). At 17:15 the ring's
# summer water is 20 lighter than the map's, with its specular at 0 as well, so that it is not the shine. The map's own ground keeps the preset's
PRESETS["grappa"]["ring"] = {
  "shine": {"water": 0.15},
  "water": {"summer": (53, 64, 52), "spring": (50, 59, 47), "autumn": (63, 60, 47), "winter": (228, 229, 232)},
}


# London's Thames in the ring. The map's is drawn by brushes, brown and open in every season; the ring's was the preset's (120 111 91), shone by the water's 0.85
# a lighter, bluer grey (summer drawn 137 125 101 beside the map's 111 95 64), and in winter patched with ice. With no shine, no ice and the colour that is drawn
# on the map, the two waters are within 4 in each channel at 12:30 and within 9 at 17:15, in the four seasons (a colour with the shine, set to the map's at noon,
# was 22 darker at 17:15)
PRESETS["london"]["ring"] = {
  "shine": {"water": 0.0, "ice": 0.0},
  "ice": 0.0,
  "water": {"summer": (99, 88, 67), "spring": (112, 99, 76), "autumn": (137, 121, 101), "winter": (104, 89, 55)},
}


def ring_preset(preset: dict, season: str) -> dict:
  """A preset, already as it looks in a season, as the ring of a map paints it: where it has a `ring`, the water's colour of each season, the shine's keys
  that it names, and any other key of it (`ice`) are the ring's own. The map's ground does not take them: its water is drawn by brushes that cover the
  ground's, so that a map's preset gives the ring no colour for its river that it would be drawn in."""
  ring = preset.get("ring")
  if not ring:
    return preset
  out = dict(preset)
  for key, value in ring.items():
    out[key] = value[season] if key == "water" else {**preset[key], **value} if key == "shine" else value
  return out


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
    out[key] = {**out.get(key, {}), **value} if isinstance(value, dict) else value
  if "upland" in preset:
    out.update(VALLEY_SEASONS.get(season, {}))
    out["upland"] = {**preset["upland"], **UPLAND_SEASONS[season]}
  out["season"] = season
  return out


class GroundError(ValueError):
  pass


def at_texels(image, pixels, order: int = 1):
  """Samples an image whose corner pixels' centers lie on the terrain's corners at the centers of a
  texture's texels, whose edges lie on them, bilinearly, or by the spline of the order. `pixels` is the texture's width, or a `Window` of it:
  then only the window's texels are sampled, from the part of the image that they read."""
  win = pixels if isinstance(pixels, Window) else Window(int(pixels))
  h, w = image.shape[:2]

  def sample():
    rows = ((win.rows() + 0.5) / win.pixels * (h - 1)).astype(np.float32)
    cols = ((win.cols() + 0.5) / win.pixels * (w - 1)).astype(np.float32)
    if image.ndim == 2:
      return par.map_grid(image, rows, cols, order, "nearest").astype(np.float32, copy=False)
    return np.dstack([par.map_grid(image[..., k], rows, cols, order, "nearest") for k in range(image.shape[2])])

  # the seasons of a tile read the same image at the same texels: an input is not changed, so it is sampled once for the four
  if win.whole:
    return sample()
  return remembered_of(image, ("texels", order, win.key()), sample)


LATTICES = {}  # what a generator drew for a lattice, by the generator's state: the lattice, its measure, and the state it left the generator in


def state_key(rng) -> str:
  """A name for the generator's state, which draws the same numbers however it came to it."""
  import hashlib
  return hashlib.sha1(repr(rng.bit_generator.state).encode()).hexdigest()


def noise(rng, pixels: int, size: float, wavelength: float, win=None):
  """Smooth noise from about -1 to 1, with features about `wavelength` units across, at the window's texels of a picture `pixels` square (default:
  all of them). A lattice is drawn from the generator, in order, once: it is small and is the same wherever it is sampled, so that the fields, the
  hedges, the woods and the craters lie where they do in any tile; it is divided by the deviation of the whole field, which is measured on the lattice
  at a sample a cell. Below a texel a lattice is independent noise at the texels, and each texel draws its own from its place (`keyed_normal`)."""
  win = win if win is not None and win.pixels == pixels else Window(pixels)
  coarse = max(4, int(round(size / wavelength)) + 3)
  key = (state_key(rng), pixels, size, wavelength)
  hit = LATTICES.get(key)
  if hit is None:
    if wavelength < size / pixels:
      words = _state_words(rng)
      # what the field draws from the generator is the lattice's, whatever the picture's texels, so that the fields drawn after it, and the craters, are
      # where they are at any resolution
      for row in range(0, coarse, SUBTEXEL_BAND):
        rng.standard_normal((min(SUBTEXEL_BAND, coarse - row), coarse))
      hit = (words, 1.0, rng.bit_generator.state)
    else:
      lattice = rng.standard_normal((coarse, coarse)).astype(np.float32)
      g = int(min(pixels, max(256, coarse)))
      at = (np.arange(g) + 0.5) * pixels / g - 0.5
      sample = par.lattice_window(lattice, pixels, at, at)
      hit = (lattice, float(sample.std()), rng.bit_generator.state)
      del sample
    LATTICES[key] = hit
  else:
    rng.bit_generator.state = hit[2]

  def sample():
    if wavelength < size / pixels:
      return (keyed_normal(hit[0], win) / np.float32(2.5)).astype(np.float32)
    return (par.lattice_window(hit[0], pixels, win.rows(), win.cols()) / np.float32(2.5 * hit[1])).astype(np.float32)

  # the seasons of a tile draw the same field where the generator stands in the same state: it is sampled once for the four
  return remembered(("noise", key, win.key()), sample) if not win.whole else sample()


SUBTEXEL_BAND = 1024  # rows of a skipped lattice drawn at once


def _state_words(rng):
  """The generator's state, as the words that seed another: what a stream drawn beside it is named for."""
  state = rng.bit_generator.state["state"]
  return [state["state"] & 0xFFFFFFFFFFFFFFFF, state["state"] >> 64, state["inc"] & 0xFFFFFFFFFFFFFFFF, state["inc"] >> 64]


def blobs(rng, pixels: int, size: float, wavelength: float, win=None):
  """Smooth noise from about -1 to 1, with round features about `wavelength` units across, as `noise` has, but filtered
  from white noise at the texels: at a few texels across, `noise`'s grid beats with theirs in a plaid, and this is
  round however fine. It is drawn anew for each size, so it is for details that only the finest sizes show. Its white noise is each texel's own,
  and a window of it is filtered with the halo that it has, so that the deviation is the filter's, not the window's."""
  from .par import gaussian_filter
  win = win if win is not None and win.pixels == pixels else Window(pixels)
  sigma = 0.3 * wavelength * pixels / size
  field = gaussian_filter(keyed_normal(_state_words(rng), win), sigma)
  return field / np.float32(2.5 * white_deviation(sigma))


def white_deviation(sigma: float, truncate: float = 4.0) -> float:
  """The deviation of unit white noise filtered by a Gaussian of `sigma` texels in both directions, as scipy cuts it off."""
  radius = int(truncate * sigma + 0.5)
  k = np.exp(-0.5 * (np.arange(-radius, radius + 1) / sigma) ** 2)
  k /= k.sum()
  return float((k * k).sum())


def shows(period, texel: float):
  """How plainly a pattern that repeats every `period` units, or a noise whose features are half that across, shows
  in texels `texel` units across, from 0 to 1: not at all within 2.5 texels, near where it would alias, and fully from
  3.5. The ground's finest details fade in by it, so that a coarser texture has none of their aliasing, and a finer one
  paints the same land with more of it."""
  return smoothstep(2.5, 3.5, period / texel)


def holds(period, texel: float):
  """How cleanly a texture holds, in its relief, a wave that repeats every `period` units in texels `texel` units across,
  from 0 to 1: not at all within 3.5 texels, and fully from 5. `shows` is for colours, which a texel may carry from 2.5
  texels a period; a relief is lit, and a wave of three texels a period is drawn, where the texels are large, as lattices of
  squares, whose edges a low sun thresholds into black stair steps, worst where the rows run on the diagonal."""
  return smoothstep(3.5, 5.0, period / texel)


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
  from scipy.ndimage import distance_transform_edt
  from .par import gaussian_filter
  within = density >= level
  if not within.any() or within.all():
    return np.full(density.shape, -1e4 if within.any() else 1e4, dtype=np.float32)
  # the edge lies half way between a texel within and the one beside it without
  # one after the other: each transform holds gigabytes at 8192 texels across, and two at once doubled the planner's peak
  d = distance_transform_edt(~within).astype(np.float32)
  inside = distance_transform_edt(within).astype(np.float32)
  d -= inside
  del inside
  d -= np.where(within, -0.5, 0.5).astype(np.float32)
  # and near it, where the density falls through the level, by as much as it falls in a texel
  south, east = np.gradient(density.astype(np.float32))
  slope = np.hypot(south, east)
  del south, east
  near = (level - density) / np.maximum(slope, 1e-6)
  d = np.where((np.abs(near) < 1.5) & (slope > 1e-3), near, d)
  del near, slope
  return gaussian_filter(d, 0.5) * np.float32(texel)


# the terrain map's red is blurred over this many of its pixels, and a road is where that reaches this level: the road's
# width as it is painted, which `ground` paints and `roadnet` drives
ROAD_BLUR = 0.75
ROAD_LEVEL = 0.36


def road_edge_distance(red, pixels: int, texel: float):
  """The distance, in units, of each texel of a ground `pixels` across from the edge of the road that the terrain map's
  `red` paints: negative within it. The terrain map draws a road a pixel or two wide, which at a texel a few units across
  shows its steps, and narrows where it falls between two columns or rows of pixels: blurred over three quarters of a
  pixel, and taken where that is 0.36, it runs smoothly, as wide whichever way it runs, a little wider than where the
  map's red is a half: 11 units at cappy's 2048 pixels."""
  from .par import gaussian_filter
  return edge_distance(at_texels(gaussian_filter(red, ROAD_BLUR), pixels, order=3), texel, ROAD_LEVEL)


def painted_road_edges(red, pixels: int, texel: float, widths: RoadWidths = None):
  """`road_edge_distance` of the road as it is painted, and the width, in units, that is painted about each texel's road, or
  both of them None without `widths`, which paint the roads as narrow as `terrainfu ground --road-width` asks, about roadnet's
  lines for them: the terrain map's red keeps the corridor that the woods, the houses and the vehicles keep off."""
  edge = road_edge_distance(red, pixels, texel)
  if widths is None:
    return edge, None
  return narrowed_roads(edge, red, texel * pixels, widths)


def river_edge_distance(blue, pixels: int, texel: float):
  """The same for the water: the rivers are wide enough to keep a half of their blue, where `terrainfu brushes` carves
  their water."""
  return edge_distance(at_texels(blue, pixels, order=3), texel)


def resample(image, pixels: int):
  """An image at a texture's texels, bilinearly at the texels of another, `pixels` square, over the same extent."""
  k = ((np.arange(pixels) + 0.5) * image.shape[0] / pixels - 0.5).astype(np.float32)
  return par.map_grid(image, k, k, 1, "nearest").astype(np.float32, copy=False)


def shrink(image, k: int):
  """An image at a texture's texels, each square of k by k of them averaged: the texture k times coarser, to compare a
  finer one with a coarser."""
  if k == 1:
    return image
  n = image.shape[0] // k
  return image.reshape(n, k, n, k, *image.shape[2:]).mean(axis=(1, 3), dtype=np.float32)


def quieten(colour, amount: float):
  """Turns down the saturation of the greens of `colour`, in place, to `amount` of what it is, keeping each texel's
  lightness: all of it where green leads red by a fifth or more of the colour's own spread, none where red leads, so
  that straw, earth and roofs keep theirs."""
  if amount == 1.0:
    return
  weights = np.array((0.299, 0.587, 0.114), dtype=np.float32)
  for row in range(0, colour.shape[0], 512):
    band = colour[row:row + 512]
    r, g, b = band[..., 0], band[..., 1], band[..., 2]
    spread = np.maximum(band.max(axis=2) - band.min(axis=2), 1.0 / 255.0)
    green = np.clip(((g - r) / spread + 0.05) / 0.3, 0.0, 1.0) * (g >= b)
    lightness = (band * weights).sum(axis=2, keepdims=True)
    band[...] = lightness + (band - lightness) * (1.0 - (1.0 - amount) * green[..., None])


def deepen(colour, earth, snow_cover=None, front=None, front_earth=None, keep=None):
  """Deepens the earth of `colour`, in place: whatever is redder than green, the straw, the stubble, the ploughland, the mud and
  the chalk spoil, has its lightness raised to the power DARK, which darkens it, and its saturation about that lightness
  multiplied by SAT, `earth` being (DARK, SAT). The step between green and not green is soft, 0.06 of the range across, so that
  no edge shows; greens and water weigh nothing, and snow's bluish white next to nothing. `snow_cover`, from 0 to 1 at each
  texel, takes the pass off the earth that lies under snow, as much as the snow lies thick, so that it deepens none in winter.

  `front`, from 0 to 1 at each texel, is how much of the ground there is shelled, no man's land; its earth, mud, spoil and craters
  take the pair `front_earth` in place of `earth`, and not on top of it, by that weight: a soft step between the two lies at its
  edge. Either pair may be None, which is (1, 1).

  `keep`, from 0 to 1 at each texel, is how much of what lies there is not earth, whatever its colour: a city's roofs,
  pavements and gardens, painted before the pass, which has no business with them. It takes the pass off by that weight."""
  dark, saturation = earth or (1.0, 1.0)
  fdark, fsaturation = front_earth or (dark, saturation) if front is not None else (dark, saturation)
  if dark == 1.0 and saturation == 1.0 and fdark == 1.0 and fsaturation == 1.0:
    return
  for row in range(0, colour.shape[0], 512):
    band = colour[row:row + 512]
    weight = np.clip((band[..., 0] - band[..., 1]) / 0.06 + 0.5, 0.0, 1.0)
    if snow_cover is not None:
      weight *= 1.0 - snow_cover[row:row + 512]
    if keep is not None:
      weight *= 1.0 - keep[row:row + 512]
    if front is not None and (fdark, fsaturation) != (dark, saturation):
      shelled = front[row:row + 512][..., None]
      power, chroma = dark + (fdark - dark) * shelled, saturation + (fsaturation - saturation) * shelled
    else:
      power, chroma = dark, saturation
    lightness = band.mean(axis=2, keepdims=True)
    deeper = np.maximum(lightness, 0.0) ** power / np.maximum(lightness, 1e-4) * (lightness + (band - lightness) * chroma)
    band += (deeper - band) * weight[..., None]


def ice_sheet(seed: int, pixels: int, big: float, share: float, win=None):
  """How much of the water is ice, from 0 to 1: patches of it, about `share` of the whole, the same for the texture
  and its specular map."""
  rng = np.random.default_rng(seed + 53)
  return smoothstep(-0.1, 0.2, noise(rng, pixels, big, 90.0, win) + 2.0 * (share - 0.5) + 0.25 * noise(rng, pixels, big, 25.0, win))


WALL_SHARE = 0.125  # the share of the parcels' borders that are a stone wall in place of a hedge
WALL = ((176, 168, 150), 1.8, 1.0)  # a wall's colour, half-width and height, in units


def pair_hash(one, two, key: int = 0):
  """A number from 0 to 1 that two parcels share, whichever is first: what an edge between them is decided by, here and in `borders`."""
  one, two = np.asarray(one, dtype=np.int64), np.asarray(two, dtype=np.int64)
  return (((np.minimum(one, two) * 73856093) ^ (np.maximum(one, two) * 19349663) ^ (key * 83492791)) & 0x7fffffff) % 1000 / 1000.0


class Parcels:
  """Land cut into parcels about points jittered from a grid `spacing` units apart, over a terrain `size` across.

  The first thing it draws from `rng` is the points, so that the same seed cuts the same parcels for whatever draws
  from it after: `terrainfu ground`'s fields, and `terrainfu detail`'s hedgerows along their edges.

  Its tables are those of a terrain `size` across, and a point beyond them takes the cell that wraps round to it (a point inside them
  takes its own, so that nothing changes there): the parcels of a map's ring, painted over a larger world from the map's size, are
  then the map's own at its edge, with the same shape, strips and crops, and repeat every `size` units further out."""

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
        cx, cy = (ax + dx - self.lo[0]) % self.span[0], (ay + dy - self.lo[1]) % self.span[1]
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

  def pieces(self, cx, cy, strip, run):
    """Of the strip of a parcel at each point `run` units along it, where a preset has "lengths": the piece of it
    there and the piece beside, and the distance to the cut between them. The cuts fall unevenly, so that no two
    pieces are alike and no row of them steps like courses of brick, and some strips are not cut at all."""
    lo, hi = self.preset["lengths"]
    parcel = cy.astype(np.int64) * self.span[0] + cx
    h = ((parcel * 2654435761) ^ ((strip + 7919) * 83492791)) & 0x7fffffff
    length = (lo + (hi - lo) * ((h % 977) / 976.0)).astype(np.float32)
    at = run / length + ((h // 977) % 991) / 990.0
    cell = np.floor(at).astype(np.int64)

    def cut(n):
      # where the cut before the n-th piece falls, in lengths: up to 0.4 of one either side of even
      j = ((h ^ ((n + 104729) * 19349663)) * 1274126177) & 0x7fffffff
      return n + ((j >> 11) % 1009 / 1008.0 - 0.5) * 0.8

    before, after = cut(cell), cut(cell + 1)
    piece = np.where(at < before, cell - 1, np.where(at >= after, cell + 1, cell))
    start = np.where(at < before, cut(cell - 1), np.where(at >= after, after, before))
    end = np.where(at < before, before, np.where(at >= after, cut(cell + 2), after))
    past, short = (at - start) * length, (end - at) * length
    beside = np.where(past < short, piece - 1, piece + 1)
    # one strip in four runs the whole of its parcel
    whole = (h >> 7) % 4 == 0
    piece = np.where(whole, 0, piece)
    beside = np.where(whole, 0, beside)
    near = np.where(whole, 1e4, np.minimum(past, short))
    return piece, beside, near.astype(np.float32)

  def cut(self, cx, cy, x, y, texel):
    """As `parcel`, for a preset with "lengths", whose strips are cut across into pieces, each of one crop: the colour,
    height and rows as RGBHR, and the distance, in units, to the nearest of the lines between pieces."""
    theta = self.angle[cy, cx]
    width = self.width[cy, cx]
    along = (x * np.cos(theta) + y * np.sin(theta)) / width + self.phase[cy, cx]
    strip = np.floor(along)
    frac = along - strip
    striped = self.striped[cy, cx]
    strip = np.where(striped, strip, 0).astype(np.int64)
    other = np.where(frac < 0.5, strip - 1, strip + 1)
    gap = np.where(striped, np.minimum(frac, 1 - frac) * width, 1e4)
    cover = np.where(striped, np.clip(0.5 + gap / texel, 0.5, 1.0), 1.0).astype(np.float32)
    run = y * np.cos(theta) - x * np.sin(theta)
    out, line = 0.0, gap.astype(np.float32)
    for k, (lane, share) in enumerate(((strip, cover), (other, 1 - cover))):
      piece, beside, near = self.pieces(cx, cy, lane, run)
      # a parcel that isn't farmed in strips is left whole
      near = np.where(striped, near, 1e4).astype(np.float32)
      first = np.clip(0.5 + near / texel, 0.5, 1.0)
      piece, beside = np.where(striped, piece, 0), np.where(striped, beside, 0)
      here = self.crop(cx, cy, lane * 1009 + piece) * first[..., None] \
          + self.crop(cx, cy, lane * 1009 + beside) * (1 - first[..., None])
      out = out + here * share[..., None]
      if k == 0:
        line = np.minimum(line, near)
    return out.astype(np.float32), line

  def parcel(self, cx, cy, x, y, texel):
    """The colour of a parcel at each point, its crops' height, and how plainly their rows show, as RGBHR,
    its strips' edges smoothed over a texel."""
    if "lengths" in self.preset:
      return self.cut(cx, cy, x, y, texel)[0]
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
    if "lengths" in self.preset:
      gap = self.cut(cx1, cy1, x, y, texel)[1]
    one, two = cy1.astype(np.int64) * self.span[0] + cx1, cy2.astype(np.int64) * self.span[0] + cx2
    shared = pair_hash(one, two)
    extra = np.stack((edge, across, self.spacings[cy1, cx1], self.tint[cy1, cx1], gap,
                      np.where(one < two, shared, 2.0), pair_hash(one, two, 1)), axis=-1)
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


def scatter_keep(boxes, terrain, buildings, size):
  """What no shell hole falls on, at 2048 texels square over the terrain: the airfields and gun pits, the roads and rivers, and the buildings."""
  keep = kept_mask(boxes, size, 2048)
  if terrain is not None:
    from .par import maximum_filter
    at = ((np.arange(2048) + 0.5) / 2048 * terrain.shape[0]).astype(np.int64)
    keep |= maximum_filter((terrain[..., 0] > 0.2) | (terrain[..., 2] > 0.2), size=max(3, terrain.shape[0] // 512) | 1)[at][:, at]
  if buildings:
    from .par import maximum_filter
    keep |= maximum_filter(country.footprints(buildings, size, 2048), size=max(3, int(round(30.0 * 2048 / size[0])) | 1))
  return keep


def kept_mask(boxes, size, pixels: int):
  """A mask of the boxes at `pixels` square, from the terrain's north-west corner."""
  out = np.zeros((pixels, pixels), dtype=bool)
  for x0, y0, x1, y1 in boxes:
    c0, c1 = (int((v + size[0] / 2) / size[0] * pixels) for v in (x0, x1))
    r0, r1 = (int((size[1] / 2 - v) / size[1] * pixels) for v in (y1, y0))
    out[max(r0, 0):max(r1 + 1, 0), max(c0, 0):max(c1 + 1, 0)] = True
  return out


UNWINDOWED = ()
# what paints no detail map, though it runs on windows: London's ground has its own fine relief
NO_DETAIL_MAP = ("london",)


def unwindowed(preset: dict):
  """What `preset` paints that is not yet made to run on a window of the picture (see `tiled`): such a ground is painted whole, in one process."""
  return [k for k in UNWINDOWED if k in preset]


def ground(heights, terrain, size, z_range, pixels: int, preset: dict, seed: int, front=None, city=None,
           garden_city=None, snowline=None, buildings=None, boxes=(), survey=None, houses=None, roughness=1.0, road_widths=None,
           rails=None, coarse_front=False, fields_size=None, win=None, plan=None, measures=None, cinders=None):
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

  `roughness` is the ground material's, which multiplies the normal map's slopes as it is drawn (see `relief`): the rows'
  relief, a furrow's own depth in metres, is painted that much shallower, and only where the texels hold its rows
  cleanly (see `holds`). The colours of the rows are not changed by either.

  `snowline` is the height in metres above which snow lies in spring; the season's preset raises it, or has none.
  `buildings`, as `chart.read_buildings` reads them from the .map, and `boxes`, as `keep_off` reads the airfields and
  gun pits, are for a preset that paints what lies about a village and behind the front (see `country`). `survey`, the
  survey's classes, and `houses`, the path of a list of terraces, are for the london preset (see `london`)."""
  from .par import gaussian_filter
  rng = np.random.default_rng(seed)
  win = win if win is not None else Window(pixels)
  if not win.whole and unwindowed(preset):
    raise NotImplementedError("a window of a ground with " + ", ".join(unwindowed(preset)) + ": paint it whole")
  shape = win.shape
  sx, sy = size
  lo, hi = z_range
  big = max(sx, sy)
  detail = preset["detail"]

  def own(k: int):
    """A stream of random numbers of a detail's own, so that whether a size draws it moves nothing else."""
    return np.random.default_rng([seed, 71, k])

  # the texels' centers in the world, rows from the north, painted a band of rows at a time
  xs, ys = win.xs(sx), win.ys(sy)
  texel = sx / pixels
  farm = Fields(rng, fields_size or size, preset)
  colour = np.empty((*shape, 3), dtype=np.float32)
  crops = np.empty(shape, dtype=np.float32)
  amplitude = np.empty(shape, dtype=np.float32)
  edges = np.empty(shape, dtype=np.float32)
  pairs = np.empty(shape, dtype=np.float32)  # what the parcels at an edge decide it by: a hedge, or a wall
  furrows = np.empty(shape, dtype=np.float32)
  held = np.empty(shape, dtype=np.float32)  # how cleanly the texels hold the rows' relief
  tramlines = np.empty(shape, dtype=np.float32)
  headlands = np.empty(shape, dtype=np.float32)
  tracks = preset.get("tracks")
  track = np.empty(shape, dtype=np.float32) if tracks else None
  gaps = np.empty(shape, dtype=np.float32) if "ditch" in preset else None
  raised = preset.get("ridges")
  if raised:
    low_ = at_texels(z_range[0] + (z_range[1] - z_range[0]) * heights, win) < raised["below"]
    beds = np.zeros(shape, dtype=np.float32)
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

  def fields(row, stop):
    """The fields' rows from `row` to `stop`, a band of them: nothing is shared with another band, so they run at once."""
    x, y = np.meshgrid(xs, ys[row:stop])
    f = farm.colour(x, y, texel)
    band = slice(row, stop)
    colour[band], crops[band], edges[band], pairs[band] = f[..., :3], f[..., 3], f[..., 5], f[..., 11]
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
    held[band] = holds(f[..., 7], texel)
    if preset.get("row_breaks"):
      # rows closer than a texel can hold fade, rather than alias
      furrows[band] *= shows(f[..., 7], texel).astype(np.float32)
    if raised:
      # a share of the parcels of the low plain lie in raised beds, which run with their strips
      bedded = low_[band] & (f[..., 8] < 2.0 * raised["share"] - 1.0) & (f[..., 5] > 4.0)
      beds[band] = bedded * np.cos(2 * np.pi * f[..., 6] / raised["spacing"]) * shows(raised["spacing"], texel)
    if tracks:
      # a cart track a little way in from one side of the edge, where a hedge does not stand over it
      _, half, share = tracks
      track[band] = cover(f[..., 5] - 6.5, half, texel) * (f[..., 10] < share)
    if gaps is not None:
      gaps[band] = f[..., 9]
    # a balk of grass between strips, which a coarse texel shows faintly, or not at all
    lie = cover(f[..., 9], balk, texel) * 0.8
    colour[band] += (balk_colour - colour[band]) * lie[..., None]

  par.each(shape[0], fields, shape[0] * shape[1], most=128)

  vary = 1.0 + preset["variation"] * (noise(rng, pixels, big, 1200.0, win) + 0.5 * noise(rng, pixels, big, 250.0, win))
  colour *= vary[..., None]
  del vary

  # the finest noise, crowns and clods a few units across, where the texels can hold it, mottling the fields, the
  # hedges and the woods
  fine = None
  if shows(7.0, texel) > 0:
    fine = blobs(own(1), pixels, big, 3.5, win) * np.float32(shows(7.0, texel))

  # the fields' own texture: patches of lighter, warmer, drier ground and darker, greener, damper, then
  # fine grain, each field with a strength of its own
  mottle = 0.5 * noise(rng, pixels, big, 500.0, win) + 0.8 * noise(rng, pixels, big, 150.0, win) + \
           0.6 * noise(rng, pixels, big, 45.0, win) + 0.4 * noise(rng, pixels, big, 14.0, win)
  if shows(14.0, texel) > 0:
    mottle += 0.3 * np.float32(shows(14.0, texel)) * noise(own(2), pixels, big, 7.0, win)
  if fine is not None:
    mottle += 0.25 * fine
  mottle *= preset["mottle"] * amplitude
  del amplitude
  # the grain is a texel's own, and so a stream's own, so that it moves nothing drawn after it
  grain = gaussian_filter(keyed_normal(_state_words(own(0)), win), 0.6)
  grain *= np.float32(preset["grain"] / white_deviation(0.6))
  light = 1.0 + mottle + grain + preset["rows"] * furrows + preset["tramlines"] * tramlines + paler * headlands
  warm = 0.2 * mottle
  colour[..., 0] *= light + warm
  colour[..., 1] *= light
  colour[..., 2] *= light - warm
  del mottle, grain, light, warm, headlands
  if preset.get("row_breaks"):
    furrows *= smoothstep(-0.45, 0.35, noise(own(6), pixels, big, 45.0, win))
  crops += preset["row_relief"] / roughness * furrows * held
  del held
  if raised:
    colour *= 1.0 + raised["strength"] * beds[..., None]
    crops += 0.35 * beds
    del beds, low_
  snow = preset.get("snow", 0.0)
  rows = furrows if snow else None
  del furrows, tramlines

  def paint(where, rgb):
    nonlocal colour
    target = np.asarray(rgb, dtype=np.float32) / 255.0

    def band(lo, hi):
      colour[lo:hi] += (target - colour[lo:hi]) * where[lo:hi, ..., None]

    # a band of rows at a time, on every core: the same sums, texel by texel
    par.each(colour.shape[0], band, colour.size, minimum=64)

  # the chalk on the rises, the damp in the hollows, and a crop's blotches
  if "lie" in preset:
    country.lie(colour, heights, size, z_range, preset, seed, win, None if plan is None else plan.lie_std, measures)
  if tracks:
    paint(track * 0.85, tracks[0])
    crops *= 1.0 - 0.6 * track
    del track

  wet_ditches = None
  if gaps is not None:
    wet_ditches = country.ditches(colour, crops, edges, gaps, size, preset, seed, None, win)
    del gaps

  # a hedge along the edges of the parcels, with gaps; where the texels can hold them, its bushes swell and narrow it
  hedge_colour, half, tall = preset["hedge"]
  width = half
  if shows(12.0, texel) > 0:
    width = half * (1.0 + 0.25 * np.float32(shows(12.0, texel)) * noise(own(3), pixels, big, 6.0, win))
  standing_key = (state_key(rng), pixels, big, 300.0)
  standing = smoothstep(-0.6, 0.0, noise(rng, pixels, big, 300.0, win))
  if plan is not None and plan.hedge is None:
    # where the hedges stand is this noise, which `borders` reads for the models: its lattice, and its measure, are the plan's
    plan.hedge = LATTICES[standing_key][:2]
  # a share of the borders are a wall of stone in its place, a pale line with no gaps, by what the two parcels decide (`borders` decides the same)
  walled = (pairs < WALL_SHARE).astype(np.float32)
  del pairs
  hedge = smoothstep(width, 0.45 * width, edges) * standing * (1.0 - walled)
  hedge *= 0.8 + 0.2 * noise(rng, pixels, big, 20.0, win)
  del width
  # and trees grow out of it here and there, crowns darker and a little wider than it, and taller
  trees = np.zeros_like(hedge)
  if shows(18.0, texel) > 0:
    trees += smoothstep(0.35, 0.6, noise(own(4), pixels, big, 9.0, win)) * smoothstep(2.2 * half, 1.0 * half, edges) * standing
    trees *= np.float32(shows(18.0, texel))
  del standing
  trees *= 1.0 - walled
  wall_colour, wall_half, wall_tall = WALL
  wall = smoothstep(wall_half, 0.45 * wall_half, edges) * walled
  del walled
  paint(hedge * 0.9 * country.STANDING_PAINT, hedge_colour)
  paint(trees * 0.92 * country.STANDING_PAINT, np.asarray(hedge_colour) * 0.85)
  paint(wall * 0.95, wall_colour)
  if fine is not None:
    colour *= (1.0 + 0.3 * np.maximum(hedge, trees) * fine)[..., None]
  crops += (hedge * tall + trees * 2.0 * tall) * 1.0 + wall * wall_tall
  hedged = np.maximum(np.maximum(hedge, trees), wall) if snow else None
  del edges, hedge, trees, wall

  # the slope of the ground, in degrees
  h, w = heights.shape
  gy, gx = np.gradient(lo + (hi - lo) * heights, sy / (h - 1), sx / (w - 1))
  slope = at_texels(np.degrees(np.arctan(np.hypot(gx, gy))), win)
  paint(smoothstep(*preset["bare_slope"], slope) * 0.7, preset["chalk"])

  # what goes by the ground's height: the upland of a mountain preset, and snow above a snowline. Its noise has a stream
  # of its own, so that it moves nothing else
  upland = preset.get("upland")
  rise = SNOWLINE_RISE.get(preset.get("season", "summer")) if snowline is not None else None
  rock = line = None
  if upland or rise is not None:
    urng = np.random.default_rng(seed + 53)
    level = at_texels(lo + (hi - lo) * heights, win)
    broad = noise(urng, pixels, big, 600.0, win)
    rough = noise(urng, pixels, big, 90.0, win)
    # how far a slope faces north, where snow holds on lower
    north = at_texels(gy / np.sqrt(gx * gx + gy * gy + 1.0), win)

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
    grass *= (1.0 + 0.11 * noise(urng, pixels, big, 170.0, win) + 0.07 * noise(urng, pixels, big, 30.0, win))[..., None]
    mix(grass, pasture * 0.95)
    crops *= 1.0 - pasture
    del grass
    rock = smoothstep(*upland["rock"], slope + 5.0 * rough).astype(np.float32)
    strata = 1.0 + 0.13 * noise(urng, pixels, big, 45.0, win) + 0.08 * noise(urng, pixels, big, 12.0, win)
    mix(shade("rock_colour") * strata[..., None], rock * 0.95)
    del strata, pasture
  high_water = None
  if "terraces" in preset or "summits" in preset or "planted" in preset:
    land_ = country._land(heights, size, z_range, pixels, win=win, measures=measures)
    if "planted" in preset:
      country.planted(colour, crops, heights, size, z_range, preset, seed, land_, farm, roughness, win, measures)
    if "terraces" in preset:
      country.terraces(colour, crops, heights, size, z_range, preset, seed, land_, win, measures)
    if "summits" in preset:
      high_water = country.summits(colour, crops, heights, size, z_range, preset, seed, land_, win, None if plan is None else plan.summit_ponds, measures)
    del land_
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
    cover_ = snow * (1.0 - 0.65 * smoothstep(26.0, 44.0, slope)) * (0.94 + 0.06 * noise(srng, pixels, big, 160.0, win))
    cover_ = (cover_ * (1.0 - 0.55 * hedged)).astype(np.float32)
    drift = 1.0 + 0.025 * noise(srng, pixels, big, 40.0, win) + 0.04 * rows
    del hedged, rows

    def lay_snow():
      nonlocal colour
      colour += (white * drift[..., None] - colour) * cover_[..., None]
  elif line is not None:
    white = white_line
    drift_line = 1.0 + 0.025 * noise(urng, pixels, big, 40.0, win)

    def lay_snow():
      mix(white * drift_line[..., None], line * 0.97)
  del slope

  # what stands out of snow of the villages' ground and the shell holes
  through = np.zeros(shape, dtype=np.float32) if snow and ("girdle" in preset or "scatter" in preset) else None
  if through is not None and wet_ditches is not None:
    # the reeds along a ditch stand out of snow
    np.maximum(through, wet_ditches * 0.9, out=through)
  # a ruin has no yard or gardens of its own, where the preset paints what it stands in
  whole, ruins = buildings, []
  if buildings and "rubble" in preset:
    whole = [b for b in buildings if not b[0].startswith("ruin_")]
    ruins = [b for b in buildings if b[0].startswith("ruin_")]
  if "girdle" in preset and whole:
    airfields = [b for b in boxes if b[2] - b[0] > 100.0]
    beds = {"wet_meadow": preset["girdle"]["gardens"][0], "crops": [(c,) for c in preset["girdle"]["gardens"][1:]]}
    country.girdle(colour, crops, whole, size, preset, seed, lambda x, y: gardens(x, y, beds, seed),
                   kept_mask(airfields, size, 2048) if airfields else None, through, win,
                   None if plan is None else plan.girdle)
  if ruins:
    country.rubble(colour, crops, ruins, size, preset, seed, through, win, measures)
  if "scatter" in preset and front is not None:
    if plan is not None:
      country.holes(colour, crops, front, None, size, preset, seed, through, win, plan.holes)
    else:
      country.holes(colour, crops, front, scatter_keep(boxes, terrain, buildings, size), size, preset, seed, through, win)
  if through is not None:
    cover_ *= 1.0 - through
    del through

  if terrain is None and front is not None:
    terrain = np.zeros((2, 2, 3), dtype=np.float32)
  if terrain is None and lay_snow:
    lay_snow()
  if terrain is not None:
    scene = at_texels(terrain, win)
    roads, woods, rivers = scene[..., 0], scene[..., 1], scene[..., 2]
    banks = np.clip(gaussian_filter(rivers, 20.0 * pixels / sx) * 4.0, 0.0, 1.0)
    paint(banks * 0.8, preset["wet_meadow"])
    del banks
    if "meadows" in preset:
      country.meadows(colour, heights, rivers, size, z_range, preset, seed, win, measures)
    if "shingle" in preset:
      bed = smoothstep(0.1, 0.2, rivers) * (1.0 - smoothstep(0.42, 0.55, rivers))
      paint(bed * (0.82 + 0.18 * noise(np.random.default_rng(seed + 59), pixels, big, 14.0, win)), preset["shingle"])
      if "braids" in preset:
        country.braids(colour, bed, size, preset, seed, win, None if plan is None else plan.braids)
      del bed
    # London's yards, greens and houses' plots take the fields' place in its city, under any snow
    town = None
    if "london" in preset and survey is not None and houses is not None and city is not None:
      from .london import City
      town = City(survey, houses, city, size, pixels, preset, seed, win, measures)
      town.land(colour, crops, woods, rivers)
    # a city of gardens has them in the fields' place, under any snow
    if garden_city is not None:
      inside = at_texels(garden_city, win)
      for row in range(0, shape[0], 256):
        band = slice(row, row + 256)
        colour[band] += (gardens(xs, ys[band], preset, seed) / 255.0 - colour[band]) * (inside[band] * 0.92)[..., None]
      del inside
    # the roads' and the rivers' edges, as distances, so that their own edges are as crisp as a texel, and a grass verge
    # runs along the roads and reeds and mud along the rivers, under any snow, as `road_edge_distance` says
    if plan is not None and plan.road_edge is not None:
      # the edges are distances that no halo holds, made once for the picture
      road_edge, road_width = win.of(plan.road_edge), None if plan.road_width is None else win.of(plan.road_width)
      river_edge = win.of(plan.river_edge)
    else:
      (road_edge, road_width), river_edge = par.together(
          lambda: painted_road_edges(terrain[..., 0], pixels, texel, road_widths),
          lambda: river_edge_distance(terrain[..., 2], pixels, texel))
    # a narrowed road has its verge and its ruts in proportion to its width, and is where it is painted: the relief sinks it
    # and the specular map shines it there, not in the corridor that the terrain map draws
    scale = None if road_width is None else np.clip(road_width / ROAD_NOMINAL, 0.45, 1.0).astype(np.float32)
    if road_widths:
      roads_painted = np.clip(0.5 - road_edge / texel, 0.0, 1.0).astype(np.float32)
    verge_colour, verge = detail["verge"]
    if scale is not None:
      verge = verge * scale
    paint(cover(road_edge - verge / 2, verge / 2, texel) * 0.75, verge_colour)
    bank_colour, bank = detail["bank"]
    paint(cover(river_edge - bank / 2, bank / 2, texel) * 0.8, bank_colour)
    if "reeds" in preset:
      country.reeds(colour, river_edge, size, preset, seed, win)
    if lay_snow:
      lay_snow()
    standing_water = None if wet_ditches is None else wet_ditches * preset["ditch"]["wet"]
    if high_water is not None:
      standing_water = high_water if standing_water is None else np.maximum(standing_water, high_water)
    if "flood" in preset:
      under = country.flood(colour, heights, rivers, size, z_range, preset, seed, win, measures)
      standing_water = under if standing_water is None else np.maximum(standing_water, under)
    if "ponds" in preset and whole:
      pond = country.ponds(colour, crops, whole, size, preset, seed, win, measures)
      standing_water = pond if standing_water is None else np.maximum(standing_water, pond)
    # the terrain map keeps its woods off the roads and rivers that cross them, but the forest floor runs
    # on under their edges, so that the water and the roads, painted over it, meet it without a seam
    from .par import maximum_filter
    near = np.maximum(roads, rivers) > 0.02
    woods = np.where(near, maximum_filter(woods, size=7), woods)
    del near
    # crowns stand out of a wood's edge, and gaps open in it, where the texels can hold them
    if shows(16.0, texel) > 0:
      ragged = noise(own(5), pixels, big, 8.0, win) * np.float32(shows(16.0, texel))
      woods = np.clip(woods + 0.8 * woods * (1.0 - woods) * ragged, 0.0, 1.0)
      del ragged
    if front is not None:
      # no fields, hedges or woods in no man's land: the earth is painted over them, after the woods and
      # before the roads and water, which cross it
      shelled = Front(front, size, pixels, preset, seed, woods, rivers, coarse_front, win, plan)
      woods = woods * (1.0 - shelled.alpha)
    canopy = smoothstep(0.3, 0.7, woods)
    paint(canopy * (0.85 + 0.15 * noise(rng, pixels, big, 60.0, win)), preset["forest_floor"])
    # the rest of the city, where only a part of it is gardens
    paved = None if city is None or garden_city is city or town else city if garden_city is None else \
        np.where(garden_city > 0.5, 0.0, city)
    if garden_city is not None:
      # its pavements, along the streets, trodden clear of most of any snow
      paving = np.asarray(preset.get("city", (176, 166, 146)), dtype=np.float32)
      if snow:
        paving = paving + (np.asarray(preset["snow_colour"], dtype=np.float32) - paving) * 0.35
      paint(at_texels(garden_city, win) * (1.0 - woods) * cover(road_edge - PAVEMENT / 2, PAVEMENT / 2, texel) * 0.9,
            paving)
    if paved is not None:
      # a city's ground: paved, sandy brown and light grey like its roads, over the fields and the gardens, but
      # not the parks, which are woods, nor the roads and water, which are painted after
      inside = at_texels(paved, win)
      paint(inside * (1.0 - woods) * 0.95, preset.get("city", (176, 166, 146)))
    if cinders is not None:
      # the ground of a dock between its quay and its road: trodden cinders and earth, painted over the meadow, the woods and the city's ground, and under the roads and water
      inside = at_texels(cinders, win)
      if town is not None and getattr(town, "kept", None) is not None:
        inside = inside * (1.0 - town.kept)  # not over the roofs and paving that the city painted
      cinder = (np.array(preset["london"]["plots"]["earth"], dtype=np.float32) * 0.5 + np.asarray(preset.get("city", (176, 166, 146)), dtype=np.float32) * 0.5) / 255.0 * 0.9
      for row in range(0, shape[0], 256):
        band = slice(row, row + 256)
        colour[band] += (cinder - colour[band]) * (inside[band] * 0.95)[..., None]
      del inside
    if upland:
      woods_high = canopy * (1.0 - 0.7 * rock)
      if upland["leaf"]:
        mix(shade("bare_woods"), 0.9 * woods_high * smoothstep(*upland["leaf"], level + 150.0 * broad))
      firs = smoothstep(0.05, 0.45, noise(urng, pixels, big, 260.0, win) + 0.3 * noise(urng, pixels, big, 70.0, win))
      mix(shade("conifer"), 0.85 * woods_high * firs * smoothstep(*upland["conifers"], level + 150.0 * broad))
      del woods_high, firs
    if "woods_palette" in preset:
      # the crowns turn, a tree at a time and a stand at a time
      palette = np.array(preset["woods_palette"], dtype=np.float32) / 255.0
      at = np.clip(0.5 + 0.5 * (0.8 * noise(srng, pixels, big, 110.0, win) + 0.5 * noise(srng, pixels, big, 400.0, win)), 0.0, 1.0)
      at *= len(palette) - 1
      first = np.minimum(at.astype(np.int32), len(palette) - 2)
      turned = palette[first] + (palette[first + 1] - palette[first]) * (at - first)[..., None]
      colour += (turned - colour) * (canopy * 0.92)[..., None]
      del at, first, turned
    # the crowns, dappled, and where the texels can hold them, a crown at a time
    dapple = 0.35 * noise(rng, pixels, big, 18.0, win) + 0.2 * noise(rng, pixels, big, 7.0, win)
    if fine is not None:
      dapple += 0.3 * fine
    colour *= (1.0 + canopy * dapple)[..., None]
    del dapple
    if snow:
      # snow among the bare trees, in specks
      speck = smoothstep(-0.2, 0.5, noise(srng, pixels, big, 9.0, win) + 0.4 * noise(srng, pixels, big, 3.0, win))
      colour += (white - colour) * (canopy * preset["woods_snow"] * speck)[..., None]
      del speck
    elif line is not None:
      # above the snowline the woods stand out of the snow, which lies in specks among them
      speck = smoothstep(-0.3, 0.4, noise(urng, pixels, big, 9.0, win) + 0.4 * noise(urng, pixels, big, 3.0, win))
      mix(white, canopy * line * 0.6 * speck)
      del speck
    del canopy
    paved = np.clip(0.5 - road_edge / texel, 0.0, 1.0)
    if front is not None:
      colour += (shelled.colour - colour) * shelled.alpha[..., None]
      if standing_water is not None:
        standing_water = standing_water * (1.0 - shelled.alpha)
      if "paths" in preset:
        country.paths(colour, front, size, preset, seed, win, None if plan is None else plan.paths)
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
    if preset.get("earth") or preset.get("front_earth"):
      # the earth is deepened before the roads, the rails and the squares are laid on it, which are not earth, and the water
      # after it; the woods' turned crowns, redder than green, are earth to it, and no man's land's has a pair of its own;
      # London's roofs, pavements and gardens, which are painted already, are not
      deepen(colour, preset.get("earth"), cover_ if snow else None, shelled.alpha if front is not None else None,
             preset.get("front_earth"), town.kept if town else None)
    # the wheels wear two darker lanes along a road, a little in from its edges, with its crown between them, where
    # the texels are finer than the lanes lie in from the edge; but not about a village's square, which is no road
    road = np.array(preset["road"], dtype=np.float32) / 255.0
    darker, inset = detail["ruts"]
    worn = np.ones(track.shape, dtype=np.float32)
    if scale is not None:
      inset = inset * scale
    rutted = smoothstep(1.5, 1.0, texel / inset)
    if np.any(rutted > 0):
      widest = maximum_filter(np.maximum(-road_edge, 0.0), size=max(3, int(round(12.0 / texel)) | 1))
      lanes = smoothstep(9.0, 6.5, widest) * rutted
      del widest
      worn -= lanes * darker * cover(road_edge + inset, 0.8, texel)
      worn += lanes * 0.05 * smoothstep(inset + 1.0, inset + 2.0, -road_edge)
      del lanes
    if preset.get("ruts"):
      # a road in snow is a dark, trodden line, ruts darker and lighter by turns
      worn *= np.clip(1.15 - preset["ruts"] * (0.5 + 0.9 * noise(srng, pixels, big, 5.0, win) + 0.5 * noise(srng, pixels, big, 30.0, win)),
                      1.15 - preset["ruts"], 1.15)
    if rails:
      # a railway's bed is laid before the roads, which cross it: the pale crossing is the road's own
      from .rails import paint as paint_rails
      rails = rails.window(win)
      paint_rails(rails, colour, 1.0 if snow else 0.0, white if snow else (1.0, 1.0, 1.0))
      crops *= 1.0 - rails.bed
      crops += rails.raised / np.float32(roughness)
    colour += (road * worn[..., None] - colour) * track[..., None]
    if town:
      town.streets(colour, track, road_edge, woods, rivers)
    if "girdle" in preset:
      # a road is flat where it runs through a village's closes, whose hedges and trees would else shade it
      crops *= 1.0 - np.clip(track, 0.0, 1.0)
    if "squares" in preset:
      grass, share = preset["squares"]
      square = smoothstep(9.0, 13.0, maximum_filter(np.maximum(-road_edge, 0.0), size=max(3, int(round(12.0 / texel)) | 1)))
      patch = smoothstep(-0.35, 0.45, noise(own(7), pixels, big, 13.0, win) + 0.5 * noise(own(8), pixels, big, 5.0, win))
      paint((square * track * patch * share).astype(np.float32), grass)
      del square, patch
    del worn, road_edge, road_width, scale
    wet = np.clip(0.5 - river_edge / texel, 0.0, 1.0)
    paint(wet, preset["water"])
    if preset.get("ice"):
      paint(wet * ice_sheet(seed, pixels, big, preset["ice"], win), preset["ice_colour"])
    del wet, river_edge
    if standing_water is not None:
      rivers = np.maximum(rivers, standing_water)
    maps = (roads_painted if road_widths else roads, woods, rivers) + ((shelled,) if front is not None else ())
    np.clip(colour, 0.0, 1.0, out=colour)
    quieten(colour, preset["greens"])
    return colour, crops, maps

  np.clip(colour, 0.0, 1.0, out=colour)
  quieten(colour, preset["greens"])
  return colour, crops, None


def relief(heights, crops, terrain, size, z_range, cell: float, pixels: int, preset: dict, seed: int,
           detail: float = 60.0, band=(-5.0, 2.0), roughness: float = 1.0, front_relief: float = 1.0, win=None, broad=None):
  """The mega-map's normal map and specular map, `pixels` square, as arrays of RGB from 0 to 1, and its
  height, from 0 to 1, which parallax reads from a normal map's alpha.

  The height is the relief's fine part: what is left of it, in metres, when its blur of `detail` metres is taken away,
  from the `band`'s low, black, to its high, white, and clipped beyond. The shader takes white as the surface of the
  mesh, and shifts the texture down from it, so a height with the land's broad swells in it would slide the ground
  against everything that stands on it, by as many metres as the swells are deep: parallax is for the trenches, the
  craters, the banks and the furrows. The band lies mostly below zero, so that the ground's median is near the surface
  and slides little, and the craters, which go down, have the room: on Cappy 6.5% of the texels are more than a metre
  below the blur, a tenth of them deeper than 2.5 m, and 7% are above it, which a bank or a rim may be without going
  higher than the mesh. The normal map keeps all of the slopes. The fourth value is the band, so that
  parallax can be set to the depth that the height shows (see `true_parallax`).

  The normal map is in the texture's space, its red along the texture's s, east, and its green along
  its t, south, down the image, as the engine's tangents run. Its relief is the land's finer than its
  cells, whose faces show the rest, and what stands on it or is sunk into it: the crops, the woods,
  and the rivers and roads.

  The height is the same but for the woods' canopy, which shades the normal map and is left out of the height: the
  trees are models, and a canopy that parallax shifted would swim beneath them.

  The material's `roughness` multiplies the normal map's slopes as it is drawn, and the land's relief, which is faint, is
  painted for it. The canopy's lumps (and the fields' rows, in `ground`) are the crowns' own relief, in metres, and so they are
  painted that much shallower:
  without it a crown a few metres high reads as a face that is all but upright, and half of them are black in a low sun,
  beyond where the trees are drawn, which foreshortens them into stripes along the slopes.

  `front_relief` multiplies the front's craters and trenches in the normal map alone, as a low roughness takes their depth away: the
  height that parallax reads, and the shell holes' water, are as the front draws them.
  """
  from .par import gaussian_filter
  win = win if win is not None else Window(pixels)
  rng = np.random.default_rng(seed + 1)
  sx, sy = size
  lo, hi = z_range
  texel = sx / pixels

  land = lo + (hi - lo) * at_texels(heights, win, order=3)
  # the land less its blur: the blur is of the whole picture, and a tile is given its part of it, made once
  height = (land - (win.of(broad) if broad is not None else gaussian_filter(land, 0.5 * cell / texel))) * preset["relief"]
  del land

  amplitude, wavelength = preset["undulation"]
  # snow smooths the land: the rows, hedges and the land's undulation are filled in, and softened
  snow = preset.get("snow", 0.0)
  height += amplitude * (1.0 - 0.6 * snow) * noise(rng, pixels, max(sx, sy), wavelength, win) + crops * (1.0 - 0.8 * snow)
  if snow:
    height += snow * 0.7 * (gaussian_filter(height, 1.5) - height)

  shine = preset["shine"]
  specular = np.full(win.shape, shine["fields"], dtype=np.float32)

  bare = height  # the height that parallax reads, which is without the woods' canopy

  if terrain is not None:
    roads, woods, rivers = terrain[:3]
    stand, lumps, crown = preset["canopy"]
    canopy = gaussian_filter(smoothstep(0.3, 0.7, woods), 1.5)
    dug = (gaussian_filter(smoothstep(0.25, 0.75, rivers), 1.0) * preset["river_depth"]
           + gaussian_filter(smoothstep(0.25, 0.75, roads), 1.0) * preset["road_depth"])
    bare = height - dug
    height = height + canopy * (stand + lumps / roughness * noise(rng, pixels, max(sx, sy), crown, win)) - dug
    del dug
    if len(terrain) > 3 and front_relief != 1.0:
      height = height + terrain[3].height * ((front_relief - 1.0) * (1.0 - 0.8 * snow))

    specular += (shine["woods"] - specular) * canopy
    specular += (shine["roads"] - specular) * smoothstep(0.25, 0.75, roads)
    if len(terrain) > 3:
      shelled = terrain[3]
      specular += (shelled.specular - specular) * shelled.alpha
    water = smoothstep(0.25, 0.75, rivers)
    specular += (shine["water"] - specular) * water
    if preset.get("ice"):
      specular += (shine["ice"] - specular) * water * ice_sheet(seed, pixels, max(sx, sy), preset["ice"], win)

  south, east = np.gradient(height, texel)
  normal = np.dstack((-east, -south, np.ones_like(east)))
  normal /= np.linalg.norm(normal, axis=2, keepdims=True)

  black, white = band
  fine = bare - gaussian_filter(bare, detail / texel, mode="nearest")
  fine = np.clip((fine - black) / (white - black), 0.0, 1.0)

  return normal * 0.5 + 0.5, np.repeat(specular[..., None], 3, axis=2), fine.astype(np.float32), (black, white)


def broad_land(heights, z_range, cell: float, pixels: int, size):
  """The land's blur over `0.5 * cell` units, over the whole picture, in metres, which `relief` takes from the land: made once for the tiles."""
  from .par import gaussian_filter
  lo, hi = z_range
  land = lo + (hi - lo) * at_texels(heights, pixels, order=3)
  return gaussian_filter(land, 0.5 * cell / (size[0] / pixels))


def flat_height(depth) -> float:
  """Where flat ground lies in the height image, from 0 to 1, which the material's `parallax_plane` is: the relief less its blur is 0 m there,
  and the band's low, in metres, is black and its high white, so that it is -low / (high - low): 0.714 for the band -5 2, 0.667 for -6 3
  and 0.727 for -8 3. The shader takes only white as the surface itself, and shifts the ground down from it."""
  low, high = depth
  return float(min(max(-low / (high - low), 0.0), 1.0))


def true_parallax(depth, texel: float) -> float:
  """The material's `parallax` at which the height's range, black to white, in metres, is as deep as the normal map's slopes
  show it: parallax shifts the texture by its square, in texels of the material, for the height's whole range."""
  low, high = depth
  return float(np.sqrt(max(high - low, 0.0) / texel))


def save_height(height, path: str, quality: int) -> None:
  """Writes the relief's height as a grayscale image, a PNG or, by any other extension, a JPEG, which the engine writes
  into a normal map's alpha as the material loads, where parallax reads it."""
  from PIL import Image
  image = Image.fromarray(np.round(np.clip(height, 0.0, 1.0) * 255).astype(np.uint8), "L")
  if path.lower().endswith(".png"):
    save_image(image, path, optimize=True)
  else:
    save_image(image, path, quality=quality, optimize=True)

EPILOG = ("The texture's first texel lies at the terrain's north-west corner, where the heightmap's first pixel "
          "lies. Stretch it over the terrain with `terrainfu brushes --texture-span`.")


def add_arguments(p):
  p.add_argument("--city", metavar="MASK",
                 help="a city's mask from `terrainfu map --city-mask` or `terrainfu xcf`, white inside it: its ground is paved, not fields")
  p.add_argument("--road-width", type=float, nargs="+", metavar="UNITS",
                 help="paint the roads this wide, as SIDE, or as SIDE MAIN, for the roads painted wider than --road-main-over: the "
                      "terrain map's red keeps the corridor that the woods, the houses and the vehicles keep off, and a road is "
                      "never painted wider than it is")
  p.add_argument("--road-main-over", type=float, default=ROAD_MAIN_OVER, metavar="UNITS",
                 help="a road whose branch is painted wider than this along most of it is a main road, as painted now; 0 for a map "
                      "whose roads are all drawn alike, which are all main roads (default %(default)g)")
  p.add_argument("--road-square", type=float, default=ROAD_SQUARE, metavar="UNITS",
                 help="a place that a disc this many times as wide as the map's roads mostly are fits in is a square or a roundabout, "
                      "and is painted as it is drawn (default %(default)g)")
  p.add_argument("--rails", metavar="FILE",
                 help="the railway: the corners of its `_rails.ent`, whose straights a train drives, or its mask over the --terrain map's "
                      "extent, white, `<map>-rails.png`; a single line of rails is painted about its lines, ballast and sleepers, under the roads "
                      "that cross it")
  p.add_argument("--main-roads", metavar="TERRAIN",
                 help="the --terrain map without the roads that are side roads whatever their width, which `terrainfu xcf` writes "
                      "as <map>-houses.png without the aerodromes' roads: what --terrain has and it has not is side roads")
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
  p.add_argument("--survey", metavar="IMAGE",
                 help="the london preset's classes of the survey: its main roads, railways and open greens")
  p.add_argument("--quay", metavar="PNG",
                 help="a quay's mask, as `terrainfu xcf` writes NAME-quay.png: painted as a street is where it is three quarters opaque or more, and as trodden cinders from a quarter")
  p.add_argument("--houses", metavar="LIST",
                 help="the london preset's list of terraces, as londonfu writes it, whose yards and pavements it paints")
  p.add_argument("--map", help="the generated .map, whose buildings the preset paints yards, gardens and paddocks about")
  p.add_argument("--buildings", help="the buildings' manifest, buildings.json, which --map needs")
  p.add_argument("--keep-off", nargs="+", default=[], metavar="ENT",
                 help="scenario files whose airfields and guns no shell hole or paddock is painted on")
  p.add_argument("--front", metavar="MASK",
                 help="a grayscale mask over the same extent, as `terrainfu front` draws: where it is white, paint no man's "
                      "land, cratered and trench-cut, in place of the fields, fading out where it does")
  p.add_argument("--fields-size", type=float, nargs=2, metavar=("X", "Y"),
                 help="cut the fields as a terrain of this size would, wrapped over this one: a map's ring, painted over a larger world, "
                      "then has the map's own fields at its edge, which line up across it (default: the terrain's own size)")
  p.add_argument("--front-coarse", action="store_true",
                 help="paint the front for texels too wide to hold a trench: its earth and the craters that they hold, no trenches or wire, "
                      "as a ring's ground at 8 units a texel (the full painter makes a raster of the world at 4 units a cell)")
  p.add_argument("--edge-soften", type=float, default=0.0,
                 help="soften the ground near its edge, over --edge-ease units: this share, from 0 to 1, of the way to the softness of the "
                      "texels of the ring's ground, which are --edge-ring-size units over --edge-ring-pixels (default 0: not at all)")
  p.add_argument("--edge-ring-size", type=float, default=64000.0, help="the ring's extent (default 64000)")
  p.add_argument("--edge-ring-pixels", type=int, default=8192, help="the ring's ground's width in texels (default 8192)")
  p.add_argument("--edge-ease", type=float, default=350.0, help="the distance from the map's edge over which the ground's edge is "
                 "softened, or the map's colours carried over the ring (default 350)")
  p.add_argument("--edge-map", metavar="JPEG",
                 help="the ground of the map in the middle of this one, as `terrainfu ground` painted it of the same season, over --fields-size: "
                      "this ground, a ring's, takes the colours of the map's parcels that cross the map's edge, over --edge-ease units "
                      "(see `terrainfu ring`)")
  p.add_argument("--treeline", metavar="PNG",
                 help="a map's belt of trees, `terrainfu treeline`'s mask: the forest floor is painted under it, as under the terrain map's woods")
  p.add_argument("--treeline-margin", type=float, default=800.0,
                 help="the units that the mask reaches beyond the map's edge, the map's extent being --fields-size if it has one (default 800)")
  p.add_argument("--quality", type=int, default=90, help="the JPEG's quality (default 90)")
  p.add_argument("--normalmap", metavar="JPEG", help="also write the mega-map's normal map")
  p.add_argument("--specularmap", metavar="JPEG", help="also write the mega-map's specular map")
  p.add_argument("--bridges", metavar="JSON",
                 help="the map's bridges, as `terrainfu bridges` writes them: where a deck stands 25 units or more over the ground, no road is painted beneath it")
  p.add_argument("--detail-image", metavar="PNG",
                 help="also write the detail map the engine's detail stage reads (see `detailmap`): one for all the seasons, beside the ground's pictures")
  p.add_argument("--borders-dat", metavar="FILE",
                 help="also write the parcels' borders that carry a hedge or a wall (see `borders`), the models' lines, from the painter's own hedges")
  p.add_argument("--detail-pixels", type=int, metavar="N", default=0,
                 help="the detail map's size in pixels, or 0 for the ground's, at most 4096")
  p.add_argument("--height-image", metavar="IMAGE",
                 help="also write the relief's height, a grayscale image that the engine writes into the normal map's "
                      "alpha, where parallax reads it: name it for the ground's diffusemap, as `ground_height.jpg` for "
                      "every season, or `ground-winter_height.jpg` for one's own. The woods' canopy is left out of it")
  p.add_argument("--height-detail", type=float, default=60.0, metavar="METRES",
                 help="the height is the relief less its blur of this many metres, sigma (default 60): the broad swells "
                      "would slide the ground against what stands on it, and parallax is for the trenches and craters")
  p.add_argument("--height-range", type=float, nargs=2, default=(-5.0, 2.0), metavar=("LOW", "HIGH"),
                 help="the metres, of the relief that is left, that are black and white (default -5 2), the rest clipped: "
                      "the shader shifts the texture down from white, so most of the range is below the ground's median")
  p.add_argument("--height-quality", type=int, default=95, help="the height image's JPEG quality (default 95)")
  p.add_argument("--earth", type=float, nargs=2, metavar=("DARK", "SAT"),
                 help="deepen the earth, whatever is redder than green, which is the straw, the stubble, the ploughland, the mud and "
                      "the chalk spoil, and not the greens, the roads, the rails or the water: its lightness to the power DARK (1.25 "
                      "darkens a little, 1.5 much) and its saturation SAT times as much (1.25, 1.45); under snow, as little as the "
                      "snow is thick. A preset's \"earth\" says the same (default: none)")
  p.add_argument("--front-earth", type=float, nargs=2, metavar=("DARK", "SAT"),
                 help="as --earth, for no man's land alone: its earth, mud, spoil and craters take this pair in place of --earth's, by "
                      "how much of the ground there is shelled, with a soft step at its edge. A preset's \"front_earth\" says the same")
  p.add_argument("--front-relief", type=float, default=1.0, metavar="GAIN",
                 help="paint the front's craters and trenches this many times as steep in the normal map, and no deeper in the height: "
                      "a low --roughness takes their depth away, and GAIN of the old roughness over the new gives it back (default 1)")
  p.add_argument("--roughness", type=float, default=1.0, metavar="R",
                 help="the `roughness` of the ground's material, which multiplies the normal map's slopes as it is drawn "
                      "(default 1): the woods' canopy and the fields' rows are painted R times shallower, to show as their own relief")
  p.add_argument("--cell", type=float, default=128.0,
                 help="the terrain's cell, as `terrainfu brushes`'s, whose relief its faces show, and the normal map does "
                      "not (default 128)")


def save(rgb, path: str, quality: int):
  from PIL import Image
  save_image(Image.fromarray(np.round(np.clip(rgb, 0.0, 1.0) * 255).astype(np.uint8), "RGB"), path, quality=quality, optimize=True)


def run(args) -> int:
  # the detail map and the borders' lines are made from the plan that `terrainfu tiles` draws; this painter has no use for them and would leave the old ones standing
  for flag, value in (("--detail-image", getattr(args, "detail_image", None)), ("--borders-dat", getattr(args, "borders_dat", None))):
    if value:
      raise SystemExit(f"terrainfu ground: {flag} is written by `terrainfu tiles` alone (acemap's step `grounds`), and not by this painter: paint the grounds with that")
  return _run(args)


class Inputs:
  """What `ground` is painted from, as a command's arguments name it: the heightmap, the terrain map and the rest."""

  def arguments(self, preset: dict, seed: int, **more):
    """The arguments of `ground` for a preset."""
    return dict(heights=self.heights, terrain=self.terrain, size=self.size, z_range=self.z_range, pixels=self.pixels, preset=preset, seed=seed,
                front=self.front, city=self.city, garden_city=self.garden_city, snowline=self.snowline, buildings=self.built, boxes=self.boxes,
                survey=self.survey, houses=self.houses, cinders=self.cinders, roughness=self.roughness, road_widths=self.road_widths, rails=self.rails,
                coarse_front=self.coarse_front, fields_size=self.fields_size, measures=self.measures, **more)


def load_inputs(args) -> Inputs:
  """Reads what `ground` is painted from, as `terrainfu ground`'s arguments name it. Raises `GroundError` for what is wrong with them."""
  inp = Inputs()
  inp.measures = {}  # what the tiles' pieces measure of the whole picture, once: see `country._global`
  inp.size, inp.z_range, inp.pixels = args.size, args.z_range, args.pixels
  # float32 holds an 8 or 16 bit image to a part in 10 million, and halves the memory of the moat's world-sized maps
  inp.heights = load_gray(args.heightmap, GroundError).astype(np.float32)
  inp.terrain = load_rgb(args.terrain, GroundError, dtype=np.float32) if args.terrain else None
  if inp.terrain is not None and getattr(args, "treeline", None):
    from .treeline import load, resample
    map_size = args.fields_size[0] if getattr(args, "fields_size", None) else args.size[0]
    belt = resample(load(args.treeline), map_size + 2.0 * args.treeline_margin, args.size[0], inp.terrain.shape[0])
    inp.terrain[..., 1] = np.maximum(inp.terrain[..., 1], belt)
  inp.cinders = None
  if getattr(args, "quay", None):
    quay = load_gray(args.quay, GroundError).astype(np.float32)
    if inp.terrain is not None:  # the quay is a street's ground, in the same cobbles
      if quay.shape != inp.terrain.shape[:2]:
        raise GroundError(f"{args.quay} is {quay.shape[1]} x {quay.shape[0]} pixels, and the terrain map {inp.terrain.shape[1]} x {inp.terrain.shape[0]}")
      inp.terrain[..., 0] = np.maximum(inp.terrain[..., 0], np.where(quay >= 0.75, 1.0, 0.0).astype(np.float32))
    inp.cinders = ((quay >= 0.25) & (quay < 0.75)).astype(np.float32)
    if inp.terrain is not None:  # no wood grows on a quay or in a dock's yard
      inp.terrain[..., 1] = np.where(quay >= 0.25, 0.0, inp.terrain[..., 1])
  if inp.terrain is not None and getattr(args, "bridges", None):
    # no road lies on the ground under a viaduct, which the deck carries: not painted, nor in the detail map
    from .bridges import BridgeError, read as read_bridges, viaduct_mask
    n = inp.terrain.shape[0]
    z = args.z_range[0] + (args.z_range[1] - args.z_range[0]) * at_texels(inp.heights, n)
    try:
      inp.terrain[viaduct_mask(read_bridges(args.bridges), z, args.size[0]), 0] = 0.0
    except BridgeError as e:
      raise GroundError(str(e)) from e
  if getattr(args, "road_width", None) and inp.terrain is None:
    raise GroundError("--road-width narrows the roads of the --terrain map")
  inp.road_widths, _ = from_arguments(args, inp.terrain, GroundError)
  inp.rails = None
  if getattr(args, "rails", None):
    from .rails import Rails, read as read_rails
    inp.rails = Rails(read_rails(args.rails, args.size[0], GroundError), args.size[0], args.pixels)
  inp.front = load_gray(args.front, GroundError).astype(np.float32) if args.front else None
  inp.city = load_gray(args.city, GroundError).astype(np.float32) if getattr(args, "city", None) else None
  gardens_ = getattr(args, "gardens", None)
  inp.garden_city = inp.city if gardens_ is True else load_gray(gardens_, GroundError) if gardens_ else None
  inp.built = None
  if getattr(args, "map", None):
    if not args.buildings:
      raise GroundError("--map needs --buildings, the manifest that gives the buildings' footprints")
    from .chart import read_buildings
    inp.built = read_buildings(args.map, args.buildings)
  inp.survey = None
  if getattr(args, "survey", None):
    inp.survey = np.asarray(open_image(args.survey, GroundError, "survey"))
  inp.snowline = getattr(args, "snowline", None)
  inp.boxes = keep_off(getattr(args, "keep_off", []))
  inp.houses = getattr(args, "houses", None)
  inp.roughness = args.roughness
  inp.coarse_front = getattr(args, "front_coarse", False)
  inp.fields_size = tuple(args.fields_size) if getattr(args, "fields_size", None) else None
  return inp


def _run(args) -> int:
  preset = season_preset(PRESETS[args.preset], args.season)
  if getattr(args, "fields_size", None):
    preset = ring_preset(preset, args.season)
  if getattr(args, "earth", None):
    preset = {**preset, "earth": tuple(args.earth)}
  if getattr(args, "front_earth", None):
    preset = {**preset, "front_earth": tuple(args.front_earth)}
  seed = preset["seed"] if args.seed is None else args.seed
  try:
    if args.pixels < 16:
      raise GroundError("the texture needs at least 16 pixels across")
    if args.cell <= 0:
      raise GroundError("the cell must be larger than 0")
    if not args.height_range[0] < args.height_range[1]:
      raise GroundError("the height's range must be two heights in metres, the low below the high")
    if args.height_detail <= 0:
      raise GroundError("the height's detail must be larger than 0 metres")
    if args.roughness <= 0:
      raise GroundError("the material's roughness must be larger than 0")
    if args.front_relief <= 0:
      raise GroundError("--front-relief must be larger than 0")
    if args.size[0] != args.size[1] or args.size[0] <= 0:
      raise GroundError("the terrain's extent must be square: woods, villages and fields are sized from its x")
    inp = load_inputs(args)
    heights, terrain = inp.heights, inp.terrain
    rgb, crops, masks = ground(**inp.arguments(preset, seed))
    if getattr(args, "edge_soften", 0.0) > 0:
      from .ringedge import soften_at_edge
      rgb = soften_at_edge(rgb, args.size[0], args.edge_ring_size, args.edge_ring_pixels, args.edge_ease, args.edge_soften)
    if getattr(args, "edge_map", None):
      if not getattr(args, "fields_size", None):
        raise GroundError("--edge-map needs --fields-size, the map's extent")
      from .ringedge import carry_onto_ring, steepness
      from .par import gaussian_filter
      steep = steepness(heights, args.z_range, args.size[0], rgb.shape[0])
      water = None
      if terrain is not None:
        from PIL import Image as PilImage
        rivers = np.ascontiguousarray(terrain[..., 2])
        if rivers.shape[0] != rgb.shape[0]:
          rivers = np.asarray(PilImage.fromarray(rivers, "F").resize((rgb.shape[0], rgb.shape[0]), PilImage.BILINEAR))
        water = gaussian_filter(smoothstep(0.25, 0.75, rivers), 1.5)
      rgb = carry_onto_ring(rgb, args.size[0], args.edge_map, args.fields_size[0], args.edge_ease, keep=water, steep=steep)
    save(rgb, args.output, args.quality)
    del rgb
    if args.normalmap or args.specularmap or args.height_image:
      # the normal map, the specular map and the height are the texture's size, as the engine loads them
      normal, specular, height, depth = relief(heights, crops, masks, args.size, args.z_range, args.cell, args.pixels,
                                               preset, seed, args.height_detail, tuple(args.height_range), args.roughness,
                                               args.front_relief)
      if args.normalmap:
        save(normal, args.normalmap, args.quality)
      if args.specularmap:
        save(reflectance(specular), args.specularmap, args.quality)
      del normal, specular
      if args.height_image:
        save_height(height, args.height_image, args.height_quality)
        texel = args.size[0] / args.pixels
        print(f"terrainfu ground: the height is the relief less its {args.height_detail:g} m blur, from {depth[0]:+g} m "
              f"(black, {100 * float((height <= 0).mean()):.1f}% of it) to {depth[1]:+g} m (white, "
              f"{100 * float((height >= 1).mean()):.1f}%): `parallax {true_parallax(depth, texel):.2f}` shifts the ground "
              f"as deep, at {texel:.2f} m a texel; flat ground lies at {flat_height(depth):.3f} of it, `parallax_plane {flat_height(depth):.3f}`",
              file=sys.stderr)
  except (GroundError, OSError) as e:
    print(f"terrainfu ground: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu ground: wrote {args.output}, {args.pixels} x {args.pixels}, {args.preset}, {args.season}, seed {seed}",
        file=sys.stderr)
  return 0

