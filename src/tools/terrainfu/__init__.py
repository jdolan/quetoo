"""Make a map's terrain, from the heightmap to the ground the aircraft fly over, one subcommand a step.

  xcf         makes a map's heightmap, terrain map, city mask and front's mask from the layers of one GIMP file
  pack        packs a map's heightmap, terrain map, city mask and front's mask into the layers of one GIMP file, for xcf
  detail      paints a map's hedgerows, roadside and riverside trees, copses and orchards into its GIMP file, as layers
  heights     makes a heightmap from fractal noise
  dem         makes a heightmap from an elevation model, a survey's GeoTIFF or ASCII grid, cut to the map's square
  landcover   makes the share of a land cover class (woods) over a square, from a land cover model's GeoTIFFs, as `dem` cuts heights
  map         makes the terrain map, of roads (R), woods (G) and rivers (B), from the heightmap
  roads       adds villages and roads to a terrain map, where they are asked for, keeping what it holds
  streets     redraws a terrain map's painted roads at one width, and cuts lanes through a city's large blocks
  grade       grades the heightmap along the terrain map's rivers, so that their water lies just below their banks
  town        keeps of a city mask only its towns, at the points given, and not its villages
  brushes     makes the terrain's brushes, worldspawn and sky box from the heightmap
  ring-heights makes the heights of the land beyond a map's edge, the ring, over the whole world square
  ring-world  makes the world's heightmap and terrain map, for ground to paint the ring from
  ring        stands that land as coarse brushes of its own, beyond the map's, and the sky box about it
  treeline    makes the mask of a belt of trees that straddles a map's edge, over the seam between its ground and its ring's
  ground      paints the ground's texture, and its normal and specular maps, from the heightmap and terrain map
  tiles       paints the ground's pictures in tiles, with the detail map and the borders' lines: what acemap runs, `terrainfu tiles -- ground ARGS -- ground ARGS`
  front       draws no man's land's mask, from a few points, for `ground`, `mask` and `chart --front`, and the woods
  roadnet     writes a map's roads between its hubs as path_corner chains for the vehicles that drive on them
  bridges     finds where those roads go over rivers, and lists the decks that carry them, for bridgefu and roadnet
  railnet     lays a railway for each team across a map, by the flattest way between points chosen by hand, as path_corner chains
  raillayer   draws a map's first railway as the layer `rails` of its layered GIMP file, which the painter owns from then on
  railgrade   grades the heightmap along a railway's rails, by the least cutting and banking that holds the rule, a bed level across
  railshift   moves a railway's lines sideways, a few tens of units, to where their earthworks are least
  aerodromes  lays a road from each aerodrome to the nearest road, as a layer of the map's layered GIMP file
  mask        makes the density mask of the fields, which misc_grass grows grass by, from the terrain map
  teams       makes the grid of which team holds the ground at each place, from the front's mask and the aerodromes
  chart       paints the in-game map's chart, a hand-drawn trench map of the terrain, from the heightmap, terrain map and buildings,
              and the front, from its mask

Each subcommand is a module of this package, imported only when it runs, so that `heights` and `brushes`
need no numpy, unless `brushes` is given `--water`. `terrainfu SUBCOMMAND --help` says what its options are.
"""

import argparse
import importlib
import sys

# the subcommands, in the order a map is made: each one's module and what it makes
COMMANDS = {
  "xcf": ("xcf", "Make a map's heightmap, terrain map, city mask and front mask from the layers of its GIMP .xcf."),
  "pack": ("pack", "Pack a map's heightmap, terrain map, city mask and front mask into the layers of one GIMP .xcf, as "
                   "`terrainfu xcf` reads them."),
  "detail": ("detail", "Paint a map's hedgerows, lines of trees along its roads and rivers, copses and orchards into its "
                       "GIMP .xcf, as layers of the woods of their own."),
  "heights": ("heights", "Generate a 16 bit grayscale heightmap from fractal noise, for `terrainfu brushes`."),
  "dem": ("dem", "Make a heightmap from an elevation model, cut to the map's square, from a survey's GeoTIFF or ASCII grid."),
  "landcover": ("landcover", "Cut the share of a land cover class, woods, over a square from a land cover model's GeoTIFFs, on the pixels that `dem` cuts."),
  "map": ("terrainmap","Make a terrain map for a heightmap: an RGB overlay of roads (R), woods (G) and rivers (B)."),
  "roads": ("roads", "Add villages and roads to a terrain map, where they are asked for, keeping its rivers, woods and roads."),
  "streets": ("streets", "Redraw a terrain map's painted roads at one width, and cut lanes through its city's large blocks."),
  "grade": ("grade", "Grade a heightmap along its terrain map's rivers, cutting valleys through rises and filling dips, so "
                     "that their water lies just below their banks."),
  "town": ("town", "Keep of a city mask only its towns, at the points given, and not its villages."),
  "brushes": ("brushes", "Build terrain from a grayscale heightmap as integer-exact Valve 220 brushwork, centered "
                         "on the origin, and optionally enclose it in a box of sky."),
  "ring-heights": ("ringheights", "Make the heights of the land beyond a map's edge, the ring, over the whole world square."),
  "ring-world": ("ringworld", "Make the heightmap and terrain map of the whole world square, for `terrainfu ground` to paint a map's ring from."),
  "ring": ("ring", "Stand the land beyond a map's edge as coarse brushes with a texture of their own, a stage of the map's pipe, and "
                   "a sky box about the world."),
  "treeline": ("treeline", "Make the mask of a belt of trees that straddles a map's edge, over the seam between its ground and its ring's."),
  "ground": ("ground", "Paint the ground of a whole terrain into one texture, from its heightmap and terrain map."),
  "front": ("front", "Draw the mask of no man's land, a band of cratered, trench-cut ground, from a few points."),
  "roadnet": ("roadnet", "Write the roads between a map's hubs as chains of path_corner, one a road, for its vehicles."),
  "bridges": ("bridges", "List the decks that carry a map's roads over its rivers, for `bridgefu` to make and `roadnet` to drive over."),
  "railnet": ("railnet", "Lay a railway for each team across a map, the flattest way between points chosen by hand, as the "
                         "path_corner chains its trains follow."),
  "raillayer": ("raillayer", "Draw a map's first railway, its `_rails.ent`, as the layer `rails` of its .xcf, which the painter owns from then on."),
  "railgrade": ("railgrade", "Grade a heightmap along a railway's rails, cutting through rises and banking across dips by the least that holds "
                             "the rule, the bed level across and the slopes 1 in 1.5."),
  "railshift": ("railshift", "Move a railway's lines sideways, a few tens of units, to where the earthworks that grade them are least."),
  "aerodromes": ("aerodromes", "Lay a road from each aerodrome's hangars to the nearest road, as a layer of a map's .xcf."),
  "mask": ("mask", "Make a density mask of the fields from a terrain map."),
  "teams": ("teams", "Make the grid of which team holds the ground at each place, from the front's mask and the teams' "
                     "aerodromes."),
  "chart": ("chart", "Paint the terrain as a hand-drawn trench map, for the game's map, from its heightmap, terrain map and "
                     "buildings, and its front from the front's mask."),
}


# `tiles` is no module's `run` here: it cuts its own arguments at each `--`, so `main` hands it over before the parser, and `usage` names it
TILES = "Paint the ground's pictures in tiles, with the detail map and the borders' lines, as acemap runs them: `terrainfu tiles --tile N -- ground ARGS -- ground ARGS`."


def usage() -> str:
  names = [*COMMANDS, "tiles"]
  width = max(len(name) for name in names) + 2
  lines = ["usage: terrainfu SUBCOMMAND [OPTIONS]", "", "subcommands:"]
  for name, (_, summary) in COMMANDS.items():
    lines.append(f"  {name:<{width}}{summary}")
  lines.append(f"  {'tiles':<{width}}{TILES}")
  return "\n".join(lines)


def main(argv=None) -> int:
  argv = sys.argv[1:] if argv is None else argv
  if not argv:
    print(usage(), file=sys.stderr)
    return 2
  if argv[0] in ("-h", "--help"):
    print(usage())
    return 0
  if argv[0] == "tiles":
    # the grounds in tiles, a program of its own: it cuts its own arguments at each `--`
    from . import tiled
    return tiled.main(argv[1:])
  if argv[0] not in COMMANDS:
    print(f"terrainfu: unknown subcommand {argv[0]!r}, one of {', '.join([*COMMANDS, 'tiles'])}", file=sys.stderr)
    return 2

  name, (module, summary) = argv[0], COMMANDS[argv[0]]
  module = importlib.import_module(f"{__name__}.{module}")
  parser = argparse.ArgumentParser(prog=f"terrainfu {name}", description=summary,
                                   epilog=getattr(module, "EPILOG", None))
  module.add_arguments(parser)
  return module.run(parser.parse_args(argv[1:]))
