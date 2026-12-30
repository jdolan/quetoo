#!/usr/bin/env python3
"""Stands a map's bridges as solid decks, one func_wall each: for a road or a railway that goes over a river, where the ground gives
a vehicle nothing to drive on.

  sceneryfu.py ... | bridgefu.py --bridges cappy-bridges.json | standinfu.py ... -o map.map
  bridgefu.py --paint textures/aces/bridge-stone.jpg

The bridges are a small file that `terrainfu bridges` writes and a person may edit (see terrainfu/bridges.py): each one's middle, its
heading, its length from bank to bank, its width and its kind. This makes the brushes from it, over the map's own ground, which it reads
from the worldspawn as sceneryfu does: the water's surface is a brush's top as much as the ground is.

A deck is a slab of stone as wide as the road with a parapet each side, its top level with the ground at both its ends and sloped
between them, and its ends sunk into the banks. At least 2 units of the water's surface clear its underside; where the banks stand lower
than that, the deck is lifted, and a ramp meets the ground at each end. Where it is longer than a span of 13 units or so, a pier stands
on the river bed under it. A lorry or a locomotive rests on whatever is solid beneath it, and needs nothing else.

The deck's top is the road's metal, `aces/bridge-road`, and the rest is stone, `aces/bridge-stone`, each 4 units across its texture so
that its blocks and its gravel are the size of a mason's and a road-maker's. `--paint` draws them, with their normal and specular maps.
"""

import argparse
import json
import math
import os
import random
import sys

import sceneryfu
from mapfile import Entity, add_pipe_arguments, read_piped_map, textured_face, write_map
from terrainfu import bridges as bridges_module
from toolcommon import normal_map, save_picture, tiling_noise

STONE = "aces/bridge-stone"
ROAD = "aces/bridge-road"
PIXELS = 1024  # each texture's width and height
SPAN = 4.0  # the units that it covers
PIER = 1.2  # a pier's thickness along the deck
SPAN_LENGTH = 13.0  # the longest span between piers, about
SINK = 15.0  # a pier stands this far below the water
RAMP_SINK = 2.0  # and a ramp's foot this far below the ground, so that no gap shows between them
# The road's metal in each season but summer, the roads' own colour there: the mean of the painted roads on the ground of the seven maps whose
# roads are of one earth (every map but London, whose streets are darker, (119, 111, 100) in summer to (97, 91, 86) in winter), by season,
# sampled along their middles, as `aces-sources/tools/maps/road_colours.py` does. Summer's is as it was drawn first, (178, 160, 126), a
# little paler and warmer than the summer roads' (165, 161, 131), and the texture of the maps that are baked.
ROAD_SEASONS = {"autumn": (136.3, 122.7, 93.2), "spring": (143.1, 138.7, 103.9), "winter": (89.0, 83.5, 75.6)}


class BridgeBuildError(ValueError):
  pass


def convex(points, top_texture, side_texture, axes, rng):
  """The brush about the 3D `points`, a list of faces' lines: each face that looks upward by more than 0.5 has `top_texture` laid along
  `axes` = (along the deck, across it), the rest `side_texture` as a wall's, down the face."""
  import numpy as np
  from scipy.spatial import ConvexHull
  points = np.array(points, float)
  hull = ConvexHull(points)
  planes = []
  for eq, face in zip(hull.equations, hull.simplices):
    if not any(np.allclose(eq, other, atol=1e-6) for other, _ in planes):
      planes.append((eq, points[face[0]]))
  scale = SPAN / PIXELS
  lines = []
  for eq, through in planes:
    normal = eq[:3]
    if normal[2] > 0.5:
      u, v = np.array(axes[0], float), np.array(axes[1], float)
      texture = top_texture
    else:
      u = np.cross((0.0, 0.0, 1.0), normal)
      u = np.array((1.0, 0.0, 0.0)) if np.linalg.norm(u) < 1e-6 else u / np.linalg.norm(u)
      v = np.cross(u, normal)  # down the face
      texture = side_texture
    lines.append(textured_face(normal, through, texture, u, v, rng.randrange(PIXELS), rng.randrange(PIXELS), scale))
  return lines


def deck_brushes(deck, rng) -> list:
  """A deck's brushes, as the lines of their faces: the slab, a parapet each side, the piers, and the ramps of a lifted one."""
  b = deck.bridge
  h = b.half
  wd = b.width / 2 + bridges_module.PARAPET
  c, s = b.frame()
  axes = ((c, s, 0.0), (-s, c, 0.0))

  def at(u, v, z):
    x, y = b.world(u, v)
    return (x, y, z)

  top = deck.top
  brushes = [convex([at(u, v, top(u) - bridges_module.THICK * k) for u in (-h, h) for v in (-wd, wd) for k in (0, 1)], ROAD, STONE, axes, rng)]
  for side in (1, -1):
    inner, outer = side * (wd - bridges_module.PARAPET_THICK), side * wd
    brushes.append(convex([at(u, v, top(u) + bridges_module.PARAPET_HEIGHT * k) for u in (-h, h) for v in (inner, outer) for k in (0, 1)],
                          STONE, STONE, axes, rng))
  # the piers, on the river bed, under the water's length of the deck
  water = 2 * h - 2 * bridges_module.EXTRA
  piers = max(0, math.ceil(water / SPAN_LENGTH) - 1)
  for k in range(1, piers + 1):
    u = -h + bridges_module.EXTRA + water * k / (piers + 1)
    bottom = deck.water - SINK
    brushes.append(convex([at(u + du, v, z) for du in (-PIER / 2, PIER / 2) for v in (-b.width / 2 - 0.2, b.width / 2 + 0.2)
                           for z in (bottom, top(u + du) - bridges_module.THICK + 0.2)], STONE, STONE, axes, rng))
  # the ramps of a lifted deck, a wedge from its end down to the ground, sunk below it
  for sign, length, ground in ((-1, deck.ramp_a, deck.ground_a), (1, deck.ramp_b, deck.ground_b)):
    if length <= 0:
      continue
    end = deck.za if sign < 0 else deck.zb
    foot = ground - RAMP_SINK
    brushes.append(convex([at(sign * (h + k * length), v, z) for k, z in ((0, end), (0, foot), (1, ground), (1, foot)) for v in (-wd, wd)],
                          ROAD, STONE, axes, rng))
  return brushes


def build(entities, bridges, seed: int = 1916) -> list:
  """Stands each of `bridges`, a list of `bridges.Bridge`, in the map as a func_wall of its own. Returns their decks."""
  ground = sceneryfu.Ground(entities)
  rng = random.Random(seed)
  decks = []
  for bridge in bridges:
    deck = bridges_module.levels(bridge, ground)
    wall = Entity({"classname": "func_wall"})
    wall.brushes = deck_brushes(deck, rng)
    entities.append(wall)
    decks.append(deck)
  return decks


# ---------------------------------------------------------------------------------------------------------------------
# the textures

def paint(directory: str, seed: int = 1916):
  """Draws the bridge's stone and its road, each `SPAN` units across in `PIXELS`, with a normal map, `_norm`, and a specular map,
  `_spec`, beside it, and its .mat; and the road again for each season, `ROAD_SEASONS`."""
  import numpy as np
  from scipy import ndimage
  rng = random.Random(seed)
  noise = np.random.default_rng(seed)
  k = PIXELS / SPAN
  os.makedirs(directory, exist_ok=True)

  # the stone: courses of ashlar a quarter of a unit deep, blocks of two to four times that long, joints between, each block its own
  # tone, stained and weathered; every course is a whole number of blocks round the texture, so that it tiles
  colour = np.zeros((PIXELS, PIXELS, 3), np.float32)
  height = np.zeros((PIXELS, PIXELS), np.float32)
  joint = np.zeros((PIXELS, PIXELS), np.float32)
  course = 0.25
  joint_width = max(2, int(0.02 * k))
  y = 0.0
  for c in range(int(round(SPAN / course))):
    top, bottom = int(round(c * course * k)), int(round((c + 1) * course * k))
    x = rng.uniform(0.0, 0.3)
    cuts = []
    while x < SPAN - 0.25:
      cuts.append(x)
      x += rng.uniform(0.45, 0.95)
    cuts = sorted(set(cuts))
    for i, left in enumerate(cuts):
      right = cuts[(i + 1) % len(cuts)] + (SPAN if i + 1 == len(cuts) else 0.0)
      cols = np.arange(int(round(left * k)), int(round(right * k))) % PIXELS
      tone = np.array((158, 150, 136), np.float32) * rng.uniform(0.84, 1.1) + np.array([rng.uniform(-2, 2) for _ in range(3)], np.float32)
      colour[top:bottom, cols] = tone
      face = np.minimum(np.arange(len(cols)), np.arange(len(cols))[::-1])[None, :]
      rows = np.minimum(np.arange(bottom - top), np.arange(bottom - top)[::-1])[:, None]
      edge = np.minimum(face, rows).astype(np.float32)
      height[top:bottom, cols] = np.clip(edge / (3 * joint_width), 0, 1) * 0.012 + rng.uniform(-0.002, 0.002)
      joint[top:bottom, cols] = (edge < joint_width).astype(np.float32)
    y += course
  fine, mid, broad = (tiling_noise(noise, PIXELS, scale) for scale in (2, 14, 140))
  colour *= (1 + 0.06 * fine + 0.05 * mid - 0.07 * np.clip(broad, 0, None))[..., None]
  colour = colour * (1 - 0.6 * joint[..., None]) + np.array((104, 98, 88), np.float32) * 0.6 * joint[..., None]
  height += 0.003 * fine + 0.004 * mid
  height -= 0.02 * joint
  save_picture(colour, os.path.join(directory, "bridge-stone.jpg"))
  save_picture(normal_map(ndimage.gaussian_filter(height, 0.7, mode="wrap"), k) * 255, os.path.join(directory, "bridge-stone_norm.jpg"))
  shine = np.clip(0.22 + 0.1 * mid - 0.2 * joint, 0.04, 0.5) * 255
  save_picture(np.dstack([shine] * 3), os.path.join(directory, "bridge-stone_spec.jpg"))

  # the road's metal: crushed stone and gravel, a tone of the roads' own, lighter pebbles in it and dark flecks
  colour = np.zeros((PIXELS, PIXELS, 3), np.float32)
  colour[:] = (178, 160, 126)
  fine, mid, broad = (tiling_noise(noise, PIXELS, scale) for scale in (1.5, 8, 110))
  colour *= (1 + 0.10 * fine + 0.06 * mid + 0.05 * broad)[..., None]
  pebbles = (noise.random((PIXELS, PIXELS)) > 0.985).astype(np.float32)
  pebbles = ndimage.gaussian_filter(pebbles, 1.0, mode="wrap") * 5
  flecks = (noise.random((PIXELS, PIXELS)) > 0.992).astype(np.float32)
  colour = colour + 36 * np.clip(pebbles, 0, 1)[..., None] - 70 * ndimage.gaussian_filter(flecks, 0.8, mode="wrap")[..., None] * 3
  height = 0.012 * fine + 0.01 * mid + 0.02 * np.clip(pebbles, 0, 1)
  save_picture(colour, os.path.join(directory, "bridge-road.jpg"))
  # each season's, the same metal and pebbles under that season's tone: the game takes `bridge-road-<season>` for the texture, and the
  # summer's normal and specular maps for its own
  mean = colour.reshape(-1, 3).mean(axis=0)
  for season, tone in ROAD_SEASONS.items():
    save_picture(colour * (np.array(tone, np.float32) / mean), os.path.join(directory, f"bridge-road-{season}.jpg"))
  save_picture(normal_map(ndimage.gaussian_filter(height, 0.6, mode="wrap"), k) * 255, os.path.join(directory, "bridge-road_norm.jpg"))
  shine = np.clip(0.12 + 0.05 * mid + 0.15 * np.clip(pebbles, 0, 1), 0.03, 0.4) * 255
  save_picture(np.dstack([shine] * 3), os.path.join(directory, "bridge-road_spec.jpg"))
  for name, specularity in (("bridge-stone", 0.2), ("bridge-road", 0.12)):
    with open(os.path.join(directory, name + ".mat"), "w", encoding="utf-8") as f:
      f.write(f"{{\n\tdiffusemap aces/{name}\n\troughness 1.3\n\thardness 1\n\tspecularity {specularity}\n}}\n")


def add_arguments(p):
  """The options of the tool, on the parser `p`."""
  add_pipe_arguments(p)
  p.add_argument("--bridges", metavar="JSON", help="the map's bridges file, `<map>-bridges.json`")
  p.add_argument("--seed", type=int, default=1916)
  p.add_argument("--paint", metavar="DIR", help="paint the textures into this directory, textures/aces, and do nothing else")


def parse_args(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  add_arguments(p)
  args = p.parse_args(argv)
  if not args.paint and not args.bridges:
    p.error("--bridges is needed, or --paint")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    if args.paint:
      paint(args.paint, args.seed)
      print(f"bridgefu: painted {args.paint}/bridge-stone and bridge-road, {PIXELS} x {PIXELS}", file=sys.stderr)
      return 0
    bridges = bridges_module.read(args.bridges)
    entities = read_piped_map(args.input, BridgeBuildError)
    decks = build(entities, bridges, args.seed)
    write_map(entities, args.output)
  except (BridgeBuildError, bridges_module.BridgeError, sceneryfu.SceneryError, OSError, KeyError, json.JSONDecodeError) as e:
    print(f"bridgefu: {e}", file=sys.stderr)
    return 1
  for d in decks:
    b = d.bridge
    print(f"bridgefu: {b.name}: {b.length:.0f} units, top {d.za:.1f} to {d.zb:.1f}, water {d.water:.1f}"
          + (f", lifted, ramps of {d.ramp_a:.0f} and {d.ramp_b:.0f}" if d.ramp_a or d.ramp_b else ""), file=sys.stderr)
  print(f"bridgefu: stood {len(decks)} bridges", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
