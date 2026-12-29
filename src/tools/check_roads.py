#!/usr/bin/env python3
"""
check_roads.py - check a map's roads, as `terrainfu roadnet` writes them, against its painted roads

A map's `scenarios/<map>/_roads.ent` is the chains of `path_corner` that its vehicles drive, one a road. This reads the file
back, without the tool's own working, and the terrain map that the roads were read from, and says whether each corner lies on
the painted road, each straight between two corners lies inside it and none is longer than 100 units, every `target` names a
corner of the file, the corners of a junction's name stand in one place, no corner has a `reverse` (an old file's), and what
the chains make: how many corners and kilometres of road, how many pieces, and which hubs are in each. With the hubs' file,
whether each linked pair of hubs is joined by roads.

Usage:
    check_roads.py ROADS.ent TERRAIN.png --size UNITS [--pixels N] [--hubs HUBS.json] [--heights IMAGE --z-range LOW HIGH]

for example, from aces-data's `src/aces/maps`:

    check_roads.py ../../../target/aces/scenarios/cappy/_roads.ent ../../../build/aces/images/cappy-terrain.png --size 16224 \
      --hubs ../../../scripts/aces/vehicles/cappy.json

With the heightmap, and the heights its black and white stand for, whether each straight lies within a unit of the ground.

It exits 1 if it finds an error, and 0 with warnings, and needs numpy, scipy, scikit-image and Pillow.
"""

import argparse
import re
import sys

import mapfile
from terrainfu import roadnet
from toolcommon import load_gray, load_rgb


def check(roads_path, terrain_path, size, pixels=8192, hubs_path=None, out=sys.stderr, heights_path=None, z_range=(0.0, 0.0), map_path=None):
  """Checks the roads file against the terrain map, prints what it finds, and returns the number of errors."""
  import numpy as np
  try:
    with open(roads_path, encoding="utf-8") as f:
      entities = mapfile.parse_map(f.read())
    corners = roadnet.parse_corners(entities)
    others = sorted({e.classname for e in entities if e.classname != "path_corner"})
    spec = roadnet.read_spec(hubs_path) if hubs_path else None
    terrain = load_rgb(terrain_path, roadnet.RoadnetError, "terrain map", np.float32)
    fields = roadnet.read_distances(terrain, size, pixels)
    ground = roadnet.Heights(load_gray(heights_path, roadnet.RoadnetError, "heightmap"), tuple(z_range), size) if heights_path else None
    if map_path:
      import sceneryfu
      ground = roadnet.Surface(sceneryfu.Ground(mapfile.read_map(map_path)), ground)
  except (OSError, mapfile.MapError, roadnet.RoadnetError) as e:
    print(f"check_roads: {e}", file=out)
    return 1
  report = roadnet.verify(corners, fields, hubs=[h.name for h in spec["hubs"] if h.optional is False] if spec else None,
                          links=spec["links"] if spec else (), ground=ground,
                          decks={c.name for c in corners if re.fullmatch(r"b\d+[a-z]\d*", c.name)})
  print(f"{roads_path}: " + "\n  ".join(roadnet.describe(report)), file=out)
  if others:
    report.warnings.append(f"the file holds entities that are no path_corner: {', '.join(others)}")
  for w in report.warnings:
    print(f"  warning: {w}", file=out)
  for e in report.errors:
    print(f"  ERROR: {e}", file=out)
  return len(report.errors)


def main(argv=None):
  p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
  p.add_argument("roads", help="the roads file, a map's scenarios/<map>/_roads.ent")
  p.add_argument("terrain", help="the terrain map that the roads were read from")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--pixels", type=int, default=8192, help="the texels the roads were read at (default 8192)")
  p.add_argument("--hubs", metavar="JSON", help="the map's hubs file, to check that each link joins its two hubs")
  p.add_argument("--heights", metavar="IMAGE", help="the heightmap, to check each straight against the ground")
  p.add_argument("--map", metavar="MAP", help="the generated .map: the ground is its brushes' (what a vehicle drives on), the heightmap's where it has none")
  p.add_argument("--z-range", type=float, nargs=2, metavar=("LOW", "HIGH"), default=(0.0, 0.0),
                 help="the heights the heightmap's black and white stand for")
  args = p.parse_args(argv)
  return 1 if check(args.roads, args.terrain, args.size, args.pixels, args.hubs, heights_path=args.heights, z_range=args.z_range, map_path=args.map) else 0


if __name__ == "__main__":
  sys.exit(main())
