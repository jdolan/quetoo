# Quetoo Python tools

This directory contains developer-oriented Python tools for content workflows.

## Setup

Setup the Python virtual environment and install dependencies:

```sh
make install-tools
```

Activate the virtual environment in your shell:
```sh
source .venv/bin/activate
```

Run any of the installed commands:

- `ai-profile`
- `brushfu`
- `terrainfu`
- `sceneryfu`
- `standinfu`
- `grassfu`
- `matfu`
- `unpak`
- `mdl2obj`
- `md22obj`
- `md32obj`
- `md3fu`
- `tintfu`
- `objfu`
- `aofu`
- `jxlfu`
- `check-manifests`
- `skyfu`
- `symbolicate-dmp`
- `verify-projects`

## Tests

Each tool with logic has a `test_*.py` of `unittest` tests. `make check` runs them all, with the Python in
`src/tools/.venv` or else `python3`, if it can import the tools' dependencies, and otherwise prints that it
skipped them. CI's Linux job installs `requirements.txt` into that virtual environment first. To run them by
hand:

```sh
cd src/tools
.venv/bin/python3 -m unittest discover -p 'test_*.py'
```

The tests of the aces aircraft read aces-data's `target/aces` where it lies beside this repository, and skip
what they cannot find there.

## Tool scripts

- `ai_profile.py`: run headless bot matches and read the game's bot profiler (`g_aiProfile`)
- `brushfu.py`: generate curved and straight arched-hallway brushwork as integer-exact Valve 220 `.map` entities
- `terrainfu/`: make a map's terrain, one subcommand a step: `xcf`, `pack`, `detail`, `heights`, `dem`, `map`,
  `roads`, `streets`, `grade`, `brushes`, `ground`, `front`, `mask`, `teams`, `roadnet`, `bridges`, `railnet`, `aerodromes` and `chart`
- `sceneryfu.py`: stand a map's buildings along its roads, each in a hull of clip
- `standinfu.py`: stand each of a map's buildings in a brush of its own shape, which the BSP draws at any distance
- `terracefu.py`: build a painted city up in terraces, houses joined wall to wall down both sides of its streets
- `blockfu.py`: stand a town's street blocks as solid blocks, one brush each, for a town too large to build house by house
- `bridgefu.py`: stand the decks that carry a map's roads over its rivers, from its bridges file
- `buildingfu.py`: draw the warehouses, works and public buildings of a city, and the sheet of walls and roofs they wear
- `docksfu.py`: say where a city's docks are, and stand warehouses and works along their water; londonfu's `--docks` uses it
- `quayfu.py`: add the dock layers to a map's XCF: straight basins, their quays and the roads cleared for them
- `londonfu.py`: build London house by house, as a list of terraces that the aces client game draws
- `grassfu.py`: make misc_grass's models from a pack of grass cards, and its mask of the fields from a terrain map
- `mapfile.py`: `.map` reading and writing, Valve 220 faces and image sampling, shared by the map tools, and the `-i` and `-o` of
  those that pipe a map
- `toolcommon.py`: what the map tools also share: reading an image, as a grayscale or RGB array, the city tools' `--terrain` and
  `--city`, writing a painted texture with its normal map and winter's, `smoothstep`, and the engine's `MAX_QPATH` and
  `UNITS_PER_METRE`
- `matfu.py`: Quetoo material authoring GUI
- `unpak.py`: Quake PAK extraction
- `check_tools.sh`: what `make check` runs, to run the tests below
- `mdl2obj.py`: Quake MDL v6 to OBJ
- `md22obj.py`: Quake II MD2 to OBJ
- `md32obj.py`: Quake III MD3 to OBJ
- `md3.py`: MD3 reader shared by the player model tools
- `md3fu.py`: MD3 player model animation viewer
- `tintfu.py`: build player skin tintmaps from mesh coverage and a region recipe
- `normalize_player_scale.py`: measure a player model and write the scale and translation that fit it to
  Quetoo's reference player in its `model.cfg`
- `playerfu.py`: normalize a third-party Quake III player model into Quetoo's
  `players/<name>/` layout
- `objfu.py`: OBJ viewer, muzzle helper and world/link/view configuration editor
- `aofu.py`: Bake a model's ambient occlusion into its vertices
- `jxlfu.py`: Convert a directory of textures to JPEG-XL
- `check_manifests.py`: Check that each map's manifest names only files that are there
- `skyfu.py`: Skybox cubemap packer
- `symbolicate_dmp.py`: Symbolicate a Windows crash dump
- `verify_projects.py`: Check that the three build systems agree
- `check_published_maps.py`: Check that the engine loads the maps that players download, before a release
- `check_roads.py`: Check a map's `_roads.ent`, from `terrainfu roadnet`, against its painted roads

## brushfu

Generates an arched hallway as Valve 220 brushwork, centered on the origin, and
writes a complete `.map` (a `worldspawn` and a single `func_group` holding every brush) to `-o`
or standard output. Paste it into a level, or move and rotate it in TrenchBroom.
The hallway is a rectangular cross section with an elliptical arch on top and,
optionally, another below, and the two may differ. Exactly one shape is
required:

- `--curve [DEGREES]` (default 90, at most 180) sweeps it around a vertical pivot
  at the origin in `--segments` slices. It enters
  across the plane `y = 0` heading `+Y`, with the inside of the bend toward `-X`,
  and turns toward `-X`.
- `--straight LENGTH` extrudes it along `X` from `-LENGTH / 2` to `LENGTH / 2`,
  centered on `Y`. The length and `--width` must be even.

`--width` and `--height` are the finished group's outside dimensions, so its
bounding box is `--width` by `--height` (a curve's is that much wider around its
pivot). The interior is `--width` minus two walls wide, and `--arch-top` and
`--arch-bottom` are the rises of the interior arches from their spring lines.

| Option | Default | Used by | Meaning |
|---|---|---|---|
| `--width` | 320 | both | overall width, outside to outside |
| `--wall` | 32 | both | wall thickness, including over and under the arches |
| `--height` | 240 | both | overall height, bottom of the outside to the top of the top arch's outside |
| `--arch-top` | 96 | both | interior rise of the top arch above its spring line, `height - arch-top - wall` |
| `--arch-bottom` | 0 | both | interior fall of the bottom arch below its spring line, `wall + arch-bottom`; 0 leaves the floor open |
| `--facets-top` | 16 | both | top arch brushes per slice, even |
| `--facets-bottom` | `--facets-top` | both | bottom arch brushes per slice, even |
| `--segments` | 8 | curve | slices in the curve |
| `--radius` | 0 | curve | pivot to the back of the inner wall |
| `--texture`, `--texture-scale` | caulk, 0.25 | both | texture the interior surface |
| `-o` | stdout | both | output file |

The hallway spans `z = 0` to `--height`. Side walls stand between the spring
lines. With no bottom arch the walls start at `z = 0` and there is no floor of
its own, so sit it on a floor or extend the floor beneath the walls. With a
bottom arch the interior is a closed ring, and the arches may even meet with no
wall between them (an ellipse) when `--height` is exactly `arch-top +
arch-bottom + 2 * wall`.
Every face is `common/caulk` at 0.25 scale with neutral alignment,
except the interior surface when `--texture` is given.

```sh
brushfu --curve --segments 16 --texture quake/city2_6 -o bend.map
brushfu --straight 256 --texture quake/city2_6 -o hallway.map
brushfu --straight 256 --arch-top 128 --arch-bottom 32 -o asymmetric.map
```

Every vertex is an integer, so neither vertex snapping nor face splitting is
needed, and adjacent cells share their corners exactly. Every corner of a curve
is its ideal circle point rounded to the grid, so the slices are uniform at any
segment count. Each cell, one piece of the cross section in one slice, is one
brush: the convex hull of its corners (18 brushes per slice for the default
hallway; 6 segments make 108). Where the rounded corners warp a cell's quad, the
hull folds it along a diagonal, so a hull can grow a sliver into its neighbours
and never leaves a gap between them. `--no-merge` cuts every cell into
tetrahedra instead, which tile exactly and mostly serve as caulk plugs. The
report on standard error gives the worst radial error in units. A straight
hallway needs no cutting and is one prism per wall and arch facet.

A curve and a straight hallway built with the same width, wall, height, arches and
facets share their cross section vertex for vertex, so they abut with no
gaps or overhangs once one is rotated a quarter turn and moved. Compile the
result with `quemap` and check for leaks. Adjacent cell hulls overlap in thin
slivers and have nearly coplanar fold planes. `quemap` keeps every such fragment
(`SplitBrush` leaves a brush whole only when it protrudes by a thousandth of a unit)
and welds near-coincident vertexes before it fixes T-junctions, so rings of 6, 8
and 16 segment curves compile with no warnings, no leaks and no cracks.

`--texture NAME [--texture-scale 0.25]` textures the interior surface. Each
interior vertex gets a texture coordinate, and each face's axes are solved to
interpolate its corners, so the texture is continuous across every shared edge.
`v` runs up from the floor (from the bottom crown of a closed ring) along the nearest wall, so both walls and both halves of the arches stand
upright and meet at the top crown mirrored, identically in a curve and a straight
hallway. `u` runs along the hallway: in a curve it is the fraction of the way along the
vertex's own ring, times the length of the middle ring, and zero in the middle of the bend. It is
the same on every ring at a joint, so the texture runs straight across either end and meets a straight hallway
cleanly; the cost is that it stretches across the width of the bend, and texels
are square only along the middle ring. In a straight hallway it is the distance
along `X`.

## terrainfu

Makes a map's terrain, one subcommand a step. Each reads what the one before made; `terrainfu SUBCOMMAND --help`
lists a subcommand's options.

| Subcommand | Makes | From |
|---|---|---|
| `terrainfu xcf` | the heightmap, terrain map, city mask and front's mask, from one file | a layered GIMP `.xcf`, and GIMP 3 |
| `terrainfu pack` | a layered GIMP `.xcf`, as `terrainfu xcf` reads one | the heightmap, terrain map, city mask and front's mask, and GIMP 3 |
| `terrainfu detail` | the `.xcf` again, with layers of hedgerows, trees along the roads and rivers, copses and orchards | the `.xcf`, and GIMP 3 |
| `terrainfu heights` | the heightmap, a 16 bit grayscale PNG | fractal noise |
| `terrainfu dem` | the heightmap, cut from a survey's elevation model | a GeoTIFF or ASCII grid of metres |
| `terrainfu map` | the terrain map, of roads (R), woods (G) and rivers (B) | the heightmap |
| `terrainfu roads` | the terrain map again, with more villages and roads | the heightmap and terrain map |
| `terrainfu streets` | the terrain map again, its roads at one width and its city's blocks cut by lanes | the terrain map and city mask |
| `terrainfu grade` | the heightmap again, graded along its rivers so that their water lies just below their banks | the heightmap and terrain map |
| `terrainfu brushes` | the terrain's brushes, worldspawn and sky box, as a `.map` | the heightmap |
| `terrainfu ring-heights` | the heights of the land past a map's edge, a 16 bit grayscale PNG of the whole world square | the heightmap, and a survey's elevation model of the world square |
| `terrainfu landcover` | the share of a land cover class (tree cover) over the world square, an 8 bit grayscale PNG | a land cover model's GeoTIFF tiles, as ESA WorldCover's |
| `terrainfu ring-world` | the world's heightmap and terrain map, for `terrainfu ground` to paint the ring's ground from | the map's, and the ring's heights |
| `terrainfu ring` | the land past the map's edge as brushes of its own, and a sky box about the world, a stage of the map's pipe | the map, its heightmap and the ring's heights |
| `terrainfu ground` | the ground's texture, and its normal and specular maps | the heightmap and terrain map |
| `terrainfu mask` | the density mask of the fields, which `misc_grass` grows grass by | the terrain map |
| `terrainfu teams` | the grid of which team holds the ground at each place | the front's mask, a scenario |
| `terrainfu aerodromes` | a road from each aerodrome's hangars to the nearest road, as a layer of the map's `.xcf` | a layered `.xcf`, the aerodromes' scenario part and, to keep off its buildings, the generated `.map` |
| `terrainfu roadnet` | a map's roads between its hubs, as one chain of `path_corner` a road, which vehicles drive both ways | the terrain map, and the heightmap and a hubs file |
| `terrainfu railnet` | a railway for each team, the flattest way between points chosen by hand, as one chain of `path_corner` a line, which trains run both ways | the heightmap, terrain map and front's mask, and a points file |
| `terrainfu raillayer` | a map's first railway, drawn once as the layer `rails` of its `.xcf`, which the painter owns from then on | a layered `.xcf` and `_rails.ent` |
| `terrainfu railgrade` | the earth a railway moves: the heightmap cut and banked so that its rails keep the rule, its bed level and its slopes at 1 in 1.5 | the heightmap and `_rails.ent`, and the terrain map for the roads that cross |
| `terrainfu railshift` | a railway's lines moved sideways, a few tens of units, to where the earthworks that grade them are least | the heightmap made without grading, terrain map and front's mask, and the lines |
| `terrainfu chart` | the in-game map's chart, a hand-drawn trench map of the terrain | the heightmap, terrain map, generated map and buildings manifest, and the front's mask |

It is a package, `terrainfu/`, of one module for each subcommand, imported when it runs. Without the
installed script, run it as `PYTHONPATH=src/tools python3 -m terrainfu SUBCOMMAND`.

### terrainfu xcf

Makes a map's source images from its layered GIMP file, so that the `.xcf` is the one place a map is painted: its
heightmap, its terrain map of roads (R), woods (G) and rivers (B), its city mask and the mask of its front. It writes
`NAME-heightmap.png`, `NAME-terrain.png`, `NAME-city.png` and `NAME-front.png`.

```bash
terrainfu xcf verdun.xcf . --size 12000
terrainfu xcf cappy.xcf . --size 16224 --heightmap-pixels 1024
```

- **GIMP 3 must be installed.** A layer's live filters, such as a blur or noise added to it as a filter, are stored
  in the file beside its pixels, and only GIMP renders them: a reader of the `.xcf` alone sees the layer without
  them. `terrainfu xcf` runs GIMP's `gimp-console-3.*`, found on the PATH, in `/Applications/GIMP.app`, or named
  by the `GIMP` environment variable, and has it stack each group of layers. It takes a minute or two.
- A layer is in the group that its name starts with: `forest*` the woods, `roads*`, `water*` the rivers and lakes,
  `city*` the city, `front*` the front, `heightmap*` the ground's height, white the highest, and `rails*`, which a map
  may lack (see below). Several layers
  of a group are stacked as GIMP stacks them, with their blend modes, opacity and filters, so `heightmap` the noise
  and `heightmap2` the blurred rivers cut into it are one heightmap. Every group must have a layer; a layer that is
  in none is named and not used. A hidden layer is not used.
- Each is painted over transparency, and the colour it is painted in is no matter. A road, wood or river is as
  opaque as it is painted. `misc_vegetation` plants trees where the terrain map's green is a half or more, at one
  density, and none where it is less, so a wood painted faintly has no trees at all: paint a wood as green as a wood.
- The city is wherever its layer is painted over half opaque, as `terrainfu ground --city` and sceneryfu's `--city`
  read its mask.
- A layer of `roads*` or `forest*` whose name ends in `-aerodromes` is the road that `terrainfu aerodromes` lays to each
  aerodrome, or the trees along it. It is a road, or woods, as any other of its group: red in the terrain map, or green,
  and the woods are cleared from the road and a texel beyond its edges. But it carries no houses: `NAME-houses.png` is the
  terrain map as it is without such layers, which is what sceneryfu reads, since it stands its farms along every road's
  edge at random, and one road more would move all of them, and so bake the whole map and its pk3 again. It is written only
  when the file has such a layer. A map that has them sets `<map>_AERODROMES` in aces-data's maps Makefile, which reads
  houses where the map's buildings are stood. The end of the name is the one exception to a layer belonging to a group by
  its start, and `APART` in `xcf.py` is the one place it is kept.
- A layer `rails*` is the map's railway: each line of rails' middle drawn as a line two pixels wide or so, wherever it is painted over half
  opaque. It is written as `NAME-rails.png`, a mask over the terrain's extent, only when something is painted there; the woods of
  the terrain map are cleared from under what is drawn, as from a road (and `--rails` is not read then: the drawing is the railway,
  and not the last rails laid), and `terrainfu railnet --drawn` lays the trains' rails along it. Paint a railway there, and it is a
  railway: a line drawn that the map's rails file does not name stops `make rails-<map>` with an error.
- `--grade-rails`, with `--rails FILE` a `.ent` and `--z-range LOW HIGH` the heights of the heightmap's black and white, lays the railway's
  earthworks (`terrainfu railgrade`) into the heightmap, after it is blurred and before the terrain map is cut: the cuttings, banks and road ramps,
  and the woods are cleared from the slopes as well as from the bed. The pixels that it does not move are the painter's, as painted. It also writes
  `NAME-grade.png`, the mask of what the grading moved and the ring about it, for `terrainfu brushes --rail-footprint`. A map that does not say
  `--grade-rails` is made as it was, bit for bit.
- `--rails FILE`, a railway's corners (`scenarios/<map>/_rails.ent`) or its mask, cuts the woods of the terrain map through under its
  lines, as wide as a road is painted and a texel to each side, so that no tree stands on rails. It is never written in red, which is
  the roads', and `NAME-houses.png` has no cutting.
- The front is wherever its layer is painted over half opaque: the shelled ground as it shows from the air. Its mask
  is 1 inside the band, a half at its edges, and fades to nothing `--fade` / 2 (225 units) beyond them, as a front that
  `terrainfu front` draws from points fades, so the front-line trenches, where the mask is 0.8, lie about a fifth of
  `--fade` inside its edges, with the support and communication trenches behind them in the fade. `--size`, the
  terrain's extent in units, sets the fade's pixels.
- The heightmap is the mean of blocks of the painted pixels, `--heightmap-pixels` across (2048 by default). An `.xcf`
  of 8 bits is blurred by `--smooth` of its pixels (1 by default), whose steps of a metre or two where the ground is
  steep the ground's normal map would show as terraces; one of 16 bits is not.
- The images are committed beside the `.xcf`, so a map builds without GIMP. Make them again, and commit them, when
  the `.xcf` changes: the timestamps of a checkout say nothing of that, so no rule of a Makefile does it itself.

### terrainfu pack

Packs a map's source images into one layered GIMP file, as `terrainfu xcf` reads one, so that a map made from images
is painted in GIMP from then on. It is how `cappy.xcf` was made.

```bash
terrainfu pack cappy.xcf --heightmap cappy-heightmap.png --terrain cappy-terrain.png --front cappy-front.png
```

- The layers are laid out as Verdun's, each over transparency, top to bottom: `forest` in green, `roads` in red,
  `city` in yellow, `water` in blue, `front` in brown, and the opaque gray `heightmap`. The terrain map's channels
  are the layers' opacity, the city where its mask is, and the front where its mask is a half or more.
- The file is the terrain map's size, and of 16 bits a channel when the heightmap is (`--bits`). A smaller heightmap
  is repeated, each pixel a block, when it divides the size, so that `terrainfu xcf --heightmap-pixels` of its size
  gives it back to its last bit.
- `terrainfu xcf` gives back the terrain map, city mask and heightmap exactly, and the front's mask to within a few
  levels of 255 where its edges curve.
- `--city` and `--front` are optional: without one, its layer is there, and empty.

### terrainfu detail

Paints a map's finer detail into its `.xcf`, once, as layers of the woods of their own: trees in a share of the
hedgerows between its fields, lining stretches of its roads and its rivers' banks, copses in its fields, and orchards
behind its villages' houses. A map painted by hand has its woods and nothing between them; `misc_vegetation` plants
trees wherever the terrain map's green is a half or more, so these are trees where country has them, each painted as
green as the woods, and a row of trees at least a texel and a half across, so that its middle is over a half.

```bash
terrainfu detail cappy.xcf cappy.xcf --size 16224 --village-spur 300 --clear-below 8
terrainfu detail verdun.xcf verdun.xcf --size 12000
```

- The layers are `forest-orchards`, `forest-copses`, `forest-riverside`, `forest-roadside` and `forest-hedges`, above
  the woods, each in a colour of its own. They are the painter's from then on, to change or delete as any layer is, and
  `terrainfu xcf` makes the terrain map from them with the woods. Run again, the pass replaces them.
- The hedges follow the edges of the parcels that `terrainfu ground` cuts its fields from, with the same `--size`,
  `--preset` and `--seed`, so that they stand on the hedges it paints. `--hedges` is the share of the edges hedged
  (0.3), more about the villages and less in open country.
- `--roadside` and `--riverside` are the shares of the roads and banks lined with trees (0.55 and 0.7), in long
  stretches; `--copses` the copses a square kilometre (0.25); and `--orchards` the share of the land behind the
  villages' houses that is orchard (0.55). The villages are sceneryfu's, with its `--village-spur` and `--village`.
- None is laid in the woods, the water, the city or the front, or on a road, nor trees by the roads in a village's
  streets, within sceneryfu's 220 units of its center. A row of trees by a road keeps sceneryfu's farms off it, which it
  stands nowhere the green is over a half. An orchard begins 50 units behind the road, past the houses, their yards and
  the barns across them, and is planted in rows 16 units apart, north and south or east and west, so that it is as
  sparse as an orchard is at the woods' one density.
- The woods are left as painted, but for a mask on their layers, which GIMP shows beside them: `--clear-below` clears
  paint fainter than its level of 255. Cappy's woods had a green of 3 over nine tenths of the map, which no eye sees,
  but which planted a third of its trees one by one across its fields.
- `--edge-cell` squares the woods' edges to plots of land that many units across, filling, in `forest-edges`, the
  plots the woods mostly fill, and clearing, by the mask, those they mostly leave; not in the city or the front.
- `misc_vegetation`'s `density` is the trees to the hectare of green, so the trees the pass adds are the green it adds,
  and the woods keep theirs. The pass says how much it adds.

### terrainfu heights

Generates a 16 bit grayscale heightmap from fractal noise, for `terrainfu brushes`. It writes the PNG with Pillow.

```sh
terrainfu heights --preset farmland --size 16224 --pixels 1024 cappy-heightmap.png
```

The land is fractal value noise, and a few valleys meander across it along the warped zero contours
of a broader noise. A preset holds the land's shape and its seed; `farmland`, the rolling country of
cappy, is the only one yet. Wavelengths are measured across `--size`, the terrain's extent, so a
larger image is the same land in finer detail. Black is the lowest ground and white the highest:
`terrainfu brushes --z-range` sets the heights they stand for.

`--flatten X Y W H` levels a field, `W` by `H` units and centred on `X` `Y` (the extent is centred on 0), to
its mean height, as an airfield is levelled; repeat it for each field. The land eases back to the field's
edge over `--falloff` units (default 150) outside it. `--seed` sets the random seed, which the preset
otherwise gives.

### terrainfu dem

Makes a heightmap from an elevation model, a survey's GeoTIFF or ESRI ASCII grid, cut to the map's square, for
`terrainfu brushes`. Real ground, unlike `terrainfu heights`'s, is fetched as tiles of a national survey's bare-earth
model, and mosaicked: fetch them at the resolution the map needs, since the inputs are read whole.

```sh
terrainfu dem ypres-heightmap.png tiles/tile-*.tif --size 16224 --pixels 2048 --centre 49509.443 173640.725 \
  --north 1.1015 --z-range 0 100
```

- `--centre X Y` is the map's centre, in the models' own coordinates, which must be metric; `--north DEG` is the
  bearing of true north from grid north, east of it, which the map's +Y takes, so that its compass is the real one.
  A survey's grid north is seldom true north, by a degree or more at the edges of a projection.
- Pixel (c, r) lies where `terrainfu heights` lays its own, the corners' centres on the square's corners and the top
  row to +Y. Each height is bilinear from the model, in metres, and a point the models do not cover or hold no
  height for is an error.
- `--z-range MIN MAX` is the metres that black and white stand for, as `terrainfu brushes` reads them; heights
  beyond it are clipped, and the count is reported.
- `--flatten X Y W H` levels a field as `terrainfu heights` does, for an aerodrome, and `--falloff` eases it back.

It needs numpy, scipy and Pillow.

### terrainfu map

Makes a heightmap's terrain map: an RGB overlay of roads (R), woods (G) and rivers (B), each a density
from 0 to 1, over the heightmap's extent. `terrainfu ground` colours the ground by it, and sceneryfu plants trees
by its green with `--mask IMAGE --channel G`.

```sh
terrainfu map heights.png terrain.png --size 16224 16224 --z-range 0 800 --wood 4079 61 400
```

- Rivers run where water gathers, and down every ravine. Every point drains to the edge, and out of a
  hollow along its floor and over its lowest lip, the path of least cost, so that a river keeps to the
  floor of a valley that rises and falls. A hollow more than 100 m below its lip would be a lake: the
  rivers that run into it end there. The cells that drain enough of the land are rivers, and so is a
  ravine's floor, 120 m or more below the ground within 600 m of it, once it drains a fifth of a square
  kilometre. Above that, toward the head, the river climbs on up the floor along its deepest ground, while
  the ravine stays 90 m deep and the floor rises no more steeply than 7°: it rises at the foot of the
  head, or, where the ravine's floor drains away both ways from a divide, 100 m or more from the river on
  the other side of it, since one body of water cannot fall both ways. Where rivers meet, the one with
  the longer course goes on, and a tributary under 1 km long, a gully down a valley's side, is left out.
  Rivers are found on the heightmap's own pixels, up to 1024 across, and drawn from 24 to 32 m wide,
  wider as they gather more.
- Roads join a few villages on gentle ground by the paths of least effort, which climb little, cross
  rivers rarely and skirt woods, and a few run on off the map.
- Woods are patches of ragged outline, a few hundred units across, kept off the roads and rivers;
  `--wood X Y R` places one, besides the random ones. Elsewhere green holds a low density, for trees
  standing alone in the fields.

`--pixels` (default 2048), `--seed` and `--preset` (`farmland`) shape it. It needs numpy, scipy and
scikit-image, as the other image tools do.

### terrainfu roads

Adds villages and roads to a terrain map where they are asked for, keeping its rivers, woods and roads, and
writes it again: a map that `terrainfu map` made and that has since been painted over, or whose rivers were drawn
again alone, can not be made anew without losing those, and its villages may fall more thickly on one side than
the other.

```sh
terrainfu roads cappy-heightmap.png cappy-terrain.png cappy-terrain.png --size 16224 16224 --z-range 0 800 \
  --road -4625 5576 -4400 3750 -4400 1350 --road -4400 1350 -6500 2550 -8200 2600 --village -4400 1350
```

- `--road X Y X Y ...` runs a road through the points in order, by the path of least effort between each and the
  next, as `terrainfu map` lays its own: it climbs little, crosses rivers rarely and skirts woods. An old road is a
  little easier going than level fields, so a new one meets it and runs on along it, and crosses a river by its
  bridge. Only what leaves the old roads is drawn, or the two would run side by side and meet and part, which
  sceneryfu would take for villages; so laying the same roads again on the map that has them adds little. A point
  beyond the map's edge takes the road off it. Each road's length is printed.
- `--village X Y` paints a square of road there, of the preset's `village_radius`, which sceneryfu stands its houses
  about, as `terrainfu map` paints its villages. sceneryfu also finds a village wherever two roads meet, so a road
  that joins another away from a village makes a hamlet there: start and end roads at villages to have none.
- The woods and the trees standing alone in the fields are cleared from under the new roads and villages.

It needs numpy, scipy, scikit-image and Pillow.

### terrainfu streets

Redraws a painted terrain map's roads at one width, and cuts lanes through its city's large blocks, and writes it
again. A road painted by hand is as wide as the brush that painted it, and Verdun's were 58 units, three times
cappy's; so the painter chooses where the roads run, and this how wide they are.

```sh
terrainfu streets verdun-terrain.png out/verdun-streets.png --size 12000 --city verdun-city.png
```

- Every road's middle is found, and the road drawn again about it, `--width` wide (12). A road painted twice as wide
  as the roads mostly are, a square or a roundabout, is kept as it was painted.
- With `--city`, the city's blocks, its ground that no road, water or wood takes, are cut by lanes `--lane-width` wide
  (6) until none is longer than `--block` (150). A block is cut across its longer side, square to the way its edges
  mostly face, a quarter turn alike, as streets meet square, through its middle give or take 15% and turned by up to
  3 degrees; then each part is cut again. A lane runs to the block's edges: to the streets, the water, the woods or
  the city's edge. `--seed` chooses the lanes.
- The woods (G) and water (B) are kept, and only the roads (R) change. sceneryfu stands its houses along the lanes as
  along any road.

On Verdun, the painted roads' 0.82 million pixels came to 0.31 million, 91,000 of them lanes, in 2.5 seconds. It
needs numpy, scipy, scikit-image and Pillow.

### terrainfu grade

Grades a heightmap along its terrain map's rivers, and writes it again, the same size, for every later step to read.
A river's water never rises downstream, so `terrainfu brushes` holds each reach below the lowest bank anywhere
upstream of it; a river painted across rolling land then sinks into a gorge. On Verdun, painted over noise, the
ground beside the rivers stood a median 64 units above their water. Grading cuts each river a valley through the
rises and fills the dips under it, as a river would have worn its land.

```sh
terrainfu grade verdun-heightmap.png out/verdun-streets.png out/verdun-heightmap.png --size 12000 12000 --z-range 0 400
```

- Each body of water is worked on a grid `--cell` across (12), ordered from its mouth, where it leaves the map at
  its lowest bank, or its lowest bank if it does not leave. Its bank is the land beside it, smoothed along its course
  over `--smoothing` (150).
- Its level never rises downstream. It lies between the lowest bank anywhere upstream, which only cuts the land, and
  the highest anywhere downstream, which only fills it, `--fill` of the way from the first to the second (0.5). Water
  three times wider than its river mostly is, is a lake, and flat.
- The water and the land within `--bank` of it (60) are at the level: farther than `brushes` takes the ground beside
  the water for its bank, 53 at its default `--finest` of 23, so that none of that lies lower and holds the water
  down. Beyond, the land's shape, without its detail finer than 30, stands between two cones from the bank: land
  above the one rising at `--slope` (20 degrees) is cut down to it, a valley's walls, and land below the one falling
  at `--fall` (35) is filled up to it, a causeway's sides. The rest is left as it was, and the detail is laid back
  over the graded land.

On Verdun, the ground 5 to 30 units beside the water stands a median 1.1 above it, the freeboard, where it stood
64 to 83 above; 13% of the land beyond the banks is graded, cut by up to 86 and filled by up to 63, in 45 seconds,
most of it the cones. `brushes` lays the water a little lower on a steep reach, toward the water just downstream:
on a river climbing eight in a hundred, up to 3.5 below the bank. It needs numpy, scipy, scikit-image and Pillow.

### terrainfu brushes

Builds terrain from a grayscale heightmap, 16 or 8 bit, as Valve 220 brushwork in worldspawn, and
writes the `.map` to `-o` or standard output. It reads the image with Pillow.

```sh
terrainfu brushes heights.png --size 16224 16224 --cell 184 --z-range 0 800 \
  --texture aces/aerial_grass_rock --texture-scale 0.0018310546875 \
  --sky-box 6000 --key message "Aces Box" --key sky miramar -o floor.map
```

| Option | Default | Meaning |
|---|---|---|
| `--size X Y` | required | the terrain's extent, even, centered on the origin |
| `--cell` | 128 | the grid's spacing, adjusted so that it divides `--size` evenly |
| `--z-range MIN MAX` | 0 128 | the z of the heightmap's black and white |
| `--base` | 64 below `MIN` | the z of every brush's flat bottom |
| `--texture`, `--texture-scale` | required, 0.25 | texture the top, projected straight down |
| `--texture-span WIDTH HEIGHT` | none | stretch one copy of the texture, of this size in pixels, over the whole terrain, instead of tiling it |
| `--sky-box CEILING` | none | enclose the terrain in sky, under a ceiling at this z, with an `info_null` in its air for quemap's flood (below) |
| `--water IMAGE` | none | carve rivers and ponds into the terrain where the image's blue channel exceeds `--water-threshold`, as a terrain map's does for rivers, and fill them with water |
| `--water-texture` | required with `--water` | the texture of every water face, a material whose `contents "water"` makes it water |
| `--water-texture-scale` | 1 / 39.37 | the water texture's scale, so that 256 pixels span 6.5 m in a world of metres, as they do in Quetoo |
| `--water-threshold` | 0.5 | the blue, from 0 to 1, above which there is water |
| `--water-river-depth` | 3 | how far a river's bed lies below its water where the blue is densest, away from its shores |
| `--water-pond-depth` | 10 | the same for a pond, a body of water not much longer than it is wide |
| `--water-freeboard` | 1 | how far the water lies below the lowest bank beside it |
| `--water-max-below` | 40 | how far a bed may lie under the lowest ground beside it before it is an error |
| `--water-refine` | 4 | how many finer cells across each cell that the water touches is split into |
| `--water-margin` | 1 | how many cells more, all round, are refined, or with `--tolerance` how many finest leaves |
| `--tolerance` | none | lay each cell as a quadtree whose leaves halve until the ground is within this many units of the heightmap's |
| `--finest` | an eighth of `--cell` | with `--tolerance`, the least a leaf halves to |
| `--shore` | `--finest` | with `--tolerance` and `--water`, the least a leaf halves to along the water's painted edge |
| `--shore-width` | twice `--shore` | how far either side of the painted edge the leaves halve to `--shore` |
| `--rail-footprint` | none | with `--tolerance`, the mask of what grading moved (`NAME-grade.png`, which `terrainfu xcf --grade-rails` writes): its pixels, and `--rail-margin` more, are the railway's zone, whose leaves halve to `--rail-tolerance`, down to `--rail-finest` |
| `--rail-margin` | 6 | how far beyond that footprint the leaves are fine, a leaf |
| `--rail-tolerance` | 0.5 | how far the ground may stray from the heightmap's along a railway |
| `--rail-finest` | 6 | the least a leaf halves to along a railway, so that the brushes carry a graded bed, which is 12 across or so, and a leaf of `--shore` does not |
| `--wall` | 64 | the sky box's thickness |
| `--key KEY VALUE` | none | a worldspawn key, such as `message`, `sky`, `ambient` or `fog_far`; repeatable |

With `--sky-box`, the map also holds an `info_null` in the air over the middle of the terrain, halfway from its
highest ground to the ceiling. quemap fills away every leaf that no point entity reaches, and a map whose point
entities all stand inside brushes, as an aces map's buildings stand in their stand-ins, is filled away whole and
compiles to nothing ("Empty map"). The game frees an `info_null` as it spawns.

The image covers `--size` with its top row to `+Y`, and the centers of its corner pixels on the
terrain's corners. Each grid point takes the image's height there, sampled bilinearly and rounded
to an integer, so neighbouring cells share their edges exactly. Each cell is two triangular prisms:
a sloped top on the surface, vertical sides and a flat bottom at `--base`. Every face but the top is
caulk. A cell folds along the diagonal whose midpoint is nearer the image's height at the cell's
center, so that the folds follow ridges and valleys instead of notching across them; where both are
as near, the diagonals alternate, so that flat ground has no grain. An 8192 by 8192 image takes
under a second.

`--tolerance` spends the brushes where the ground needs them, rather than evenly. Each cell is then the root
of a quadtree: a leaf, two prisms as a cell is, halves into four while it is larger than `--finest` and the
ground departs from its triangles by more than the tolerance anywhere over it, measured at four points across
each finest leaf, each way. The ground is the heightmap's, carved by `--water`, so that a river's sloping banks
take small leaves and its flat bed large ones. The leaves halve the cell's grid lines in whole units, so a leaf
is `--cell` / 2^n across, the nearest to `--finest`; a cell of 188 with `--finest 23` halves three times, to 23
or 24. A vertex inside the edge of a larger leaf takes the height on that edge's line, exactly, as a refined
cell's seam does, so that no crack opens.

A river's water is held under the lowest ground a few pixels about it, and averaged over the reach downstream, so that on a
fall it lies under the ground by about 35 m of run to the unit of slope: a river in a valley, falling a hundredth, by a
third of a metre, and a brook down a hillside of 0.4, by a dozen, in a trench whose sheer walls the finest leaves cannot
grade. Where the water is no wider than `STREAM_WIDTH` (40 m) for `BANK_REACH` pixels about, and the ground under it falls at
least `STREAM_SLOPE` (0.12), it is a stream's: held by the ground that touches it alone, and not averaged downstream, it
keeps within a pixel's fall and the freeboard of the ground. A map opts in with `terrainfu brushes --water-streams`
(Cappy's `<map>_WATER_STREAMS` in the Makefile); without it every river is planned as it was, bit for bit. The rule also moves
water that is not a stream's: below a stream the chain that lets no water rise downstream carries its level on (a quarter of a metre
in a river, now and then), and a reach of 40 to 60 m beside a stream takes its average with the stream's pixels, which on Verdun moves 834
pixels of water wider than 40 m, by as much as 13 m (they are a dip that the old average made, filled), which is why it is a choice of the
map that makes the water, and not of every one.

A stream cannot lose the rim: a dry vertex within a leaf and a half of the water takes the water's height, so the water
lies under the ground of every vertex that near it, and a stream painted across a slope lies under its downhill ground by the
slope across it times about 65 m. Paint a stream down the fall line. Cappy's south-west stream, painted across a hillside of
0.2 to 0.5, lay 22.6 under the ground at its deepest; painted down the fall line it lies 2 to 5 under it, and 11 at the most.

The shoreline is where the water's plane meets the ground's, a straight line across each triangle, so the
leaves within `--shore-width` of the water's painted edge, either side, halve on down to `--shore`. The water is
laid over the leaves that hold its carve, and `--water-margin` finest leaves more, whatever their size, and
`--water-refine` is not used. Of their vertices, those on a leaf the water does not reach stay, as a refined
cell's seams do; those inside the edge of a larger one of them, its pins, take the ground and the water on
that edge once the water is laid, so that neither the ground nor the water's surface opens a crack. A pin and
the ends of its edge never move onto a river's middle.

On Verdun's 12 km, a 188 root, a 23 finest, a tolerance of 4 and a 12 shore 6 wide lay 222,000 brushes, 61,000
of them water, of which 35,660 leaves of 11 or 12 lay the shore; the 120 unit grid that the quadtree replaced
was 10,000 cells, off by more than 10 in one in seven, and its rivers' shores were laid in 24 unit cells. The
buildings' 30,000 hulls take the map to 252,000 brushes, and its pk3 to 91 MB. A shore of 6 would need 431,000.

`--sky-box` stands sky walls `--wall` thick around the terrain, from its base to the ceiling, and lays
a sky ceiling over them. The map's `block_size` is the smallest that keeps quemap's blocks within
bounds, unless `--key block_size` gives one. Keep the box inside about `±8176` for a 16 km map, so
that quemap's padded root volume still halves evenly into blocks.

quemap adds three axial bevels to each prism, so each cell costs 16 of `MAX_BSP_BRUSH_SIDES`
(0x400000): a 16 km square fits at most 512 by 512 cells, of about 32 units, when `MAX_BSP_BRUSHES` (0x80000)
runs out too. A quadtree's leaves cost as much as cells of their size. Cappy, as quadtrees with 12 unit shores and its
874 buildings' stand-ins, comes to 77,044 brushes and 652,049 sides in the BSP, 15% and 16% of the limits, and
231,806 planes, 11% of `MAX_BSP_PLANES` (0x200000). That limit was doubled for Verdun's buildings' stand-in brushes,
which are each turned their own way and so share few planes, and `MAX_BSP_BRUSHES` for its terrain and stand-ins
together: its BSP holds 263,520 brushes, 2,188,280 sides and 907,432 planes.

`--texture-span` lays the texture's first texel at the terrain's north-west corner, where the
heightmap's first pixel lies, and its last at the south-east corner, so that a texture painted from the
heightmap, as `terrainfu ground` paints one, lies on the ground exactly.

`--water` reads the image as the heightmap is read, its corner pixels' centers on the terrain's corners, and
needs numpy, scipy and scikit-image besides Pillow. The committed heightmap stays the land's shape: the
carve is made in memory, as the terrain is built, and `terrainfu ground` paints the land as it was. Without
`--water`, or where the image has no water, the map is byte for byte what it was.

Each body of water, a connected region of blue, is made in three steps.

1. **Plan, relative to the ground.** The body's mouth is its lowest ground, and its pixels are ordered from it
   by geodesic distance within the body. A body with more than one low end, where ridges more than 18 units
   high part its ground (`PROMINENCE`), has a mouth at each: the body is divided at its ridges (a watershed
   of the ground within it), each part is ordered from its own mouth, and the water rises to the ridge between
   two from both sides, as a stream does, in place of being held at the height of the lower end's banks and
   cut through the ridge as a canyon. A ridge lower than that is cut through, as it always was. Its banks are the lowest ground just outside it, a little smoothed,
   and the ground at every vertex outside it that can share a triangle with one in it, which is a bank of the
   pixel of the body nearest it alone. The water can be no higher than the banks beside it less `--water-freeboard`,
   nor higher than any water upstream of it, so that it never rises downstream: it is the lowest limit of the
   pixels upstream, within reach of each other, and a branch that runs low holds down only the water below
   it. It is then smoothed along the course, each pixel taking the mean of the water within reach downstream
   of it, so that where a low bank holds the water down, it falls over a reach instead of at once. The water's
   height is in whole quarters of a unit, which quemap never takes two planes for one by. A pond, a body
   whose length is under eight times its width, takes the lowest of its limits, so that it is flat, as is
   any water whose banks are level. A bed lies below the water by `--water-river-depth` or
   `--water-pond-depth` where the blue is 1, away from the shores, and reaches half a finest cell beyond
   the blue, so that the cells about it are refined. A bed that lies more than `--water-max-below` (40) under
   the lowest ground beside it is an error, as a canyon is: a river that runs over a ridge, which the plan
   above would have cut through, was 209 under it on Cappy. A flat lake on a slope lies as much as 36 under
   the bank on its high side.
2. **Refine the cells along the water, and lay them along the rivers.** Each cell that a bed reaches, and
   `--water-margin` cells more all round, is split into `--water-refine` by `--water-refine` finer cells.
   Where a refined cell borders a coarse one, its vertices lie exactly on the coarse edge's line, at heights
   interpolated along it, so that no crack opens; those heights are fractions, written as the nearest
   decimal. T-junctions on faces are left to quemap. The vertex nearest each stretch of a river moves onto
   its middle, halfway between its painted edges, to a whole unit and less than about half a finest cell, so
   that the river runs through vertices and along the edges between them. The water is linear over a
   triangle, so a river that crossed a triangle between two dry corners would leave the river beyond its
   shore dry, and one that ran between vertices could not be wet at all without water on the land about
   it. A vertex stays if that would leave a triangle with an angle under 15 degrees, a vertex on the
   terrain's edge only slides along it, and the seams with coarse cells stay.
3. **Fill with one surface of water, out to the painted edge.** A vertex inside a painted river is wet, and so
   is the nearer end of an edge that crosses a river between two dry ends, so that the water runs on
   unbroken. A wet vertex takes the water's height; over each triangle with a wet corner, the water is a
   convex column below the plane through its corners' water heights, above the triangle's own plane, and
   within its vertical prism. Where the ground rises through the water, the two planes meet in the shoreline,
   a wedge that needs no face, which crosses an edge from a wet vertex to a dry one at the fraction
   depth / (depth + the dry end's ground above its water). So the ground at each wet vertex lies up to
   12 units below the water, and the water at each dry one up to 4 units above or below the water's
   height there and below its ground, chosen in turn for each other until the shoreline falls nearest the
   edge of the river as `terrainfu ground` paints it, where the blue is a half. The ground at a wet vertex
   may so lie above the land, under the water; a wet vertex with no dry neighbour lies on the bed, and a dry
   vertex keeps the land's height. The vertical faces stand on the triangle's own edges, and only where water
   stands on them, so that quemap finds none of them a sliver to clip away, and neighbouring columns share
   their top's corners and so every edge of the surface. Heights at wet vertices are in whole quarters, as
   the water's are. A column under 0.25 cubic units, a sliver at a shoreline, is dropped. The water goes in
   worldspawn after the sky box.

Water brushes and the refined cells count against `MAX_BSP_BRUSHES` (0x80000) and `MAX_BSP_BRUSH_SIDES`
(0x400000), which is what limits `--water-refine`: each refined cell costs 2 * refine^2 brushes in place of two, and
quemap adds an axial bevel to a brush for each axis direction it has no face toward, three for a terrain prism and
four to six for a column of water, whose top and bottom slope. `terrainfu brushes` stops with a message if its own
brushes are over either, though the buildings' hulls that sceneryfu adds count too. On cappy, the shore lies a median
0.8 units from the painted edge, and within 3 of it nine times in ten; where a narrow river runs between two
rows of vertices, or two meet, the water still reaches a vertex beside it. Every sloped top is a plane of its own, so the water's
material must not reflect: `SURF_REFLECT` holds `MAX_BSP_REFLECTIONS`, 64, planes.

From Python, `build_terrain(load_image(png), ...)` makes a `Terrain`, whose `z(x, y)` is the height
of the surface on the same triangles as the brushes.

### terrainfu ring-heights, terrainfu ring-world, terrainfu ring

From the air a map is a square of land on a grey sea. The ring (#1368) is the land past its edge, out to `--ring-size`
across, 64000 by default: the world's limit is 65536, and the sky box's walls need room inside it.

`terrainfu ring-heights OUT.png --heightmap H.png --size S --z-range MIN MAX --ring-z-range MIN MAX` makes its heights, one
16 bit PNG of the whole world, `--pixels` across (8192, so about 8 units a pixel), which the ring-z-range stands for. It is
coarse land of long wavelengths only, with the mean of the map's edge and the deviation of its heights (`--level`,
`--relief`), and where it meets the map there is no step: the ring is the coarse land plus the offset between the two at the
edge, which dies away over `--reach` (2000 units) and is smoothed along the edge (`--smooth`), and the edge's own roughness, which is
carried straight on out from the edge for `--edge-carry` units (0) and then dies away over `--edge-reach` (120: to three quarters in one
reach, and to a fifth in three, without a crease where it leaves the carry), so that at the edge the ring is the map's height, and a valley that
the edge cuts runs on out of it. The inside of the square is
the same offset carried inward, which nothing reads. The seed is fixed. It needs numpy and scipy, for the 8192 square.

**From a survey.** A map made from a real survey has the land past its edge in the same survey. `terrainfu dem survey.png TILE... --size 64000 --pixels 4096
--centre E N --north DEGREES --z-range 0 3000` cuts it over the whole world square, with the map's own `--centre` and `--north`, so that
it lies on the map's own pixels: the map's heightmap is that model cut smaller, and where the two are compared (Grappa's, on the outermost 300 units of the
edge) they differ by 0.03 units at the median and 0.9 at the 99th percentile, none of the shift that a misplaced survey would have. `terrainfu ring-heights
--survey survey.png --survey-z-range 0 3000` then takes the survey for its coarse land, smoothed `--survey-smooth` units (30), and the offset to the map's
edge dies away over a short `--reach` (400, not 2000): the ridges and valleys of the map run on through the edge as they run on in the land, unbroken.
The model is used over the whole ring, so its licence is that of the map's own survey, and a map's licence file says that it is used past the edge too.

A river leaves a map by its edge and goes on over the ring, and over a survey's rugged land it follows the valley: with `--river-valleys` (to `ring` and to
`ring-world` alike) `ringvalleys.py` floods the ring's heights from the world's border at `--valley-cell` units (64), takes each river's course down the
valley that the land falls into from where it leaves, or up its main stem where the land falls away to the map, smooths it (160 units), and pins it to
where it leaves the map, the offset relaxing over 700 units. The river's bed, its width and its taper are then carried along that course
(`PathCourse`), and the front (`carry_front`) that leaves within 2500 units of a river's mouth follows it, hugging its axis. A road is graded:
it ends at the first stretch that climbs more than 12% over 150 units, and is never shorter than the belt's 250.
`--river-valleys` is for a survey's land and no other: noise has no valleys, and a river that follows one there goes down or up a few cells and stops at
the head of it, at its full width. A river that `--river-keep` carries to the world's edge and whose valley ends before that is an error, which says its number and
where it ended (`terrainfu ring: river 5, which --river-keep carries 28000 units out ... ends 518 out, at (-5994, 4376)`); carry it on its heading, without the option.
A river that is not kept and whose valley ends before it would die dies there, to nothing, and does not stop at the fifth of its width that a river keeps that
dies in a field. Both stages print each river, its width, where it leaves and where it ends (`describe`): look at them before a bake.

`terrainfu landcover trees.png TILE.tif... --size 64000 --pixels 4096 --centre E N --north DEGREES --zone 32 --classes 10` cuts the share of a class of a
land cover model (ESA WorldCover's 10 m cells, class 10 the tree cover) over the same pixels, and `terrainfu ring-world --woods-map trees.png --woods-thin LOW HIGH`
takes it for the woods of the ring in place of the noise, thinned by height from LOW to HIGH units, as the map's own are. Against the map's own
woods (the Veneto's) it has a correlation of 0.78 over the Grappa's map: where the map's land holds 54% woods, the model holds 65%.

`terrainfu ring-world HEIGHTMAP.png TERRAIN.png --heightmap H --terrain T --ring R.png ...` makes what `terrainfu ground` paints the
ring's ground from: the world's heightmap (the map's inside its extent, the ring's outside) and terrain map (the map's in the middle of an
empty world, whose fields the painter fills; the woods of a ring are noise, `--woods` of it, easing in from the edge over `--ease` units, since an
invented map has nowhere to fetch them from). Paint it a season at a time with `terrainfu ground WORLD-HEIGHTMAP OUT.jpg --size 64000 64000
--z-range RING-MIN RING-MAX --terrain WORLD-TERRAIN --preset P --season S --pixels 8192`, which takes 40 seconds and 15 GB.
With `--front MASK` too, `ring-world` also writes the world's front mask (`--front-out`): the map's, and where the front leaves the map
by an edge, the same band carried straight on outward to the world's end, the shape that it has at the edge, leaning along it at the heading that
it leaves by (fitted over the last 1500 units) with a slow sway, none where it leaves. Paint it with `terrainfu ground --front
WORLD-FRONT --front-coarse`: a texel of 8 units cannot hold a trench or a coil of wire, so the painter lays earth and the craters that a
texel can hold, and the 64 km of the world cost 25 GB and a minute and a quarter, and not the raster of the world at 4 units a cell
that the full painter makes (a texel of 4 units or less is the full painter's, bit for bit).
The fields line up across the edge when the ring's paint is given the map's size for them, `--fields-size 16224 16224`: the parcel
tables are drawn at that size, as the map's own are, and a point beyond them takes the cell that wraps round to it, so that each parcel on the
edge has the same shape, strips and crop on both sides, and the fields repeat every 16 km further out (a texel that is inside the
tables takes its own cell, so no existing ground moves).
A river or a road that leaves the map by an edge goes on over the ring (`ringlines.py`): `exits` finds each run of the terrain map's blue
or red along a border, the heading it leaves by (fitted over the 800 units behind it) and its width there, and a `Course` carries it out
along that heading with a slow sway, none at the border. A river keeps the shape of its bed across, the dip of the map's edge heights
below the line between its banks (`river_shape`), narrowing to a fifth of its width and shallowing to nothing by 5000 units out, where it dies
into the land: `ring-world` paints it blue and cuts the bed into the world's heights, so that the water lies low, and `terrainfu ring
--terrain` cuts the same bed into the ring's brushes, whose leaves follow it, down to 2.5 units off the ground for the first 3000 units
(`zones`). There are no water brushes in the ring: the ground paints the water, as it does the land's. A great river does not end in a
field, and a map says so: `--river-keep N...` (the rivers numbered as they leave, round the map from its north border, each from its north to its
south), to `ring` and to `ring-world` alike, keeps those as wide as they leave and no less deep, out to the world's edge, where `--river-widen
N TIMES` has the river N that many times as wide; and `--river-join A B OUT` bends the river A, a creek or a dock beside a greater river, to run into
the axis of B at OUT units out along it and end there. A lake that the map's border cuts, which leaves in as many runs as it has islands and banks
there, is `--river-lake N...`: each goes straight out and ends in an oval, `--lake-length` units long, and the woods give way to a river's water. A road (a run of red no wider than 60 units along a border, which is a road and not
one that runs along it) leaves where its straight run reaches the border, from 60 units in to 210 (a road's mask hooks over its last 30 or 40 units, and a stub that
goes no farther in than that leaves by its middle over the whole of it), and is painted, as wide as it is at the map's edge, 6000 units out, fading over the last 1000, and no brushes; where its
course runs into a river's band it is cut short, to fade out before the bank (the ring has no bridges), and gone if that leaves it under 150
units. At the map's edge the two grounds meet at different sharpness, 2 units a texel and 8, and the ring's painting
of a field that the map paints too may differ from it in colour, so that the field changes in a straight line along the edge. The map's ground
keeps its colours: `terrainfu ground --edge-soften 0.8 --edge-ease 350` takes its sharpness, over its outermost 350 units, 80% of the way to a
texel of the ring's (`--edge-ring-size` over `--edge-ring-pixels`). The ring's ground, painted after the map's, takes the map's colours:
`terrainfu ground --edge-map GROUND.jpg --edge-ease 350 --fields-size MAP MAP` finds each texel beyond the edge a nearest point of it, and
if the ring's colour there, at the scale of a field (24 units), is within 0.1 of that point's (the same field, going on) multiplies it by
the ratio of the map's colour at the point to the ring's, less and less out to 350 units, so that the ring's own grain stays and its colour is
the map's, with the map's colour held to within 12% of what it is at four times the scale (a road or a railway's bed that meets the edge is no field's colour, and is not carried out as a pale strip); a field that begins beyond the edge, which the map knows nothing of, is left as it was painted, and so is a river's water (the terrain map's blue,
smoothstep from 0.25 to 0.75): what the map's ground has there is what lies under the river's own look on the map, so that carried onto the ring it is a colour that
nobody sees on the map (the snow-melt green of a spring, the mottle of a winter), and the river's colour steps at the edge. The ring's water is a preset's `water`,
and a preset's `ring`, a `water` colour for each season and the `shine` keys that it names, which only the ring's paint takes, is for a map whose water is drawn otherwise
there: set it from the stills of the river's mouth, the map's water and the ring's, measured in each season.

The seam that is left shows from the air, and the ground's sharpness with it, so a map with a ring has a belt of trees over it, all the way
round the edge: `terrainfu treeline WORLD-TERRAIN.png OUT.png --world-size 64000 --size 16224 --terrain charts/<map>/terrain.png [--front
WORLD-FRONT.png --rails _rails.ent]` writes `charts/<map>/vegetation.png`, the forest that a map's trees grow on, in its green: the map's own
woods (the chart's terrain map, with the front's cleared), the ring's woods that lie in the margin, and the belt, which is forest on both sides of the
edge wherever the texel carries nothing else, no road or river (8 kept clear about each), no railway, nor the line that a railway carries on out of
the edge, and no front. Its width changes along the edge, a longer change and a shorter, from 40 to 120 units inside the edge and from 60 to 180
outside it, and each of its borders strays a few units on a grain of tens, so that it reads as a woodland edge and not as a line ruled round the
map; it is about 200 units across, 1,250 hectares on Cappy's 65 km of edge. The mask reaches `--margin` (800) beyond the edge, more than the belt
does, and keeps the woods' soft edges: the client plants where it reads half, as on the terrain map. A `misc_vegetation` that names it as its
`mask`, over `size` of the same width (the map's scenarios carry one for each tree, with a seed of its own and the woods' density, 15.5 a hectare on
Cappy), plants the trees, which the client draws as far as it draws any (1,024 m), so that a map's trees grow in the belt as thick as in its woods;
and `terrainfu ground --treeline MASK --treeline-margin 800` paints the forest floor under it, taking the larger of it and the terrain map's
green, in the map's ground and the ring's, which is what shows above that. No client code is involved: the client reads a mask and a size, and
this is both.

A leaf of the ring's mesh that stands beside a finer one is pinned to the larger leaf's edge, a straight line from one corner to the other, and
over rugged land that line can stand a hundred units from the ground where a river's few units' tolerance (`zones`) or a finer leaf lies beside it: the land
steps down a wall, which shows from the air as a thin dark fin on a hillside. `terrainfu ring --grade G` limits the step that such a vertex may
make from the edge to the ground, as a fraction of the finer leaf's width: the larger leaf halves while its edge is further from the ground than
that (G of 0.5 costs 2% in leaves on Grappa). A map without it lays its leaves as before.

The ring's grid is the map's own lines run on outward, so a cell along the map's edge is as long as the ring's cell is wide and as narrow as the map's:
4096 by 189 on Grappa, where it was 2048 by 94 once halved in four. A leaf whose longer side is more than twice its shorter (in units) halves across
its longer side alone, into two, until it is no longer thin and then in four, or at the lattice's smallest across its length (a cell's eighth), and then across
the shorter; the maps' own cells are square and are laid as before. At the tolerance Grappa had (12 to 20) the ring has 27,902 leaves where it had 13,398, because a strip's leaf used to stop halving at the finest
leaf's size, whatever the ground asked. The share of the west and north strips that is lit unlike the ground (the sun from the south, a difference of more than
0.3 of the light, over 64 m cells) falls from 4.8% and 6.7% to 1.2% and 2.2% at that cost. To spend less, loosen FAR and keep NEAR: NEAR is how far the ground may
stray right at the map's edge, where a player sees it closest, and a ridge just past the edge must not stand wrong there. `--tolerance 12 100` has 20,342
leaves and 1.2% and 2.3%; `12 200`, 16,053 and 1.8% and 2.5%. The map's own brushes are the same as before.

`terrainfu ring -i MAP -o MAP` is a stage of the map's pipe, last, after the stages that add the map's buildings (sceneryfu
registers every brush it reads in a grid of cells, and one ring brush is a world wide). It takes out the sky box that
`terrainfu brushes` put about the map, the worldspawn brushes whose every face is `common/sky`, and adds the ring's brushes
and a sky box `--sky-box` high about the world, `--wall` thick (`--key` sets worldspawn keys, as `fog_edge 0`, which the
ring's fog has no use for). The ring is one terrain of one grid: the map's own grid lines, `--cell` apart, run on outward at
a spacing that grows by `--growth` a cell up to `--cap` (1.3 and 2048), each cell is a quadtree of leaves that halve where the
ground departs from the heights by more than a tolerance, and the tolerance grows from `--tolerance NEAR` at the edge to
FAR at `--far` units from it: the eye reads the near land finely and the far land as a haze. The map's own cells are holes in
it. The ground is one texture over the whole world, `--texture`, `--texture-span` pixels across. Where it meets the map there is no
crack and no sky at any angle: the ring's leaves along the edge are `--finest` wide, and the height of each vertex there is that of
the map's own brushes, which `terrainfu ring` reads from their walls on the edge, and not of the heightmap, so that the two
terrains meet to within half a unit, where a vertex of the ring's lies between two of the map's. What step is left shows earth: the
walls of the map's edge brushes and of the ring's, which are otherwise `nodraw`, take the ring's texture. The ring's leaves on the edge
are the map's own: where the map's edge is a straight line between the corners of a ring leaf the leaf is the whole cell, and where
it is not (more than 0.3 units off the chord, as the corners are whole units) the leaf halves, down to a lattice unit of `--cell` / 8, so that
no step is left, and at a river's mouth the bed is cut in, as above. The cost is the ring's
brushes: Cappy's at `--finest 23 --growth 1.3 --cap 2048 --tolerance 4 30` is 36,000, and at `--finest 92 --growth 2 --cap 4096
--tolerance 10 80`, which looks as well from 100, 1000 and 3000 metres, 10,400 and 12,100 with Cappy's five rivers' beds.

From Python, `RingSample` is the sample that `build_terrain` takes, the map's heights inside its extent and the ring's
outside, and `ring_terrain` the `Terrain`.

### terrainfu ground

Paints the ground of a whole terrain into one texture, a mega-map, from its heightmap and, optionally,
its terrain map, and writes it as a JPEG. Stretch it over the terrain with `terrainfu brushes --texture-span`:
it then shows no repeat from any height.

```sh
terrainfu ground heights.png ground.jpg --size 16224 16224 --z-range 0 800 --terrain terrain.png --pixels 4096
```

The painter runs the work that releases Python's lock, scipy's filters and samplers and the field loop, in bands of rows on a pool of
threads (`terrainfu/par.py`): the number of the machine's cores, at most 8, or the `TERRAINFU_THREADS` in the environment (1 is one
thread, as before). Its output is byte for byte the single thread's: a band is cut with the filter's own reach of rows on each side
(a halo), and the noise lattice and the samplers are `par.lattice` and `par.map_grid`, which agree with scipy's `zoom` and
`geometric_transform` to the twelfth place of a float64 before they are rounded to 8 bits and a JPEG. Cappy at 8192 pixels, summer,
with its normal map and height, takes 1 minute 26 s on 8 threads, where it took 3 minutes 21 s (15 GB at the most either way); the
distance transforms, the front's craters and the spline prefilters are still one thread's. A change to a filter in `ground.py`,
`country.py` or `front.py` takes `par`'s, and is compared with the old painter's output on one map, in all four seasons, before it is
trusted (`test_par.py` holds the pieces to scipy's).

The `farmland` preset paints the Western Front: a patchwork of fields, most of them in long strips of
crops, fallow, meadow and ploughed earth running with the lie of the land; wet meadow along the rivers,
dark water in them, forest floor under the woods, pale dirt roads, and bare chalky earth on the steepest
slopes. No light is painted in, since the engine lights the ground; colours vary only gently. Edges are
smoothed over a texel, so that strips and fields do not step.

The `alpine` preset paints mountains: farmland in the valley floors, giving way above them, and on the steeper
slopes, to pasture, bare rock on the cliffs, firs among the woods, and beech woods still bare high up in spring. A
faint blue in its terrain map, under half and so no water, is the shingle of a river's bed. `--snowline METRES` lays
snow above that height in spring, in any preset, and 600 higher in autumn; summer has none, and winter's covers all:

```sh
terrainfu ground heights.png ground.jpg --size 20000 20000 --z-range 0 2000 --terrain terrain.png \
  --preset alpine --snowline 1350 --season spring
```

The `london` preset paints farmland about a city that `londonfu` builds house by house, and takes two inputs of its own.
`--houses LIST` is londonfu's list of terraces: each gets a roof, a garden or yard behind each of its houses and a
pavement before it, and the ground between is small plots, mostly green. `--survey IMAGE` is a grey image of classes,
which aces-data's `scripts/aces/london_survey.py` draws from Ordnance Survey's open data: main roads, painted as wood
block and tar among the side streets' setts; railways' ballast and rails, with green banks; squares with paths and
trees, parks of grass with paths from gate to gate, cemeteries and allotments. The open ground of the inner city that no
park holds is works' yards and waste. It needs `--city`:

```sh
terrainfu ground heights.png ground.jpg --size 18000 18000 --z-range -20 180 --terrain terrain.png --city city.png \
  --preset london --survey london-survey.png --houses charts/london/terraces.dat --pixels 8192
```

The `picardy` preset paints the Somme's chalk as photographs of the war and of the country today show it, and is
Cappy's: narrow strips with pale cart tracks beside some of their edges, chalk showing on rises and drawn out down the
slopes, damp darker ground in the hollows and blotches in a crop, a village square worn into grass, and a front whose
spoil and shell holes are chalk-white, with a ragged edge and single holes in the fields behind it. It has no sprayer's
tramlines. With `--map`, the generated `.map`, and `--buildings`, their manifest, it paints
yards and kitchen gardens about the buildings and, about a village, paddocks and orchards with hedges and paths.
`--keep-off` names scenario files whose airfields and guns no hole or paddock is painted on; holes keep off roads,
rivers and buildings too:

```sh
terrainfu ground heights.png ground.jpg --size 16224 16224 --z-range 0 800 --terrain terrain.png \
  --front front.png --preset picardy --pixels 8192 --normalmap ground_norm.jpg \
  --map cappy.map --buildings buildings.json --keep-off _aerodromes.ent _guns.ent
```

The `flanders` preset paints the Ypres salient and its hinterland, and is Flanders': strips cut across into small
fields, a ditch along most of the lines between them, brown-grey clay and no chalk, shell holes brimming with muddy
water, ponds by the farms, rubble about the ruins, footpaths and duckboards about the front, and in autumn and winter
water over the low ground by the becks. It takes `--map`, `--buildings` and `--keep-off` as `picardy` does.

The `argonne`, `st-mihiel` and `verdun` presets paint the country of the Meuse, one country with each map's own soil:
narrow strips in furlongs with no hedge between them, meadows down the valley floors with old river courses in them,
pale marl on the rises and no chalk. Saint-Mihiel's Woevre lies in raised beds on the plain below 258 m, its villages'
fruit trees run far out in strips and its ponds have reeds; Verdun's front is rim against rim. The `vosges` preset is
the mountain preset's, with a plain of narrow strips below, vineyards on walled terraces at the foot of the slopes,
and open summits mottled with heath and grey stone; `grappa`'s has the Piave's braided gravel, a plain planted with
rows of vine-bearing pollards, terraces, and bare karst, white limestone ledges and round cattle ponds. Each paints
about the buildings with `--map`, `--buildings` and `--keep-off`.

What a preset paints besides the fields is `country.py`'s, and a preset without its keys is painted as it was. A
preset's `greens` is the saturation that every green of the finished ground keeps of what it is written with, its
lightness unchanged: 0.8, for every preset.

The same seed paints the same land at any `--pixels`, the finer the sharper: fields, hedges, woods and craters lie
in the same places at 4096 as at 8192. A finer texture also shows what a coarser one cannot hold without aliasing,
each detail fading in as its texels grow fine enough: sharper rows, a balk of grass between a field's strips, a
paler headland about each field where the plough turned, bushes and trees along the hedges, crowns in the woods,
mottling down to a few units, a grass verge along the roads and reeds and mud along the rivers, wheel ruts along
the roads, and the gun pits' floors and the paths between them. At 8192 over cappy's 16 km, a texel is 2 units, and
all of it shows; at 4096, 4 units, little of it does. The roads and rivers are as crisp as a texel: the terrain
map draws a road a pixel or two wide, 8 units at 2048 over 16 km, so its roads are blurred over three quarters of a
pixel before their edges are found, and run smoothly, about 11 units wide. The terrain map's 2048 pixels still bound
where everything it holds lies: a road's or a wood's outline is no truer than its pixels, however fine the texture.

`--quality` (default 90) is the JPEG's quality, of the texture and of a JPEG normal or specular map.
`--size X Y` must be square, as `terrainfu map`'s must.

`--season` (`summer`, the default and the preset as it is, `autumn`, `winter` or `spring`) paints the preset in a
season, the fields lying where they do in summer: autumn has stubble and fresh ploughland among the late crops,
browner meadows, woods turned to rust, ochre and brown, and darker, wetter earth; winter, snow over the open ground
with the strips, furrows and hedges faint under it, bare grey-brown woods with snow among them, dark water with
patches of ice, and the roads as dark, rutted lines; spring, fresh bright greens, young crops in pale rows and wet
brown ploughland. The front takes each season too: mud in autumn, winter and spring, and in winter the craters'
water frozen or snowed over. Snow smooths the normal map and shines the specular map; wet earth shines more than dry.
Name the files for their season, summer's too, as the engine finds them: `ground-summer.jpg`, `ground-winter.jpg`,
`ground-winter_spec.jpg`; the normal map and the height are one for all four seasons, `ground_norm.jpg` and
`ground_height.jpg` (the engine looks for a season's own, as `ground-winter_norm.jpg`, and then for the one without a season,
and the seasons' normal maps differ from summer's in a few texels: winter's snow softens the banks of the rivers); and give the ground's material `variant summer`, the season its textures are where none
is asked for, as quemap's are, for there is no `ground.jpg`.

`--normalmap` and `--specularmap` also write the mega-map's normal and specular maps: name them
`ground_norm.jpg` and `ground_spec.jpg` beside it. `--height-image` writes the relief's height, which parallax reads and
a JPEG normal map has no alpha to hold: a grayscale image that the engine writes into the normal map's alpha as the material
loads. Name it for the ground's diffusemap, `ground_height.jpg` for every season or `ground-winter_height.jpg` for one's own,
and it is found as the `_norm` is (an engine before that never looks for it, and draws the ground flat).

The height is the relief's fine part. The shader takes white as the surface of the mesh and shifts the texture down from it,
so the land's broad swells in the height would slide the ground against the houses, trees and trench models that stand on it,
by as many metres as they are deep, and most of a map's relief is swells. `--height-detail` is the sigma, in metres, of the blur
that is taken away from the relief (default 60), and `--height-range LOW HIGH` the metres of what is left that are black and white
(default -5 2), clipped beyond: parallax is for the trenches, craters, banks and furrows, and a step of the 255 is 3 cm. The range
lies mostly below zero because the shader shifts the texture down from white: the ground's median is near the surface, and slides
little, and the craters, which go down, have the room.
It prints the shares of the texels that are clipped, and the `parallax` at which the ground shifts as deep as the range:
a material's `parallax` is the depth in texels, squared, so it is the square root of the range over the texel (1.88 at Cappy's
1.98 m). The normal map keeps every slope, and the height leaves out the woods' canopy, which the normal map shades: the trees
are models, and a canopy that parallax shifted would swim beneath them. `--height-quality` is the height's JPEG quality.
The normal map, the specular map and the height are the texture's size, as the engine loads them (it stretches any smaller
to the diffuse's).

`--road-width SIDE [MAIN]` paints the roads narrower than the terrain map draws them, and leaves its red as it is: the woods,
the houses and the vehicles keep the corridor that it draws, and a map's `roads` layer is not touched. A road is drawn
half the width to each side of roadnet's own line for it (`terrainfu/roadwidths.py`: the painted road thinned at the terrain
map's pixels, its spurs under 40 units pruned, its crossings joined, smoothed and centred on the road), which is what a
vehicle drives, so that a road keeps one width where the painting varies along it (5.9 to 17.6 units on one road of Verdun's),
leaves no prong at a crossing and no jog along it, and a lorry keeps its lane. It is never wider than the road is painted,
measured at the ground's texels and smoothed over ten units, and a square or a roundabout, a place that a disc twice as wide
as the map's roads mostly are fits in (`--road-square`, 2), is painted as it is drawn. A branch of road, from crossing to
crossing, is a main road, MAIN wide, if it is painted wider than `--road-main-over` (12 units) along most of it, and a side
road, SIDE wide, if not; with one width, every road is that wide, and `--road-main-over 0` makes every road a main road,
for a map whose roads are drawn alike. `--main-roads TERRAIN` is the terrain map without the roads that are side roads
whatever their width, the aerodromes' (`<map>-houses.png`, which `terrainfu xcf` writes): what `--terrain` has and it has not
is side roads. The verge and the ruts go in proportion to the width, down to 45% of 11 units, and the relief and the specular
map take the road where it is painted. A gap between two bands of road narrower than 3 texels, and a hole in them of less than the wider road's width squared (64 square units), is filled: where two roads meet at a sharp angle they would leave a notch and a thin pale line beyond it. A texel of the 8k ground is 1.5 to 2.4 units, so a road under about 3 texels (4.4 to
7.3 units) is not a clean edge. `terrainfu roadnet` takes the same options and writes each corner's `width` (units); its
lines are the same with them and without.

`--rails FILE` paints a railway (`terrainfu/rails.py`): FILE is the `path_corner`s of the map's `_rails.ent`, whose straights between corners
are what a train drives, painted dead straight (corners no more than about 30 m apart on a curve), or, where a map has none yet,
`<map>-rails.png`, white, the rails' middle, a line two of the terrain map's pixels wide, whose lines are found as the roads' are (thinned at
its own pixels, spurs pruned, smoothed), and follow its steps a little. A single line of rails is a bed of pale grey
ballast 5 units wide with a dark band of sleepers and rails 3 wide down it, each at its own colour all along the line, whatever field it
crosses, counted in sixteen parts of each texel so that it is as dark all along as it is wide, standing 0.3 units over the ground (divided by the roughness, as the other relief of the crops is), laid before the roads, which
cross it as they cross anything. A texel of the 8k ground is 1.5 to 2.4 units, so the bed is two or three texels and the sleepers one or
two: from a few hundred units it reads as a dark line with a pale fringe.
The woods are cleared from under it by `terrainfu xcf`, not here.

The height's band says where flat ground lies in it: black is the band's low, in metres, and white its high, so 0 m is at -low / (high - low) of the way
up (0.714 for -5 2, 0.667 for -6 3, 0.727 for -8 3), and `terrainfu ground` prints it as the `parallax_plane` that the material takes, from 0 to 1,
written after its `parallax` line: the shader takes only white as the surface itself, and shifts the ground down from it.

`--earth DARK SAT` deepens the earth, and a preset's `"earth"` does as well: whatever is redder than green, which is the straw, the stubble,
the ploughland, the mud and the chalk spoil, takes its lightness to the power DARK and its saturation SAT times over (1.25 and 1.25 a little, 1.5 and
1.45 much), where the greens and the water are left, and snow's white all but; it is done before the roads, the rails and the squares are laid on it, so that they
keep their own colour, and as little as snow lies thick on it, so that winter has none. London's terraces, whose roofs, pavements and gardens are painted
before it, are kept from it by their coverage of each texel (`City.kept`): a red tile and a brown slate are not earth. Colour alone: the normal map, the
height and the layout are not moved.
`--front-earth DARK SAT` (a preset's `"front_earth"`) gives no man's land a pair of its own, in place of the season's and not on top of it, by how much
of the ground there is shelled, with a soft step at its edge, so that its earth, mud, spoil and craters read darker than the ploughland beside it.
The eight maps' presets carry both, by season (`ground.EARTH` and `FRONT_EARTH`: summer 1.5 1.45 and 2.0 1.5, autumn 1.25 1.25 and 1.6 1.4, spring 1.25 1.22 and
1.6 1.4, winter none); another preset has none until it is given one.
The water of a crater shines no more than 110 of 255 in the specular map, whatever the season's `shine`, frozen or not (`front.POOL_SHINE`): the four seasons
share summer's normal map, whose crater walls would throw the sun back in ragged white pieces from a brighter pool.

`--front-relief GAIN` paints the front's craters and trenches GAIN times as steep in the normal map, and no deeper in the height that
parallax reads (default 1): a lower roughness takes their depth from the front, which is painted in metres, and the old roughness over
the new, 5.33 / 1.5, gives it back to the normals alone.

`--roughness R` is the `roughness` of the ground's material, which multiplies the normal map's slopes as the shader draws them
(the grounds' is 5.33, and aces-data's Makefile reads it from each `ground.mat`). The land's relief is faint and painted for
that, but the woods' canopy, the fields' furrows and Grappa's rows of vine trees are their own relief in metres, so they are painted R times shallower.
Without it a crown reads as a face that is all but upright, and in a low sun a third of the woods that lie beyond where the
trees are drawn are black, foreshortened into stripes along the slopes; and a furrow, or a row of vine trees, is a black band. A row that repeats
in under 3.5 texels is not in the relief at all, and one under 5 is only partly: such a wave is drawn, where the texels are large,
as lattices of squares whose edges a low sun thresholds into stair steps. Its colour, in the diffuse, is as it was; the vine
trees' crowns, a texel or two across, are softened by a texel in the relief for the same reason.

`--front MASK` paints no man's land (see `terrainfu front`) over the fields wherever the mask is white,
fading out where it does: churned earth in browns and greys, with shell craters of many sizes, some of them
holding water; no crops, hedges or woods, but for stumps; zig-zag trenches along both edges of the mask's core
(where it falls to 0.8), a support trench behind, and communication trenches running back toward each team's
rear; and belts of darker wire in front of the front line. The trenches break at rivers, and roads cross. The
normal map sinks the trenches and shapes the craters' bowls and rims, and the specular map shines their water.

A map's gun positions, as a pilot found batteries from the air, are painted in its terrain map's roads: a clearing
of trampled earth about the pieces, the track worn to it from the road and the spoil of their pits. So they are
painted as roads are, and kept clear of woods and grass.

A ground's material is three layers of its size, which the engine compresses as it first loads them: a 4096 one
takes about 64 MB of video memory, and an 8192 one 256 MB. Painting cappy's at 8192 takes about three minutes a season
and 15 GB of memory; at 4096, 50 seconds and 4 GB.
A material stage can lay a small tiling texture over the mega-map for the grain seen up close.

### terrainfu front

Draws the mask of no man's land, a greyscale image over the terrain's extent, as the terrain map is, from a few
points on the front.

```sh
terrainfu front cappy-front.png --size 16224 --point 150 8300 200 --point -420 6500 230 --point -150 4800 260 \
  --terrain cappy-terrain.png --clear-woods cappy-terrain-front.png
```

- A point is `X Y HALF`: where the front runs and half the width between the front-line trenches there,
  150 to 300 for a no man's land of 300 to 600 units. The front runs through the points in order, kinked
  as they are, and wanders a little (`--wander`). The mask is 1 within the trenches and fades to 0 over
  `--fade` (default 450) beyond, the shelling thinning out.
- `--terrain` with `--clear-woods` writes the terrain map again with its woods cleared out of the front,
  so that `misc_vegetation`, which plants trees by the terrain map's green, plants none there.
- The mask is read by `terrainfu ground --front`, `terrainfu mask --front` and `terrainfu chart --front`, so
  draw the ground, the grass mask and the chart again whenever it changes. aces-data's
  `src/aces/maps/Makefile` does all of it for each map.
- `--pixels` (default 2048) is the mask's size, that of the terrain map.
- `--mask` takes a front painted by hand in place of the points, as `terrainfu xcf` makes its mask from a map's
  `.xcf`, and clears its woods as it clears a drawn one's.

It needs numpy, scipy and Pillow.

### terrainfu mask

Makes the density mask `misc_grass` grows grass by, from a terrain map. `--front MASK` keeps grass out of no
man's land too.

```sh
terrainfu mask cappy-terrain.png cappy-grass.png
```

- The terrain map has no channel for fields. The mask is what remains of it once the roads and villages
  (R), the woods (G, apart from the few 255ths that hold lone trees) and the rivers (B) are taken, and
  `--margin` pixels about them, in every channel of the image, so that `misc_grass` may read any.
- `--rails FILE --size UNITS` takes a railway out too (the corners of `_rails.ent`, or its mask), drawn two pixels wide as a road is, and with
  the same margin: a train does not stand in grass to its axles.

It needs numpy, scipy and Pillow.

### terrainfu teams

Makes the grid that the game reads to tell whose ground a place is on: no man's land, team 1's or team 2's.

```sh
terrainfu teams verdun-front.png teams.dat --size 12000 --scenario scenarios/verdun/sortie-template.ent \
  --chart chart.jpg --picture verdun-teams.jpg
```

- The front's mask cuts the map in two, and the teams' aerodromes in the scenario (`func_aerodrome_team1` and
  `func_aerodrome_team2`) say whose each part is. A front that leaves any other number of parts, a part with no
  aerodrome, or both teams' aerodromes in one part, is an error: change the painting, or the scenario.
- The grid is `--cells` squares a side (default 512), a byte to a square and nothing else in the file: `0` in no man's
  land, `1` on team 1's ground and `2` on team 2's. Its rows run from the north, and each from the west, over the whole
  terrain, as the chart's do.
- No man's land is where the mask is at least half: the band between the trenches, and half of what it fades over
  beyond them.
- `--picture` paints the grid over the `--chart`, team 1's ground blue and team 2's red, to be looked at.

It needs numpy, scipy and Pillow.

### terrainfu aerodromes

Lays a road from each of a map's aerodromes to the nearest road that the map has, as a layer of its `.xcf`, `roads-aerodromes`.
A lorry unloads at the hangars, and a pilot who is lost follows a road home, so it is as wide as the other main roads.

```sh
terrainfu aerodromes cappy.xcf cappy.xcf --size 16224 --z-range 0 800 --aerodromes scenarios/cappy/_aerodromes.ent \
  --preset picardy --village-spur 300 --map cappy.map --buildings buildings.json \
  --keep-off scenarios/cappy/_guns.ent scenarios/cappy/_nests.ent
terrainfu aerodromes cappy.xcf cappy.xcf ... --only bertangles --dry-run --preview aerodromes.png    # to look
```

- A `func_aerodrome_team*` with no `mins` and `maxs` is an air start, where bombers' streams begin in the sky (London's Central Powers'), and
  has no ground to lay a road to: it is left out.
- It reads the map from the `.xcf` as `terrainfu xcf` does, without any layer that ends in `-aerodromes`, and routes anew each time, so it
  is run again as often as the fields or the painting change, and replaces its layer. GIMP 3 renders and writes the
  file, as for `terrainfu detail`; with `--dry-run` it writes none.
- A road is the path of least effort at the terrain map's own pixels, as `terrainfu roads` finds one: it climbs little,
  skirts the woods (a wood's heart costs more than the hedge rows between fields, which it passes through by a gap), is
  never in the water or within a pixel of it, and is easier along a road that it meets, so that it runs on along the old
  one and joins it at a natural angle. The roads it reaches for are the skeleton of the old ones, less any branch shorter
  than `--spur` (300 units), a lane to a farm or a gun. A field's road is one that the next field may join.
  Ground steeper than 15 degrees costs a cell 150 more, so that a road goes a little round it where there is a way, and
  it says how many units of each road are over 15 degrees, and the steepest.
- Ground steeper than `--steep-wall` (35 degrees; the gradient, not the grade along the road) is a wall to it, as the water is, and where a field is
  reached by none else it is left without a road; between 15 and 35 it costs a cell 150 more.
- The front is a wall to it, as a river is (the mask `terrainfu xcf` makes from the `front*` layers, from a half up: the band
  as it is painted, and its fade costs a cell more): no army's lorries cross the trenches, and a pilot who follows a road home
  is not led over the lines. A field that no road reaches without crossing the water or the front is said, `left without a
  road`, and has none; the other fields are laid as ever, and the command exits 0.
- A field, or a village, that the painting leaves apart from the rest is joined by hand: `--link X1 Y1 X2 Y2` lays a road from the road at the first
  point to the road at the second, by these rules, and `--cross X1 Y1 X2 Y2` the same through water at its narrowest, for a piece across a river from the net
  that has no crossing painted (`terrainfu bridges --also X Y` then puts a deck over it); both repeat. `--wade NAME...` lets those fields' roads go
  through water, where it is narrowest, because a river lies between them and every road. Each is a line of the map's `<map>_AERODROMES` in the Makefile.
- It starts behind the hangars: 22 units behind the back wall of an end hangar of the row, on whichever end is the
  cheaper. It does not enter a field's landing ground (the aerodrome's box with 25 units beyond its sides and front, and the
  hangars' wall for its back), nor any other field's, and does not cross the line that aircraft take off and land
  along: the box's axis, carried 300 units beyond it at either end, which a road goes round. It keeps off buildings
  (their footprints, `--map` and `--buildings`), and 40 units from each entity in `--keep-off`.
- The line is the Gaussian mean of the path's cells, its ends held, `--width` (12 units, as wide as the maps' own roads are at their median, which a road that joins one is never wider than) across. If
  it strays on to what it must keep off, it is laid again by a wider margin, to 5 pixels. It exits 1 and names any road
  that still breaks a rule, as its fault.
- Trees line it, as they line the other roads, in a second layer, `forest-aerodromes`: `terrainfu detail`'s own rule
  for the roads' roadside trees (a row a texel and a half across, from 2 units beyond the road's edge, in stretches of a
  few hundred units, over `--verges` of the land beside the road, 55% as there), from the same noise, which the ground's
  `--preset` or `--seed` picks. They stand on open land only, none in a wood, a village, the water or the front, and none
  within 300 units of a landing ground or of the ends of its line, nor 10 units from a building's footprint, nor 40 from
  a gun or a nest. The share is of the land beside each new road by itself, so that a short road is lined as a long one is, and a road in a hollow of the noise is not left bare.
  `--village-spur`, as sceneryfu's, finds the villages whose streets are kept free of them. `--verges 0` lays none.
- The layers are named for the groups they belong to, `roads*` and `forest*`, so that the painter treats them as any other
  road and woods. `terrainfu xcf` adds the first to the terrain map's red, clears the woods from it, adds the second to its
  green, and writes the map as it was without layers that end in `-aerodromes` as `NAME-houses.png`, for sceneryfu.
  `terrainfu detail` leaves the second alone: it takes no mask, and what it lays goes above the woods only.

It needs numpy, scipy, scikit-image and Pillow, and GIMP 3.

### terrainfu roadnet

Writes a map's roads as chains of `path_corner`, for the vehicles that drive them: one chain a road, on its centre, joined
at the junctions, and running between the hubs that a small file of the map's names. The game drives a chain both ways,
keeping to the right of its travel, or the left where the country drives on it, and turns round at a dead end.

```sh
terrainfu roadnet cappy-terrain.png scenarios/cappy/_roads.ent --size 16224 --hubs vehicles/cappy.json \
  --heights cappy-heightmap.png --z-range 0 800
terrainfu roadnet verdun-terrain.png verdun_all.ent --size 12000 --whole      # the whole network, to count it
check_roads.py scenarios/cappy/_roads.ent cappy-terrain.png --size 16224 --hubs vehicles/cappy.json
```

- The centre-lines are the terrain map's red, read as `terrainfu ground` paints it (`ground.road_edge_distance`: the same
  blur and threshold), so that a corner lies under the painted road. The road is thinned to a skeleton at `--pixels`
  (default 8192, as the ground), its spurs shorter than 40 m pruned and its junctions that lie within 25 m joined, smoothed,
  and moved to midway between its two painted edges.
- Pieces of the skeleton whose nodes lie within 12 units of each other, where the painting or the thinning left a hair's breadth between two roads that
  meet, are joined by a straight edge, so that they are one net; what lies farther apart stays a piece of its own, and is said.
- A corner at the tip of a hook, where the road turns back by more than 110 degrees in a leg of 15 units or less, as where two pieces were joined
  and the road's end stands out past the join, is left out (`drop_hooks`), if the straight that is left lies within the painted road; `aces_lines.py net`
  finds the corners where a road turns back. The corner of a hairpin, where the legs are longer than that, is eased into two 4 units along the legs (two fifths of the shorter leg, where it is under 10 and no less than 5)
  (`ease_hairpins`, named `<name>` and `<name>e`), so that the road turns by about half as much at each, if their straight lies within the painted road.
- Given the `--map`, the corners' heights are the map's baked ground's, the tops of its brushes (`Surface`), and the straights lie within a unit of
  it: the brushes simplify the heightmap by their `--tolerance`, which is up to 6 m on a steep bank, and a road at the heightmap's height lay that much
  under the ground that a vehicle drives on, or over it. `--heightmap-heights` keeps the heightmap's. `check_roads.py --map` checks against the brushes.
- A road is one chain, `r<n>f<k>`, from the edge's first end to its last. A corner is placed at each bend and no more than
  100 units apart, each the farthest along the road that one straight reaches while it lies within 2 units of the
  centre-line and inside the painted road: a straight road is a corner every 100 units. A dead end's last corner is 4 units
  short of the road's tip, which is rounded. The side a country drives on, `"drive": "right"` in the hubs' file, or `"left"`
  as in London, is for the file's head to say: no corner depends on it. Given `--heights`, a corner is also placed wherever
  the ground under the road lies more than 1 unit from the straight line between its neighbours' heights, as on a crest or
  in a dip, for the game takes a vehicle's height from that line and looks for the ground only a little above and below
  it: even ground keeps the wide spacing and a hill takes more corners. `check_roads.py` takes the same `--heights` and
  `--z-range` and tests each straight against the ground.
- The hubs' file lists the places a vehicle goes: `{"drive", "hubs": [{"name", "kind", "at": [x, y], "reach", "optional"}],
  "links": [[a, b], ...], "near", "district"}`, with `//` comment lines. Each hub stands on the nearest road within its
  `reach` (300 units), and the roads kept are the shortest tree between all the hubs, each hub also joined to its `near` (2)
  nearest, and the `links` listed. A hub that no road comes within reach of stops the tool, unless it is `optional`, when it
  is left out and named in the file's head. A hub that no other can reach, because water or no painted road lies between,
  has the roads within `district` (600) of it, by road. `--whole` keeps every road instead.
- Where a road enters water it is cut `--bank` (12 units) short of it, and the crossing is listed in the file's head: no
  map but London's has a bridge, and the ground is carved into the river's bed there. `--fords` keeps the roads that run
  through it, to see what they would reach.
- The game reads the file as a whole, and not through the scenario overlay, which merges what has one name. A junction, a
  node that two or more roads meet at, is one place, `j<n>`: each road that begins there begins with a corner of that name,
  at the node, and each that ends there ends with a `target` of that name. A junction that no road begins at has a corner of
  its name of its own, with no `target`. The corners of one name share an origin, to a tenth, and the game joins them. A
  corner that no `target` leaves, and no other junction's, is a dead end. There is no `reverse` and no second lane: `hub`
  names a hub on its nearest corner, the first of a junction's, and `net` is `road` where it is absent, and `river` and
  `rail` are for nets to come.
- Given `--road-width`, `--road-main-over` and `--main-roads` (as `terrainfu ground` takes them), every corner has a `width`, the
  units that its road is painted: the road's own painted width along most of it says main or side, a road most of which the
  `--main-roads` map lacks is side, and a junction is as wide as the widest road that meets it. A vehicle's lane is a quarter of
  it from the middle (1.5 on a road of 6, 2 on one of 8). Without them no corner has a `width`.
- A vehicle keeps 2 to 2.5 units to the right of the line, and is 1.2 wide beyond that, so: a road is cut `--edge` (10 units)
  inside the terrain's edge, where the sky box's walls stand; and, given `--map` and `--buildings` (as `terrainfu aerodromes`
  takes them), the line is moved from a building that stands within 4 units of it, toward the free side, as far as the
  painted road has room (the line stays 2 units inside its edge, or where the road is narrower no nearer than it was). The
  move is smooth, tapers to nothing at the ends, and takes the corners closer along it so that the straights follow it.
  A building's footprint is the bounding box of its model: where those boxes cover the streets, as the boxes of London's blocks do (more
  than half the routed roads' length lay within one, and 626 stretches were left off), leave `--buildings` off, with the `--map` for the
  heights alone, and the roads keep to the painted middle.
- `--landmarks JSON` gives it the footprints of the landmarks that `blockfu --landmarks` stands, and only those (a box's and a vault's
  rectangle turned with its landmark, a prism's circle about its outer corners). Where a building's footprint is cleared from the roads
  that the hubs keep, a landmark's is cleared from all the painted roads before the hubs' roads are chosen: the line goes round it
  as it goes round a building, and a stretch that goes through one no move clears is left off the graph, so that the hubs' roads
  go by another street, and the net is left in pieces only where no other street joins them.
- `--rails RAILS` takes a railway's `_rails.ent` and leaves off every stretch of road that runs along its bed for 80
  units or more, within the bed's half width and 3 more: in a city whose every street is painted, a railway is a band of red, and a lorry
  would drive it. The road is cut where it enters the bed and where it leaves, as it is cut at the water, and a street that only crosses the bed
  stays, whole, a level crossing (its run along the bed is shorter than 80). It is done before the hubs' roads are chosen, so that they go
  by another street, and the net is left in pieces only where no other street joins them.
- The z of an origin is the ground's, from `--heights` and `--z-range`, a hint: a vehicle follows the ground.
- It prints how many corners and kilometres, the pieces, and the crossings. It exits 1 if a corner is off the painted road
  (the painting's few pinches, where the road is a texel wide, only warn), a straight leaves it or is over 100 units, or a
  `target` names nothing, the corners of a junction stand apart, or a corner has a `reverse` (an old file's). `check_roads.py` reads the file back and does the same without the tool's working,
  and, with the hubs, that each link joins its hubs.

It needs numpy, scipy, scikit-image and Pillow.

### terrainfu bridges

Lists where a map's roads go over its rivers, in a small file that a person may edit, `<map>-bridges.json`, which `bridgefu` makes the
decks from and `terrainfu roadnet --bridges` drives the roads over. A road that crosses water has no ground to drive on, so without a deck
the net is cut at the banks and a map's roads fall into pieces.

```sh
terrainfu bridges cappy-terrain.png cappy-bridges.json --hubs vehicles/cappy.json --size 16224 --road-width 6 8
```

- It runs `roadnet` as the roads are made, and takes of its crossings of water each that is of a **river** (a lake, a pond or flooded land
  is never bridged: the water's shape tells, its mean width over the length of its skeleton and how many widths long it is), of no more than
  `--limit` units of water (210), over which the road keeps straight to within 3 units, and that is on the way of a route between the hubs
  or no more than `--small` wide (40) with the road gone on beyond the far bank. What it leaves cut is reported with the reason, and listed
  in the file's head.
- `--also X Y` (repeatable) bridges the crossing whose water begins within 30 units of that point, as if a hub's route needed it: for a piece of
  road across a river from the net, which `terrainfu aerodromes --cross` or the painting leaves cut at its water.
- Each bridge is its middle, its heading (degrees from east), its length from bank to bank (the water and 8 units beyond it each side,
  sunk into the banks), its width (the road's, 6 or 8) and its `kind`, `road` or `rail`. A railway's bridge is named in the same file by
  whoever lays the rails.
- The deck's heights are the map's: level with the ground at both ends and sloped between, at least 2 units over the water, which the
  map's own brushes tell (`terrainfu/bridges.py`, `levels`). Where the banks stand lower than that, the deck is lifted, and a ramp at a
  grade of 0.08 joins each end to the ground.
- `roadnet --bridges FILE --map MAP` does not cut a road that a bridge covers, and puts corners on the deck: at both ends, as many between
  as the straights of 90 units want, and at the foot of each ramp, at the deck's heights. A net that the water split joins up again.
  A ramp's foot lies on the road that the corners taken out made, as far from the deck's end as the ramp is long, found from the point of that road
  nearest the end, not the corner nearest it; and beyond the end, as the road runs, or else it stays on the deck's own straight, so that no chain
  goes past a deck's end and returns to it.

### terrainfu railnet

Lays a map's railways: a line or two for each team, from the back edge in to a railhead, or parallel to the front, which serve the
front from their side. A line is a short list of points, in `scripts/aces/vehicles/<map>-rails.json`, that an engineer would
give: its first is where it comes in, its last the railhead, and the points between draw the way. The tool finds the flattest line
from the first to the last that stays within the line's `corridor` of the polyline the points draw, and measures it. The rails
itself is painted by `terrainfu ground`, `chart` and `mask` (`--rails`, `terrainfu/rails.py`), from the `_rails.ent` that this writes.

```sh
terrainfu railnet cappy --points vehicles/cappy-rails.json --images build/aces/images --size 16224 --z-range 0 800 \
  --aerodromes scenarios/cappy/_aerodromes.ent --map build/aces/maps/cappy.map --buildings models/mapobjects/buildings/buildings.json \
  --keep-off scenarios/cappy/_guns.ent scenarios/cappy/_nests.ent \
  --chart charts/cappy/chart.jpg --picture cappy-rails.jpg --json cappy-rails.json --ent scenarios/cappy/_rails.ent
```

```json
{ "lines": [
  { "name": "west", "team": 1, "points": [[-7962, 3487], [-6900, 3000], [-4700, 2000], [-3337, 587]], "corridor": 250,
    "band": [1400, 20000], "radius": 300, "edge": 1500 }
] }
```

- `--drawn PNG` takes the lines from what is drawn, the layer `rails` of the map's .xcf as `terrainfu xcf` writes it (`NAME-rails.png`):
  each line of the file is the drawing that starts nearest its first point, within 1,200 units, turned to start there, and the file
  keeps what a drawing cannot say, its `name` and `team`. The rails are the drawing resampled and smoothed no more than a curve needs
  to be no tighter than the line's `radius` (the report says by how much, and how far from the drawing it lies: no more than a few
  units on a gentle line). The search, `corridor`, `band` and `edge` are not used: a drawn line is as drawn, and the report measures it
  (its grades, what it crosses, how near the front, whether it stands in water or on kept-off ground, which are errors) and warns where
  it breaks the rule. A line drawn that no entry of the file is at, and an entry with no drawing, are errors that name them.
  Where there is no drawing, which is a map's first railway, `make rails-<map>` lays it from the points as before and draws it
  as the layer (`terrainfu raillayer`), from which it is read from then on: the search is the way a map's first railway is made, and it is
  not run again, so that it never lays over what the painter has done to the layer.
- `--drawn` also takes the lines as JSON, `{"lines": [[[x, y], ...], ...]}` or a list of them (`//` comments are allowed): a survey's
  lines, which seed a map's first railway as the points file's search does, and which `terrainfu raillayer` then draws in the layer. A
  drawn line lays through a city, where every field is a village: the villages are not forbidden to a drawn line, and the report
  warns, once, how far it stands in one.
- `--check-only ENT --drawn PNG` lays nothing: it reads a `_rails.ent` back against the drawing and exits 1 where the rails lie
  more than 120 units from the drawing, or the drawing from the rails. aces-data's `make check-rails-<map>` runs it.
- The file is JSON with `//` comments. A line has a `name` (the corner names are built on it), a `team`, at least two `points`
  in world units, and optionally a `corridor` (units from the polyline within which the line may move to flatter ground; none
  means the whole map), a `band` (`[near, far]`, units from the front, on the side of its first point; the first point and the
  last must lie within it), a `radius` (the tightest curve, 300 by default; 200 in a valley) and an `edge` (units kept from the
  map's edge, 1500 by default; 0 for none). A line that runs off the map's edge may begin or end there: ground within `edge`
  units of such an end is open, for the line to come in square.
- The router works on a grid of 25 units. A move goes 125 units on one of sixteen headings and turns no more than one heading, so
  that a curve is 300 units across or more; it costs its length times the ground's cost times the grade it climbs, which grows
  steeply beyond a hundredth. The heights are smoothed over 30 units first, as a cutting and an embankment would. Walls: water and
  50 units beside it, the front and 350 beside it, ground steeper than 14 degrees, aerodromes' landing grounds and the lines their
  aircraft take off along, villages (200), buildings (40), guns and nests (100) and 60 units at the edge. A road is crossed
  square and costs a good deal to run along; a wood costs, for a cutting is made through it. Bridges are not laid: a line goes
  round.
- The rule that a line is measured against, `breaks_rule`: its worst grade over any 200 units is 4% at the most and its mean 2%; it
  is 3 km long at least; it stays 1500 units from the front. The report adds how far from the front it lies (between 1500
  and 7000 is where it serves), its tightest curve, what it crosses and how square, and the villages and aerodromes that it passes
  within 700. A line that breaks the rule is a warning, and is still written.
- A line that cannot be laid says how far it got and where, and an end that lies on kept-off ground or outside its band is said:
  `terrainfu railnet` exits 1 for any of them.
- `--picture` draws the lines over the chart, green to 2% a window, yellow to 4%, red above, the grade written along them every
  2.5 km, and the rule's verdict in the head. `--json` writes each line's points, length and grades. `--ent` writes
  `_rails.ent`: one chain of `path_corner` a line, named `<line><k>`, each with `target` the next and the last with none, `net "rail"`,
  z the ground's; a corner is no more than 100 units from the next, and on a curve close enough that a chord lies within a third of a
  unit of its arc (15 to 29 units on a 300-unit curve).
- `--graded` says the heightmap is a graded map's (`terrainfu xcf --grade-rails`, `terrainfu railgrade`): the corners' heights and the grades the rule
  is measured by are read from the heightmap at its own resolution, bilinear, and not from the ground smoothed by 30 units over the 25-unit work
  grid, which fills in a bed 12 across. A line laid along its drawing (`--drawn`) is the drawing's, whatever the ground, so that the rails of a
  graded map is where its earthworks were made, and a second `make rails-<map>` after the grading only gives the corners the graded heights.
- `test_railnet.py` tests the router on a flat ground, a ridge with a saddle, water and an edge, the rule, the corners and the file,
  and a drawn line laid as it is drawn, its curve eased, the pairing of drawings with lines and its errors, and the check.

### terrainfu raillayer

Draws a map's first railway, `scenarios/<map>/_rails.ent`, as a layer of its layered GIMP file named `rails`, over all the others: dark,
two of the terrain map's pixels wide as a road is. From then on that layer is the railway: the painter moves it, `terrainfu xcf` writes it
as `<map>-rails.png`, the woods are cleared from under it, and `terrainfu railnet --drawn` lays the rails along it. `terrainfu railnet`'s
search lays a map's first railway and is not run again after this; the layer is what is kept.
So this seeds the layer once, and stops where the file has a layer of the name already, which is the painter's, unless `--replace` says to
draw it again from `_rails.ent`, which loses what the painter has done to it. `terrainfu xcf` takes a layer into a group by the start of its
name (`forest`, `roads`, `water`, `city`, `front`, `heightmap`), and `rails` starts none of them, so it never goes into the heightmap, the
terrain map, the city or the front. Every other layer is left as it is.

```sh
terrainfu raillayer cappy.xcf cappy.xcf --rails scenarios/cappy/_rails.ent --size 16224 --like build/aces/images/cappy-terrain.png
```

`--like` names an image of the export, whose size the layer takes: the pass stops where the .xcf is another size. GIMP 3 reads and writes
the file, as `terrainfu detail` and `aerodromes` do, each by `xcf.add_layers`, the one pass of GIMP that takes layers out of a file and
lays layers in. `test_terrainfu.py`'s `AddLayersTest` runs it on a small file, and takes two minutes, GIMP's own start being most of that:
it is skipped where GIMP 3 is not installed.

`sceneryfu --rails ENT` (repeatable) takes the buildings off a railway as `--fields` takes them off an aerodrome: from the buildings
drawn, so that every other one stays where it stood, those whose footprint comes within `--rail-margin` (4 units) of the bed, which
is 2.5 units to each side of the line.

### terrainfu railgrade

`terrainfu railgrade HEIGHTMAP RAILS OUT --size UNITS --z-range LOW HIGH [--terrain IMG] [--footprint IMG]` lays a railway's earthworks into a
heightmap, as a railway's navvies did: where the ground climbs more than a train can, it cuts through and banks across, and the rails hold
the rule `terrainfu railnet` measures (4% at worst and 2% on the mean, over 200 m) by the least earth that does it. It works along each line
of `_rails.ent`, and:

- Lays the rails' profile, a linear programme (HiGHS, through SciPy) of a height every 10 m, which stays within `AIM` (97%) of the rule
  by the same windows `railnet` measures, bends no faster than a vertical curve of 3 km radius, so that a train does not kink where its
  grade changes, and strays from the ground by the least that it can. It minimises the deepest cutting or highest bank first, and then, within
  `SLACK` (5%) of that, the earth moved. Each end lies on the ground, so that the line meets the land with no step.
- Lays the bed level across, as wide as `BED` (3.5 units each side of the rails) or a texel of the heightmap, whichever is more, and slopes the
  cutting and bank sides back to the ground at 1 in 1.5. No wall, and no step at either end.
- Meets a road that crosses it, that is red in `--terrain` and runs 40 or less along the rails, on the ground where the rails are within
  half a unit of it, and otherwise brings the road up or down to the rails over a ramp of 6%, and no step.
- Moves only the pixels that it moves by `TOUCHED` (0.1) or more, and `--footprint` is a mask of those, and the ring about them, which the
  woods are cleared from: pixels outside it are bit for bit as the painter made them, so a map that is not graded is not changed.
- Reads the graded heightmap again, as `railnet` does, and stops with an error if a line does not keep the rule, or if the ends are too
  far apart in height for any profile to. `terrainfu xcf --grade-rails` runs the same.

It prints, for each line, the worst and mean grade before and after, the deepest cutting and the highest bank, and where, and the
earth moved. The tests are in `test_railgrade.py`, on made-up ground, and `XcfTest` runs it through `terrainfu xcf`.

`terrainfu brushes --rail-footprint` keeps the graded bed in the brushes: at `--shore` 23 a leaf is wider than the bed, and would lay the bed at the
mean of its corners.

### terrainfu railshift

`terrainfu railshift NAME --lines FILE --images DIR --size UNITS --z-range LOW HIGH [--aerodromes ENT] [--keep-off ENT...] [--reach 60] -o JSON` moves a
railway's lines sideways, as a surveyor would, to where `terrainfu railgrade` has least to do. `terrainfu railnet` finds a line on the ground smoothed over
30 units, and the cuttings and banks come from the relief that is finer than that; this reads the heightmap at its own resolution (`railnet.Ground`'s
`exact`), over images that were made without grading, and writes the lines as points, `{"lines": [[[x, y], ...]]}`, which `railnet --drawn` lays the
rails along and `raillayer` draws, as a surveyed line is (`<map>_RAILS_SURVEY` in aces-data's Makefile).

- Each line is carried by an offset at every station of its own, 10 units apart, at most `--reach` either side, along the line's normal.
- One place at a time, from the line as it is: a swing of the offsets, of a width of 100, 200 or 400 units, either way by 6 to 48, about the stations where
  the profile of least earthwork (`railgrade.profile`) is farthest from the ground, the farthest first; the swing that most lessens the score, which is the
  deepest departure of the profile from the ground and, at 800 square units of earth to the unit, the earth moved, is kept, and so on until none serves.
- `--end-taper UNITS` keeps the ends where they are (a station, a tunnel's mouth): a swing dies away over that length before each. By default the ends move
  with the line, along its normal. `--city PNG` is a mask of the built ground (the city layer, `<name>-city.png`) over `--size`: where a painted band or houses
  stand a line moves no more than `--built-reach` (default 10) from where it was, and the full `--reach` elsewhere.
- Every candidate is eased (`railnet.ease`) so that no curve is tighter than `--radius` (300), and is kept only if it stands on nothing that `railnet`
  keeps lines off that the line did not, in the water or the front or at the edge, and crosses no more roads, nor more obliquely (under 55 degrees), nor
  runs along one for longer.

It says, for each line, the deepest departure, the earth (the departures added, times 10 units), the deepest cutting and the highest bank, before and after.
Its figures are for the line as it writes it, and a profile that begins and ends on the ground, as `railgrade`'s does: a line that begins on a slope, at a
tunnel's mouth, shows a bank there that the rails may not have, since the layer's drawing is traced from a mask and the rails begin a few cells inside it.
`terrainfu xcf --grade-rails` says what the rails laid have.
The tests are in `test_railshift.py`, on made-up ground with a spur across the line and a gap in it.

### terrainfu chart

Paints the chart the game's map draws over, as a hand-drawn trench map of the First World War.

```sh
terrainfu chart cappy-heightmap.png cappy-chart.jpg --size 16224 16224 --z-range 0 800 \
  --terrain cappy-terrain.png --front cappy-front.png --map cappy.map --buildings buildings.json
```

- It draws the cartography only: paper, relief washed in sepia, contours every 10 units and every 50 heavier,
  woods stippled with trees, rivers, roads, buildings, a faint red over the villages (clusters of 30 buildings
  or more, each within 150 units of another, so that no farm along a road is shaded), and a grid of 1000 unit
  squares. It draws no text and no icons: the game draws those live.
- `--front MASK` draws the front (see `terrainfu front`) as the trench maps of 1916 to 1918 did, where `terrainfu
  ground --front` paints it: the front-line trenches along both edges of the mask's core, heavy, in the teeth of
  their fire bays and traverses, larger than life so that they read; the support and communication trenches behind,
  lighter; a row of crosses for the wire in front of each front line; and a wash of churned earth stippled with shell
  holes, thinning out into each team's rear. Woods are cleared from it as `--clear-woods` clears the trees, and those
  that stood there are drawn shattered. Trenches and wire break at rivers, and rivers and roads cross the front. Give
  it the source terrain map, not the one with its woods cleared: the chart clears them itself, and draws what stood.
  Both teams' trenches are in the same black ink, as the chart is the same image for both; the game draws friend and
  foe over it in blue and red. Beyond the front the chart is the chart without it, pixel for pixel.
- `--rails FILE` draws the railway (`terrainfu/rails.py`, the corners of `_rails.ent` or `<map>-rails.png`: white, the rails' middle, two
  terrain-map pixels wide) as a heavy black line with a cross-tie every few pixels, over the roads, as a trench map's railways are.
- The image is `--pixels` square (default 4096) and covers the terrain's whole extent, which is centered on the
  origin, edge to edge, north up: a world position (x, y) is at ((x + size / 2) / size, (size / 2 - y) / size) of it.
- `--grid` sets the grid squares' side in units (default 1000), and `--quality` (default 90) is a JPEG's quality;
  a `.png` output is written as a PNG.
- The same seed (`--seed`) makes the same chart.

It needs numpy, scipy, scikit-image and Pillow.

## sceneryfu

Reads a `.map` (`-i`, or standard input), stands `--buildings` along the roads of a `--terrain` map, and writes it
(`-o`, or standard output), so that it chains through pipes:

```sh
terrainfu brushes heights.png ... \
  | sceneryfu --buildings buildings.json --terrain terrain.png -o buildings.map
```

The ground is found from the map itself. A vertical ray at each point meets the world's brushes,
worldspawn's and func_groups', and the highest top it meets is the ground. A brush whose faces are
all tool textures (`common/`, such as sky, caulk and clip) is not ground. So buildings stand on any
map's brushes, not only `terrainfu brushes`'s, and the ground's extent is that of those brushes.

### Buildings

`--buildings MANIFEST --terrain IMAGE` stands buildings along the roads of a terrain map, as `terrainfu map`
writes one, drawing each from the manifest by its kind:

```sh
sceneryfu --buildings models/mapobjects/buildings/buildings.json --terrain terrain.png \
  --max-slope 15 --margin 50 --seed 6
```

The manifest is a JSON list of entries, or an object holding one as `buildings`. Each gives a `model`,
a `category`, a `footprint` in units, `[x, y]`, and a `height`; the model's front faces `+X`, and its
origin is the middle of its footprint on the ground. The object may give the models' `foundation`, how
far their walls reach below the ground.

- Each building fronts a road at `--setback` (default 4) from its edge, turned to face it, clear of the
  roads, the rivers, the woods and every other building by `--gap` (default 2).
- Villages stand where a road widens into a square, as `terrainfu map`'s villages do, and where roads meet.
  With `--village-spur LENGTH`, a dead end no longer than that, as a lane to a farm or a track to a gun's
  position is, makes no village, where it meets a road or where it widens at its end.
  A real map's roads meet at every crossroads, so `--village X Y`, repeatable, gives the villages' centers instead,
  as its churches stand: given, they are the villages alone, and its squares and crossroads make none.
  Within `--village-radius` (default 220) houses line every road and square but a few: `--village-density`
  (default 0.85) is the share of the frontage built on, and a barn or a shed stands behind
  `--yard-density` (default 0.5) of them.
  One landmark (a church, chapel, mill, chateau, tower or hall) stands in each village, as near its
  center as it fits.
- Between villages, farms and barns stand thinly: `--farm-density` (default 1.5) to a kilometre of each
  side of the road.
- `--weight KIND VILLAGE COUNTRYSIDE` sets how often a kind is drawn in each; by default houses fill the
  villages and farms and barns the countryside. A kind with no weight is never drawn.
- Trees and other models standing where a building goes are cleared, and buildings already in the map
  stand in the way of new ones. `--fields ENT`, repeatable, reads a scenario of the map, and keeps every building off its
  aerodromes' fields and `--field-margin` (default 100) about them: the roads of a real map cross its fields, and
  buildings line roads. Every other building stands where it would without. `--rails ENT` keeps them off a railway's bed and
  `--rail-margin` (default 4) beside it; `--rail-footprint PNG`, a graded railway's earthworks (`NAME-grade.png`, which `terrainfu
  xcf --grade-rails` writes), and `--rail-margin` beyond its pixels: a cutting's slope would bury a house, and a bank
  carry it up, and it says how many it took off. `--max-slope`, `--margin`, `--keep-out`
  and `--seed` apply to them all: the steepest ground to
  stand on, in degrees from level (default 90), how far from the ground's edges and from a point (`X Y R`,
  repeatable) to stand nothing, and the random seed (default 0).
- A building stands on the ground at its middle, but no higher than its `foundation` above the lowest
  ground under it, so that its walls meet the ground all round. Where the ground falls away too far for
  both, and the building would bury its origin more than 0.9 units, it does not stand: quemap finds an
  entity buried a unit deep outside the map.
- Each building stands in a hull, a brush of `common/hull` in worldspawn, which nothing draws, and
  which stops aircraft, bullets, bombs and sight alike. The game's material makes it solid, detail and
  undrawn (aces-data has `textures/common/hull.mat`), so it splits no vis. It is the footprint, turned as the building stands, from the `foundation` below the
  lowest ground under it up to the `height`. Where the footprint takes in more than should be struck,
  such as a windmill's sails, an entry's `hull` gives the box about the model's origin instead:
  `{"x": [x0, x1], "y": [y0, y1], "height": top}`. In the BSP a hull takes six brush sides, or ten if
  it is turned off the axes, for quemap's axial bevels.
- Neighbouring buildings share a hull, the smallest box about theirs, up to the highest of their tops,
  so that a row of houses takes one brush instead of one each. A building gathers its nearest neighbours
  first, while the box stays no longer than `--hull-span` (40), takes in no open ground wider than 6, a
  gap that no aircraft flies through, covers none of the terrain map's roads, and holds tops within 3 of
  each other, and no more than 12 buildings. A building with a `hull` of its own keeps it alone, as does
  every building at `--hull-span 0`. On Verdun, 36,741 buildings stand in 26,119 hulls, 10,622 fewer
  brushes. Hulls spend the brush limit far more than the pk3's size, which the terrain's drawn faces
  fill.

Buildings need numpy, scipy and scikit-image, as the other image tools do.

### Aerodromes

sceneryfu stands none: a map holds no aerodrome of its own, and each scenario lays its fields out where it likes,
most often on the flat ground the map's heightmap is painted with, and stands their hangars (`func_hangar`) and
windsocks itself. A manifest entry of the `aerodrome` kind is passed over, without a word.

## standinfu

Stands each of a map's buildings in a brush of its own shape, in place of the hull of clip that sceneryfu stood it in,
so that the BSP draws the town at any distance: the client game draws a building's model only to
`cg_buildingDistance`. It is the last pass of a map's pipe, after the passes that find the ground:

```sh
terrainfu brushes ... | sceneryfu --buildings buildings.json ... \
  | standinfu --buildings buildings.json --atlas textures/aces/buildings-standin.png -o verdun.map
```

- Each model of the manifest is fitted once, from its `.obj`: one convex brush inside its mesh, its walls 0.25 inside
  the planes of the most wall at ground level, and its roof 0.25 below the mesh's, flat, pitched across X or Y with a
  slope each side, or hipped, whichever holds the most room under the roof, or one of fewer sides that holds nine
  tenths as much.
- Each building of the map is its model's brush, turned and placed as it stands, from below the lowest ground under
  it, as its hull was. The brushes are world brushes: they cast shadows with the terrain, and aircraft strike them.
- Its sides map into `--atlas`, which it writes: a patch of one colour for each model's walls and one for its roof,
  the means of its textures over them, so that one texture draws every stand-in. `--texture` is its name in the map,
  `aces/buildings-standin` by default.
- A ruin has no roof, and is open between its walls, so it is a box in each stretch of wall that it has left, six at most
  (`WALLS`), and of what is left of its floors. A place is wall if the first of the mesh's surfaces above the ground there
  faces up. The boxes keep 0.05 inside the walls and 0.25 below their tops, and stop below any hole in a wall that they
  would be seen through from outside. Aircraft and shots pass between them, and the ground there is drawn, which a hull
  would bury.
- A mill, which stands on its post, keeps a hull of clip of its own.
- `--sheet` draws each model's side and end, its mesh in grey and its stand-in in red, to check the fits by eye.
- `--game` is the directory the manifest's models are in, by default the nearest above the manifest that holds them.

It needs numpy and Pillow.

## blockfu

Stands each street block of a painted city as one solid brush, for a city too large to build house by house, such as
London, which is seen from high above. It takes the place of sceneryfu:

```sh
terrainfu brushes ... | blockfu --terrain london-terrain.png --city london-city.png \
  | standinfu --buildings buildings.json --atlas textures/aces/buildings-standin.png -o london.map
blockfu --paint textures/aces/roofs.jpg
```

- A block is what the city mask holds between the terrain map's roads, rivers and woods. Its brush stands on its convex
  outline, cut in two along its length, and in two again, until each part's outline holds little but the block.
- Its flat top is painted by `--paint` with rows of roofs as they are seen from above, along its longest side, and its
  walls show terracefu's house fronts. Each block stands `--heights` above the highest of its ground.
- The blocks of each square of the town 1500 units wide are a `func_wall`, as terraces are.
- `--bridges` lays a deck wherever a road crosses water, so paint the water under it.
- `--landmarks` takes a JSON list of buildings, each a few convex solids, as `blockfu.py` says at its top, which no
  block stands on.
  A landmark's walls are the bridges' stone, `aces/bridge-stone`, and its roofs the slate band of the terraces' atlas, stretched
  to fill that band and no more, so that no tile of another shows; a bridge's deck (`--bridges`) is the bridges' road above and stone about.
  `terrainfu roadnet --landmarks` keeps the roads off the same buildings.
- `--hide X0 Y0 X1 Y1` does not draw the blocks in a rectangle, which londonfu builds over: aircraft strike them, and
  the chart shows them.
- `--rails RAILS` keeps the blocks off a railway as `--along` does off a road, from a map's `_rails.ent` and not the roads': no block
  stands within 7 units (`terrainfu`'s `rails.KEEP_OFF`, the half width of the Ordnance Survey's bed of 13 across) of any straight
  of its `path_corner` chains. A railway is painted in the terrain map as a street, and rails are not one: the hulls are cut from its
  strips as from a road's, so that nothing is built on the line.
- `--along ROADS` and `--streets WIDTH` stand no block within a lane of a street's middle: `--lane MAIN SIDE` units, 4 and 3
  by default, either side of a main road's (painted 3.5 units or more from its middle to its edge) or a side road's. A block's
  outline is the hull of its pixels, which holds a street that bends round it, so that a lorry drove through a solid, and a pilot
  struck a wall in the street's middle that nothing drew. Each outline is cut from the strips into convex pieces at its height;
  no other block changes. `--along` takes the roads that vehicles drive, a `terrainfu roadnet` file (its straights, as they are),
  and `--streets` the terrain map's painted streets of that half-width or more, from the same centre-lines that roadnet uses.
  Not every painted street: London has 4,100 km of them, and a block is a convex solid, so clearing them all stands four
  hundred thousand where there were twenty-eight thousand, past quemap's `MAX_BSP_PLANES` and a pk3's hundred megabytes.
  Roads first, then the wide streets, until the map's plane and size budget is spent; the narrow streets stay in their blocks.

## bridgefu

Stands each of a map's bridges as a `func_wall` of its own, in the map's pipe, after sceneryfu and before standinfu. It reads
`<map>-bridges.json` (see `terrainfu bridges`) and the map's own ground, and its water, from the worldspawn.

```sh
terrainfu brushes ... | sceneryfu ... | bridgefu --bridges cappy-bridges.json | standinfu ... -o cappy.map
bridgefu --paint textures/aces
```

- A deck is a slab of stone as wide as the road and a parapet of a unit each side, its top level with the ground at both ends and sloped
  between, and a pier on the river bed wherever a span would be longer than 13 units. A lifted deck has a ramp of road at each end. A vehicle
  rests on whatever is solid beneath it, and needs no more.
- A deck that stands `ARCH_FROM` (25) units or more over the ground, anywhere along it, is a viaduct: round arches of about `ARCH_SPAN` (60) between piers of
  `PIER_TOP` (7) that widen to their foot by `PIER_BATTER` (1 in 20), each arch a half circle of `ARCH_CHORDS` strips of stone, side by side, from its
  intrados up to the deck, `CROWN` (2.5) under it; a thicker deck with a cornice and the parapets over them. One arch is over the river, the width of
  the water and `RIVER_MARGIN` or `ARCH_SPAN`, and each side's length is shared in equal arches, so that no bay is a sliver (where less than half an
  arch is left, the river's arch goes on to the end). The ends are blocks of stone in the banks. Its blocks are `STONE_SCALE` (2) times a low bridge's. A
  viaduct is some 180 brushes at 600 long.
- Its top is `aces/bridge-road` and the rest `aces/bridge-stone`, each 4 units across its 1024 pixels, so that a block is a mason's and the
  gravel a road-maker's. `--paint DIR` draws both, with their `_norm` and `_spec` maps and `.mat`s.
  It draws the road again as `bridge-road-autumn`, `-spring` and `-winter`, the same metal under the tone of the painted roads of that
  season (`ROAD_SEASONS`, measured along the roads' middles on the maps' grounds, London's darker streets apart); the game takes them for
  the diffuse and the summer's `_norm` and `_spec` for the rest, so a map's manifest holds the summer texture alone.
- A map that sets `<map>_BRIDGES` in the Makefile has the step; the bridges file is a source, and `make bridges-<map>` writes it.

## londonfu

Builds London house by house, as a list of where each terrace stands, which the aces client game draws by its
`misc_terraces` entity. It runs after blockfu, whose blocks it builds over, and before standinfu:

```sh
terrainfu brushes ... | blockfu ... --hide -9000 -9000 9000 9000 \
  | londonfu --terrain london-terrain.png --city london-city.png --list charts/london/terraces.dat \
      --models models/mapobjects/london \
  | standinfu ... -o london.map
```

- Terraces of two to five houses line the city mask's streets, then grow back to back into its blocks behind their
  yards, with sheds in what ground is left. They are far too many to be brushes: by a trial's square of them, the
  whole city would have held twice the vertexes that a map can (jdolan/quetoo#1356).
- Each is one of eight designs, by its houses and storeys, whose walls and roof are drawn to the entity's distance,
  and whose chimneys, back additions, yard walls and garden to `cg_buildingDistance`. Both wear one texture apiece.
- The list, the models and their textures are written together. `--within` builds one rectangle alone, and `--jobs`
  sets how many of the city's squares are built at once.
- `--rails RAILS` keeps the terraces and the sheds off a railway as blockfu's `--rails` does the blocks: none stands within 7 units (`rails.KEEP_OFF`)
  of a straight of the map's `_rails.ent`, the cells that any part of lies within it taken from the ground the terraces are laid on
  (`Grid.bar_strip`, barred the margin that the grid's own `clear` keeps from a rectangle's edge, `CLEAR_MARGIN`, wider). The list
  of every tile that a railway crosses is made again, and is not the one that was made without it.

## terracefu

Builds a painted city up in terraces: houses joined wall to wall down both sides of its streets, with yards behind, each
terrace one solid brush with a pitched roof, those of each square of the town 500 units wide a `func_wall`, so that the
ground is not cut along every building that meets it. It runs after sceneryfu, whose buildings in the city it takes out, and
before standinfu, which stands the rest:

```sh
terrainfu brushes ... | sceneryfu --buildings buildings.json ... \
  | terracefu --terrain verdun-terrain.png --city verdun-city.png --buildings buildings.json --cobbles --walls --models models/mapobjects/streets/verdun \
      --trees charts/verdun/trees.png \
  | standinfu --buildings buildings.json --atlas textures/aces/buildings-standin.png -o verdun.map
terracefu --paint textures/aces/terraces.jpg
```

- The terrain map and the city mask are read as `brushes`, `ground` and `chart` read such an image: the centres of its
  corner pixels on the terrain's corners (`toolcommon.Extent`).
- The streets are the terrain map's roads inside the city mask. Each straight stretch gets terraces 8 to 10 deep on both
  sides, as near as they fit, none on a road, water, woods, another terrace or a building that stays.
- A landmark in the city (`church`, `chapel`, `hall` and the rest of sceneryfu's `LANDMARKS`) stays, and the terraces
  keep clear of it. `--landmark NAME X Y YAW` stands a building of the manifest where it is asked for.
- `--fields` takes a scenario, whose aerodromes' fields, and `--field-margin` about them, no terrace stands on.
  `--keep-out X Y R` keeps them off anything else that stands in the town, such as a balloon's winch.
- `--cobbles` cobbles the streets, 7 units wide, cut to the ground's facets and just above them, and `--walls` walls
  a back yard in behind each terrace that has room for one, on every side but the house's. Both are written under
  `--models`, a directory under the game data's `models/`, as `misc_model`s, one to a square of the town 500 units
  wide, with their cobbles' material and textures beside them. A square's model that an earlier run wrote there, and
  this one does not, is removed; nothing else in the directory is touched. As brushes, thin ones close over the ground, quemap
  would drop faces of the ground beside them and compile a map several times the size.
- `--trees IMAGE` writes a mask, over the ground's extent, of clumps of trees in the open ground of the city. A
  `misc_vegetation` with `"mask" "charts/<map>/trees"` plants it.
- `--paint` draws their texture, 4096 square over 56 units: fronts of three storeys and of two, backs, a tiled and a
  slated roof and gable ends, with its `_norm` map and both again as `-winter`. Its material is the game data's, with
  `roughness 1` for the normal map.
- `terrainfu ground --gardens` paints the city's open ground as back gardens, with a pavement beside each street.
- Where the painted city takes in the cores of villages too, `terrainfu town city.png town.png --size 18000 18000
  --at X Y` keeps of it the town at X Y alone. Give that mask to `terracefu --city` and `terrainfu mask --city`, and
  to `terrainfu ground --gardens town.png` beside `--city city.png`, so that the villages are left as they are.
- `terrainfu chart` draws each terrace's footprint as a building's. A terraced map gives `terrainfu mask` its city with
  `--city`, or grass grows on the roofs: it grows on anything solid that is drawn.

It needs numpy, Pillow and scikit-image.

## skinfu

Lays a skin on the ground: a strip of one texture along each of a map's lines, as thin models just above the ground's facets. It is
what is wider and finer than the ground's own texture can draw (a railway's sleepers and rails are a texel or less at 8k) and does not
stand out of the ground as a brush would. It runs in the map's pipe after terracefu, whose cobbles it is made of, and before standinfu:

```sh
terrainfu brushes ... | sceneryfu ... | terracefu ... | skinfu.py --lines scenarios/cappy/_rails.ent --roads scenarios/cappy/_roads.ent \
      --models models/mapobjects/rails/cappy | standinfu ... -o cappy.map
skinfu.py --paint models/mapobjects/rails
skinfu.py --lines _rails.ent --roads _roads.ent --map cappy.map --models models/mapobjects/rails/cappy --entities rails.ent
```

- The strip is a quad to each straight of a line, mitred where two straights meet, `--width` across (5.12 m for a railway). It is
  cut along the ground's own facets by `terracefu.clip` over `terracefu.Facets`, so that it lies flat on each, and lies `--lift`
  above them: 0.1 m, with which the ground does not show through at 1.7 km. A crossing's deck lies 0.15 m higher, over the
  cobbles of a street that it crosses. Thin brushes there would take the faces of the ground beside them and compile a map several
  times the size, which is why the skin is models.
- Its texture runs along it: u across, from the strip's left to its right, and v the distance from the line's start in repeats of
  `--span`, so that the pattern turns with each bend and has no seam at a corner. A model is made to each 500 m square of the map, with a
  `misc_model` for it that goes into the piped map, or into `--entities FILE`. The models, the material and the textures are loose
  files, which may be redrawn after a bake; where the strip lies is the ground's, and changes with the bake.
- A road that crosses a line, from `--roads`, takes a stretch of it as long as its width and a metre either side, where the strip is the
  texture's second half: the crossing's rails and boards, and clear but for them, so that the road under shows.
- `--map` reads the ground from a baked .map in a file, brush by brush and only what lies near the lines, so that a skin can be laid
  and looked at without running the map's pipe again; it needs `--entities`, which holds the models' `misc_model`s and writes no map.
- `--paint` draws the railway's texture, 1024 by 256 texels of a centimetre, that tiles along the rails: ballast of stones a few
  centimetres across, with a ragged, alpha-tested edge, sleepers 0.64 m apart and 2.6 m long, rails at the 1.435 m gauge, and on its right
  half a level crossing's; with its normal and specular maps, and all three for winter. It is the same for every map, and is one
  material, `mapobjects/rails/rails`, with `alpha_test`.
- A road to lay would be a line, a width and a material: `Skin(material, width, span, lift, regions)` is all that `lay` and
  `write_models` ask. A second texture is a second `--paint`.

It needs numpy, scipy and Pillow.

## grassfu

Makes what `misc_grass` grows grass from. `pack` makes a model, a material and a texture for each of the
three texture sets of Nobiax's Grass Pack #01 (CC0, opengameart.org/content/grass-pack-01).

```sh
grassfu pack grass-pack-01/ aces-data/target/aces/models/mapobjects/grass
```

- A model is two quads crossed at right angles, `--height` metres tall and as wide (default 0.4), with
  both windings, because the engine culls back faces, and its normals straight up, so that a card is lit
  as the ground is. The pack's normal and specular maps are not used.
- The pack's tufts are dry and yellow, so `pack` makes them light grey, neutral in hue, keeping the alpha.
  `misc_grass` tints each clump by the colour of the ground it stands on, so the grey is what that colour is
  multiplied into: green over a green field, straw over a dry one. The colour of the tufts' edges is spread
  under the transparent pixels so that mipmaps leave no halos. `--brightness` (default 1.1) is the grey the
  opaque pixels average before the top is clipped.
- Each material discards the pixels below an opacity, `--alpha-test` (default 0.4).

It needs numpy, scipy and Pillow.

## mdl2obj, md22obj and md32obj

Convert a Quake MDL, a Quake II MD2 or a Quake III MD3 to a Wavefront OBJ. Each takes one or more inputs
and writes one OBJ with `-o`, or, with `--in-place`, one beside each input; with neither, into the current
directory by the input's name.

- `mdl2obj` has `--material PATH`, a Quetoo texture path to write as the `usemtl`.
- `md22obj` writes the frame `--frame` (default 0).
- `md32obj` converts a single-frame MD3. A multi-frame input requires an explicit, zero-based pose, `--frame`;
  animation is not retained in an OBJ:

```sh
md32obj pickup.md3 --frame 0 -o tris.obj
```

Some Q2PRO packs name their MD3 replacements `tris.md2`. Check the file magic,
not the extension, before choosing `md32obj` versus `md22obj`.

## unpak

Extracts a Quake or Quake II `.pak`, with `unzip`'s options:

```sh
unpak -l pak0.pak              # list its contents
unpak -d out pak0.pak 'maps/*' # extract the members that match, into out/
```

`-l` lists, `-t` tests the archive, `-d DIR` extracts into `DIR`, `-x PATTERN...` excludes members, `-o`
overwrites files and `-n` never does, and `-q` is quiet. The members are patterns; without any, all of them.

## skyfu

Composes a skybox's cubemap cross from six face images, onto a template cross:

```sh
skyfu --template sky/template.jpg --output sky/sky4.jpg \
  --bk bk.png --up up.png --dn dn.png --ft ft.png --lf lf.png --rt rt.png
```

`--quality` (default 95) is the JPEG quality of a `.jpg` output.

`skyfu erase-sun` paints a sky's sun out of its cross, for a game that draws its own sun where it is, as
aces does:

```sh
skyfu erase-sun --input sky/miramar.jpg --output aces/sky/miramar.jpg
```

It finds the sun, the brightest point of the faces once blurred, fits the sky in a ring about it, from
`--radius` (default 0.18 of a face) to twice that, with a smooth surface, and blends that in over the
sun and its glare.

## tintfu

Builds a player skin's tintmaps: an RGBA image the size of its diffuse map, whose alpha masks the region that
takes a player's colour and whose R, G and B shade the shirt, pants and helmet. It needs the same
dependencies as the other image tools, and the stages are subcommands. `--data` (default
`/usr/local/share/quetoo/default`) is the game data root holding `players/`, `--model` the player model and
`--skin` the skin (default `default`).

- `tintfu propose --out DIR` rasterizes the skin's meshes into texture space, segments what they cover into
  regions, and writes a numbered overlay of them for review, one per texture. `--recipe` takes the
  segmentation's parameters from a recipe.
- `tintfu build --recipe RECIPE` reads a recipe, a JSON file that assigns the surfaces and regions to channels,
  writes the `<texture>_tint.png` files, and updates the `.mat` tint defaults so that an untinted player looks
  like the original skin. `--proposals DIR` reuses the label images that `propose --out DIR` wrote,
  `--preview DIR` renders preview strips (`--preview-size`, default 384), `--feather` (default 1) is the alpha's
  blur in pixels, `--pad` (default 4) the pixels past the UV edges, and `--dry-run` renders previews and writes
  nothing to the data root. The recipe's format is in `tintfu.py`'s docstring.
- `tintfu wire --out DIR` draws the UV wireframe of every mesh on a transparent image the size of its diffuse
  map, `<texture>_tris.png`, to use as a layer when a skin is edited by hand. `--obj` takes an OBJ instead of
  `--model`, one image per `usemtl`, at `--size` (default 1024) pixels when its texture is not found.

## normalize_player_scale

`normalize_player_scale.py` (not an installed command) measures a player model's standing bounds, and derives
the uniform scale and translation that fit it to Quetoo's reference player, `qforcer`:

```sh
python3 src/tools/normalize_player_scale.py players/bloodseeker players/ranger
```

`--reference DIR` names another reference model (default `qforcer`, beside the first model's `players/`).
It only reports, unless `--write` updates the `world` and `link` blocks of each `model.cfg`, and then not where
the scale is within `--epsilon` (default 0.02) of 1 and the translation within a unit.

## symbolicate-dmp

Symbolicates a Windows crash dump, or a `.zip` that holds one:

```sh
symbolicate-dmp crash.dmp [--pdb quetoo.pdb]
```

Without `--pdb` it downloads the matching release's symbols with the `gh` CLI, which must be authenticated. It
also needs `llvm-pdbutil` and `cstool` (capstone).

## aofu

Finds how much of the light from all about reaches each vertex of an OBJ, past the rest of the model, and writes it as the
vertex's color, a grey, `v x y z r g b`. The renderer keeps that much of the ambient light from the model, as the Ambient
occlusion setting (`r_ambientOcclusion`) has it, and no other light. A model with no colors is lit as if it stood in the
open. **Bake a model last**, once its shape and its materials are done, and again after any change to either.

```sh
aofu.py target/default/models/weapons/*/tris.obj
```

- Each model is written over, and casts on itself alone. `--together` bakes those given as parts of one, which cast on each
  other, and `--with` names a model that casts on them and is not written. They must share their axes.
- `-o DIR` writes there instead, each model by its name, or, where two share one, as the weapons' `tris.obj` do, under
  its own directory's name: `DIR/shotgun/tris.obj`.
- Glass, a material whose `surface` is a `blend_`, casts nothing. An `alpha_test` one casts where its picture is solid.
- Bounced light reaches everywhere: no vertex is darker than `BOUNCED`, 33%, or an open cockpit's gauges could not be read.
- The shade is by vertex, so a large flat face with no vertex near a corner shows none there.

## jxlfu

Converts each texture beneath a directory to JPEG-XL, beneath another.

```sh
jxlfu.py target/default/textures/quake ~/jxl/textures/quake
```

- A JPEG of data, as below, is repacked, and can be turned back into the same file, byte for byte. Each is, to check.
  The game turns it back as well, and decodes that, so the image is the same, pixel for pixel.
- A JPEG diffusemap or specularmap is repacked without what that needs, which loads much faster. Its pixels are a fraction
  of a step of 255 from the JPEG's, on average. One that would be more than a step away is kept as data is.
- A normalmap, a heightmap, a tintmap and a detail map come back pixel for pixel, height and all. Each is decoded and
  compared as it is made, and no option makes one lossy. They are known by suffix, and by the `.mat` files beneath the
  directory or beneath `--materials DIR`.
- Any other diffusemap or specularmap loses about as much color as the BC7 that the game draws it from. Its alpha is exact.
- The directory converted is not changed. Keep it: it holds the masters. The engine loads a `.png`, a `.jpg` or a `.tga`
  before a `.jxl` of the same name, so the `.jxl` files must go where the others are not.
- Only the textures of materials are converted, in `textures`, `models` and `players`. The game saves those as BC7 when they first load, and reads no more than that
  afterwards. It saves no sprite, sky, decal or picture, so one of those costs its decoding at every load, and a JPEG-XL
  takes longer than a PNG or a JPEG. `--all` converts them too.
- `--trenchbroom` converts `*_norm` and `*_spec` alone, for Quetoo's data. TrenchBroom can't read a `.jxl`, and mappers load
  their textures from the game's own directory, so what it may show stays as it is. Its `GameConfig.cfg` excludes those two suffixes.
- `--dry-run` makes each file, to check and measure it, and keeps none.
- It lists the maps to package again. A map's manifest names its textures with their extensions, and a client asks its
  server at every load for one that it does not have. `check_manifests.py GAME [BASE ...]` names each map whose manifest
  lists a file that is gone, and fails if there is one.

It needs `cjxl` and `djxl`, from Homebrew's `jpeg-xl` or a distribution's `libjxl-tools`.

## objfu

Preview a static OBJ and edit its `model.cfg` in a companion text window:

```sh
objfu models/weapons/quake2_chaingun/tris.obj --config world
objfu models/weapons/quake2_chaingun/tris.obj --config link
objfu models/weapons/quake2_chaingun/tris.obj --config view
objfu 'weapons/quake2_*' --config muzzle
```

`model.cfg` uses flat entity-style blocks. The `type` pair comes first; transforms
are applied in their written order. Omitted placement blocks mean identity.

```text
{
  "type" "world"
  "scale" "0.8"
}
{
  "type" "link"
  "translate" "4 0 -12"
  "scale" "0.65"
}
{
  "type" "view"
  "translate" "9 -6 -32"
  "scale" "0.9"
}
{
  "type" "muzzle"
  "origin" "24 0 20"
}
```

The muzzle is one point in untransformed model space, shared by all placements.
Legacy `world.cfg`, `link.cfg` and `view.cfg` files are no longer loaded.
The text editor shows the complete file; the selected mode controls the preview.

Models may be named by OBJ path, by model directory, or by a quoted glob,
which is matched against model directories under each data root's `models/`:

```sh
objfu '*quake2*' --config world
objfu 'ammo/quake2_*' armor/quake2_body --config world
objfu 'weapons/quake2_*' --config view
```

- `world`: floor at Z=0, a 16-unit grid and a standing Enforcer for scale.
  The item's origin sits 16 units above the floor, where the game rests it, and
  its collision box (`ITEM_BOUNDS` in `g_item.c`) and axes are drawn there.
  **Rest on floor** prepends a translation that seats the transformed mesh's
  bottom within half a unit of the floor without changing its rotation or scale.
  Several models may be edited together in world mode, to compare them with
  each other. Each is placed in a grid with its own collision box, axes and
  label. Click a model, press Tab / Shift+Tab, or use the editor's selector to
  choose which configuration the editor holds. Unsaved edits are kept per file,
  and **Save all** writes every edited file.
  B cycles the boxes between the collision box, each model's transformed
  bounds, and off. The preview window is resizable in every mode.
  Generated translations and muzzle positions default to integers; hand-edited
  integer and floating-point values are both supported.
- `muzzle`: shows the untransformed model with a free-fly camera and its muzzle
  marker. Edit the muzzle block's `origin`, moving to inspect its placement on
  the barrel from different directions. Tab / PgDn and Shift+Tab / PgUp cycle
  through a batch. Placement transforms do not affect this preview.
- `link`: attaches the mesh to the standing Enforcer's `tag_weapon`, through
  its legs/torso tag hierarchy.
- `view`: fixed first-person camera looking down +X, with the model facing
  away according to its configuration. `--hand right|left|center` selects the
  engine's handed offset (default right); `--fov` matches `cg_fov`'s horizontal
  FOV at 16:9 (default 110). There is no weapon bob or recoil.
  Several models may be given to `link` and `view` as well. They are shown one
  at a time: Tab / PgDn selects the next, Shift+Tab / PgUp the previous, and the
  editor's selector also chooses. In `view`, the mouse wheel also cycles: down
  for the next, up for the previous. Unsaved edits are kept per file, and
  **Save all** writes every edited file.
  The view configuration's Y translation is retained for right hand, negated
  for left hand, and zeroed for center hand, matching the engine.
  A translucent cyan silhouette averages the screen coverage of the existing
  Quetoo weapons; brighter regions are shared by more weapons. It is rebuilt
  from their current meshes and `model.cfg` view blocks on each launch, excludes Quake
  and Quake2 models and the selected model, and follows the selected FOV
  and hand. Press **G** in the preview to hide/show it. No reference assets or
  configurations are modified.

Text edits update the preview immediately; **Save** writes the selected model's
complete `model.cfg`. **Reload** reads external edits. Invalid text is
reported, retains the last valid preview, and cannot be saved. Closing either
window prompts before discarding unsaved edits; externally changed files require
confirmation before overwriting.

Transforms follow the engine's file order, including XYZ-axis `rotate` (not
player pitch/yaw/roll), quoted or unquoted vectors, and transformed `muzzle`.
WASD flies the camera at 240 units/second; hold the right mouse button to look around. Shift moves
four times faster, and the scroll wheel adjusts movement speed down to 1 unit/second. Left-click still
selects models. The view-mode placement camera stays fixed. T toggles
the text overlays in every mode; configuration errors remain visible.
Escape deselects the preview and releases mouse-look without closing either
window; click a model or cycle the selection to select again. The config editor
retains its open document and unsaved edits. Close the window to quit.
`--player` selects another normalized player directory (default
`players/enforcer`, `default.skin`); `-p` supplies data roots. Previews are unlit diffuse textures, not the game's
PBR renderer.

Without `--config`, the same free-fly controls apply:
arrows adjust muzzle X/Y, Q/E adjust Z, Shift increases the step, R resets, and Ctrl+S (Cmd+S on macOS) writes
the shared muzzle block to `model.cfg`, preserving placement blocks.

## md3fu

Plays back a player model's `legs -> torso -> head` tag hierarchy for a single
named `animation.cfg` sequence. No lighting (flat-shaded or unlit-textured).
Useful for checking whether an animation is baked smoothly into the `.md3`
frames themselves, independent of the game engine's interpolation and
playback logic, and for comparing raw per-frame data against interpolated
playback (which is what Quetoo actually renders).

```sh
md3fu ~/Coding/quetoo-data/target/default/players/gork --anim BOTH_DEATH1
```

- `-l` / `--list`: print the animations parsed from `animation.cfg` and exit
- `-a` / `--anim NAME`: animation to play (default `BOTH_DEATH1`)
- `-s` / `--skin NAME`: `.skin` file to texture the model with (default
  `default`)
- `--no-skin`: start untextured, with flat per-part colors
- `--no-interpolate`: start snapped to whole frames instead of blending
  toward the next one

Animations always loop; there's no "stop at the end" mode -- pause instead.

In-viewer controls:

- drag the left mouse button to orbit, scroll to zoom
- `space`: pause/resume
- `←` / `→`: step one frame back/forward (also pauses; prints the frame
  number to the console)
- `tab` / `shift+tab`: switch to the next/previous animation
- `l`: toggle frame interpolation on/off
- `t`: toggle textures on/off (if a `.skin` was found)
- `w`: toggle wireframe
- `Esc`: quit

## playerfu

Quetoo trims a lot of the mess out of Quake III's player model "spec": one
`.skin` file per variant (not one per body part), lowercase extensionless
texture paths under `players/<name>/`, no nested subfolders. Old
community-made Q3 player models rarely follow any of that. `playerfu`
normalizes a raw model archive -- typically one of the `q3mdl-*.zip` dumps
still floating around the internet -- into Quetoo's layout so it can be
loaded by `md3fu` or dropped straight into `quetoo-data`.

```sh
playerfu ~/Downloads/q3mdl-bloodseeker.zip -o /tmp/normalized
```

- `-o` / `--output DIR`: where to write `players/<name>/` (default: current
  directory)
- `--search-path DIR`: an already-extracted/normalized tree to additionally
  search when a `.skin` file references a texture from a *different* model
  (some packs genuinely borrow art across models -- and across zips). Can be
  given more than once.
- `--keep-scratch`: don't delete the temporary extraction directory

It handles, per input archive:

- one or more levels of nested `.pk3`/`.zip` (skipping obvious `bot-`/`snd-`
  prefixed companion archives that aren't the model itself)
- more than one model per archive (each gets its own `players/<name>/`)
- mixed-case file and directory names, normalized to lowercase on output
- merging separate `lower_*.skin` / `upper_*.skin` / `head_*.skin` files into
  a single `<variant>.skin`, falling back to that part's `default` skin when
  a variant doesn't override it
- resolving each texture reference case-insensitively, honoring an explicit
  `models/players/<other-model>/...` reference (in the same archive, or via
  `--search-path`) rather than guessing from a same-named file that happens
  to live anywhere else
- disambiguating two *different* source textures that would otherwise
  flatten to the same output filename (renaming the second by prefixing its
  source model's name)
- copying each variant's menu-selection icon (vanilla Q3's `icon_<variant>.*`)
  to Quetoo's `<variant>_i.<ext>` convention, falling back to `icon_default.*`
  the same way a variant falls back to the default skin

References it can't resolve -- a typo'd path, a texture the original archive
never actually shipped, an animated-shader name that isn't a real file, or a
vanilla Quake III engine builtin like `textures/common/nodraw` -- are printed
as warnings rather than silently dropped or guessed at; the resulting
`.skin` simply omits that surface.

## verify-projects

Each game and client game module is described three times - in its `Makefile.am`,
in the MSVS project and property sheet, and in the Xcode project - and a local
build on macOS or Linux only exercises the first. This compares all three:

```sh
python3 src/tools/verify_projects.py --verbose
```

`--root DIR` verifies another checkout than the one that holds the script.

It reports a source present in one system and missing from another, a module
building a sibling's manifest, duplicate entries, feature defines that disagree
between a module's three descriptions, and a file in `src/{game,cgame}/common`
that no project references. None of those fail a local build, and the middle two
present at runtime as a network fault or as the wrong game modes in a menu.

It needs no dependencies beyond the standard library, so it runs without the
virtual environment the other tools want.

## matfu

Tool for authoring per-pixel material assets used by Quetoo:
diffuse + normalmap (with packed heightmap in the alpha channel) + specular.

The main entry point is a Tkinter GUI that lets you preview and tweak each
processing stage interactively. The same pipeline is also exposed as a
headless CLI driven by a preset file saved from the GUI.

### Setup

Use the shared setup section at the top of this document.

### Asset naming

Assets live next to each other and share a base name:

```
diffuse.jpg          diffuse texture (sRGB)
diffuse_norm.png     RGB = tangent-space normal, A = heightmap
diffuse_spec.jpg     specular intensity
```

JPG/PNG/TGA are all accepted on input.

### Normalmap convention

Quetoo's renderer expects **DirectX-convention** normalmaps (G channel
points image-down). This is determined by how `Winding_Tangents`
(`src/common/winding.c`) builds the bitangent (`∂P/∂T`) combined
with Quake's V-down texture coordinates.

The GUI's `Source convention` radio (DirectX / OpenGL) tells the tool how
to interpret the file you loaded. Internally everything is processed in
the engine's DirectX convention: the loaded map is converted to it, the
generators make it, and the Frankot-Chellappa heightmap integration reads
it (its `q` is `-G/B`, dh/drow), so the output is saved as it stands.
Generating a normalmap sets the radio to DirectX, since that is what the
generated map is.

### GUI

```bash
matfu
# or (direct module path):
python3 src/tools/matfu.py
```

Browse to a texture directory; thumbnails of every diffuse base appear in
a grid. Clicking one opens the editor with sliders for normal smoothing,
heightmap integration, specular generation, etc. Save writes
`*_norm.png` and `*_spec.jpg` next to the diffuse.

Presets can be saved to a JSON file and reused in batch mode or shared
between texture sets.

### Batch / CLI

```bash
matfu batch \
    --preset path/to/preset.json \
    --directory ~/Coding/quetoo-data/target/default/textures/quake \
    --save normal,height,spec

# Or process specific files:
matfu batch \
    --preset preset.json \
    --files texture1_d.jpg texture2_norm.png

# Preview without writing:
matfu batch \
    --preset preset.json -d /textures --dry-run
```

`--save` controls which outputs to write (any combination of
`diffuse`, `normal`, `height`, `spec`). `--filter SUBSTR` restricts processing to
bases whose name contains `SUBSTR`.

By default batch mode reprocesses each existing `*_norm.png`. With
`--from-diffuse` it instead generates the normalmap from the diffuse with
the preset's normal strength and frequency settings, exactly as the GUI's
Generate from diffuse followed by Save, so a preset can regenerate a set
of normalmaps without compounding:

```bash
matfu batch --preset preset.json --from-diffuse --save normal \
    --files models/weapons/quake2_*/*_norm.png
```

### A model's estimates

matfu's own arithmetic can't tell metal from paint, nor a painted shadow from
a dark material. A trained model can estimate both, and `--estimates DIR`
gives the batch its estimates as files, in a folder that mirrors the
textures': for `textures/quake2/crate.jpg`, `DIR/quake2/crate.albedo.png`
(unlit color), `crate.metal.png`, `crate.rough.png` (grey, white is metal and
rough) and `crate.normal.png` (the engine's convention). Any may be missing.

```bash
matfu batch --preset textures/quake2/.mat-fu.json -d textures/quake2 \
    --estimates ~/estimates --originals ~/originals \
    --save diffuse,normal,height,spec --replace
```

With estimates:

- `diffuse` writes `<base>.png`, the diffusemap with the painted light
  divided out, at its own average color. `d_low` and `d_high` say how much of
  the broad and of the fine light goes, split at `d_cutoff`; `d_high` is 0
  unless a texture needs it, as seams and painted lines are fine too.
- `spec` writes `<base>_spec.png`: rgb is the reflectance at normal incidence
  (0.04 where it is not metal, `s_metal_reflectance` in the diffusemap's hue
  where it is), and alpha is gloss, from the roughness. The renderer's
  exponent is `(1 + specularity * gloss)^4`.
- `normal` starts from the estimate, and the heightmap is integrated from it.

`--originals DIR` mirrors the textures' too, and holds the diffusemaps to
read, so that a pass never reads what an earlier one wrote. `--replace`
removes a written map's sibling in another format.

What was chosen for one texture goes in the preset, over the folder's
parameters, so that the whole set can be made again:

```json
{ "params": { "s_cavity_strength": 0.5 },
  "textures": { "crate": { "s_metal_gain": 0.0 } } }
```

### A material for each texture

A folder's preset may name what each texture is made of, by eye, and say once
what that means for the folder:

```json
{ "params": { "d_gain": 8.0, "s_tint": 0.8 },
  "materials": { "steel": { "s_metal": 0.4, "specularity_mean": 3.5 },
                 "stone": { "specularity_mean": 3.0 } },
  "textures": { "crate": { "material": "steel" },
                "floor1": { "material": "stone", "s_reflect": 0.25 } } }
```

A texture's parameters are the folder's `params`, then its material's in
`materials`, then its own. The material names are matfu's classes (`steel`,
`metal`, `copper`, `rust`, `paint`, `concrete`, `stone`, `wood`, `earth`), each
with its albedo, and `materials` holds the folder's own version of a class.

- `d_gain` brightens a set that was painted too dark, in linear light, toward
  its material's albedo, and no further than brings a texture's brightest
  fiftieth to `d_peak` (0.8). `d_glow_above` leaves texels brighter than it
  alone: they are lamps.
- `s_tint` (0 to 1) gives what is not metal a reflectance in the diffusemap's
  hue, at the same luminance, as the old specularmaps did. 0 is a white
  highlight.
- `s_reflect` scales all that a texture reflects. A floor or a ceiling is
  seen at a shallow angle with a lamp beyond it, where a highlight is at its
  strongest; 0.25 cools one, and 0.5 a wall that clips under a lamp.
- `specularity_mean` writes the material's `specularity` as this value over
  the specularmap's mean gloss, so that textures of one class have highlights
  of one sharpness whatever their maps. For a texture that borrows another's
  specularmap, the mean is the borrowed map's. A texture's own `specularity`
  is written as it is.
- `own_maps: true` ends a texture's borrowing: it gets a normalmap and a
  specularmap by its own name, and its material's `normalmap` and
  `specularmap` lines go. With `n_source: "estimate"` the normalmap is the
  model's; `"keep"` leaves a texture's normalmap as it is.

A folder's batch is run twice after a change to gloss: a borrower reads the
specularmap that the first run wrote. A diffusemap with an alpha channel stays
a PNG and keeps it.
