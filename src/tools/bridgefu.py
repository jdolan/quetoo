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

A deck that stands 25 units or more over the ground somewhere along it is a viaduct: round arches of about 60 units between slender piers that
widen to their foot, one arch over the river, the deck's parapet over them. Its stone is laid in blocks twice the size of a low bridge's, being
seen from far off.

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
from toolcommon import normal_map, reflectance, save_picture, tiling_noise

STONE = "aces/bridge-stone"
ROAD = "aces/bridge-road"
PIXELS = 1024  # each texture's width and height
SPAN = 4.0  # the units that it covers
PIER = 1.2  # a pier's thickness along the deck
SPAN_LENGTH = 13.0  # the longest span between piers, about
SINK = 15.0  # a pier stands this far below the water
ARCH_FROM = 25.0  # a deck that stands this high over the ground, anywhere, is carried on arches
ARCH_SPAN = 60.0  # a viaduct's piers are this far apart, from middle to middle, about
ARCH_CHORDS = 18  # an arch is a half circle of this many straight chords: each 10 degrees, at most 0.2 of a unit from a circle at a radius of 27
PIER_TOP = 7.0  # a viaduct pier's thickness along the deck, from its top to its arches' springing
PIER_BATTER = 0.05  # and its sides lean out this much to a unit down, so that it widens to its foot
CROWN = 2.5  # the stone between an arch's crown and the deck's underside
VIADUCT_THICK = 1.8  # a viaduct's deck is thicker than a low bridge's, and its cornice stands out this much each side
CORNICE = 0.4
RIVER_MARGIN = 4.0  # the arch over the river clears the water by this much each side, at the least
STONE_SCALE = 2.0  # a viaduct's blocks are this many times the size of a low bridge's
VIADUCT_WIDTH = 8.0  # a viaduct is at least this wide between its parapets, where its road is narrower: lorries meet on it
ABUTMENT_HEIGHT = 6.0  # a viaduct's ends are solid stone until the deck stands this high over the ground, and its arches begin there
RAMP_SINK = 2.0  # and a ramp's foot this far below the ground, so that no gap shows between them
# The road's metal in each season but summer, the roads' own colour there: the mean of the painted roads on the ground of the seven maps whose
# roads are of one earth (every map but London, whose streets are darker, (119, 111, 100) in summer to (97, 91, 86) in winter), by season,
# sampled along their middles, as `aces-sources/tools/maps/road_colours.py` does. Summer's is as it was drawn first, (178, 160, 126), a
# little paler and warmer than the summer roads' (165, 161, 131), and the texture of the maps that are baked.
STONE_SPECULARITY, ROAD_SPECULARITY = 0.2, 0.12  # how sharp the highlights of a bridge's stone and its road are
ROAD_SEASONS = {"autumn": (136.3, 122.7, 93.2), "spring": (143.1, 138.7, 103.9), "winter": (89.0, 83.5, 75.6)}


class BridgeBuildError(ValueError):
  pass


def convex(points, top_texture, side_texture, axes, rng, scale_by: float = 1.0):
  """The brush about the 3D `points`, a list of faces' lines: each face that looks upward by more than 0.5 has `top_texture` laid along
  `axes` = (along the deck, across it), the rest `side_texture` as a wall's, down the face. `scale_by` times the usual size of a texel."""
  import numpy as np
  from scipy.spatial import ConvexHull
  points = np.array(points, float)
  hull = ConvexHull(points)
  planes = []
  for eq, face in zip(hull.equations, hull.simplices):
    if not any(np.allclose(eq, other, atol=1e-6) for other, _ in planes):
      planes.append((eq, points[face[0]]))
  scale = SPAN / PIXELS * scale_by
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


def height_over(deck, ground) -> float:
  """The most that the deck's top stands over the ground under it, along its length."""
  b = deck.bridge
  return max(deck.top(u) - bridges_module.top_of(ground, *b.world(u)) for u in bridges_module._span(-b.half, b.half, 2.0))


def viaduct_half_width(bridge) -> float:
  """Half the width of a viaduct's deck, parapets and all."""
  return max(bridge.width, VIADUCT_WIDTH) / 2 + bridges_module.PARAPET


def abutments(deck, ground):
  """The u of the first and last piers' middles: the bay of arches begins where the deck has stood ABUTMENT_HEIGHT over the ground (the pier's thickness
  allowed for), and not before the water's span begins, `bridges.EXTRA` in from each end, nor later than half an arch in. Before it the deck stands on stone."""
  b = deck.bridge
  inward = []
  for sign in (-1, 1):
    d = ARCH_SPAN / 2
    for k in range(int(ARCH_SPAN / 2) + 1):
      u = sign * (b.half - k)
      if deck.top(u) - bridges_module.top_of(ground, *b.world(u)) >= ABUTMENT_HEIGHT:
        d = k + PIER_TOP / 2
        break
    inward.append(min(max(d, bridges_module.EXTRA), ARCH_SPAN / 2))
  return -b.half + inward[0], b.half - inward[1]


def end_rises(deck, ground, beyond: float = 10.0):
  """How far the ground stands over the deck's top, `beyond` units past each end: (first end, last end), negative where it falls away. A deck always meets the ground
  at its end, and where the ground climbs on past it, the road beyond needs a cutting there that the heightmap must hold: `terrainfu bridges` and the
  earthworks layer are where it is made."""
  b = deck.bridge
  out = []
  for sign in (-1, 1):
    u = sign * (b.half + beyond)
    out.append(bridges_module.top_of(ground, *b.world(u)) - deck.top(sign * b.half))
  return tuple(out)


def river_bays(deck, ground):
  """The u of a viaduct's piers, from one end of its arches to the other: the first and the last are its abutments. One arch is over the river, ARCH_SPAN
  wide or the river's width and a margin, and the rest of the length each side is shared out in equal arches of about ARCH_SPAN, so that no bay is a
  sliver. Where less than half an arch is left on a side, the river's arch goes on to its end."""
  b = deck.bridge
  a0, b0 = abutments(deck, ground)
  us = bridges_module._span(a0, b0, 1.0)
  hs = [bridges_module.top_of(ground, *b.world(u)) for u in us]
  low = min(range(len(hs)), key=hs.__getitem__)
  first = last = low
  while first > 0 and hs[first - 1] <= hs[low] + 1.0:
    first -= 1
  while last < len(hs) - 1 and hs[last + 1] <= hs[low] + 1.0:
    last += 1
  middle = (us[first] + us[last]) / 2
  half = max(ARCH_SPAN / 2, (us[last] - us[first]) / 2 + RIVER_MARGIN)
  left, right = middle - half, middle + half
  piers = [left, right]
  for edge, end, sign in ((left, a0, -1), (right, b0, 1)):
    room = abs(edge - end)
    if room < ARCH_SPAN / 2:
      piers[0 if sign < 0 else 1] = end
      continue
    n = max(1, round(room / ARCH_SPAN))
    piers += [edge + sign * room * k / n for k in range(1, n + 1)]
  return sorted(set(piers))


def viaduct_solids(deck, ground) -> list:
  """A viaduct's solids, each (points in the world, kind): the deck's slab and parapets ("deck"), and the stone under them ("stone"): a block at each end, a pier at each
  of the others, standing from the ground to its arches' springing, a cap on it to the deck, and each arch as strips, side by side, from its intrados up to the
  deck's underside, each strip as wide as the deck."""
  b = deck.bridge
  wd = viaduct_half_width(b)
  piers = river_bays(deck, ground)
  bottom = lambda u: deck.top(u) - VIADUCT_THICK
  def floor(u0, u1, v):
    # the lowest ground under a footprint from u0 to u1 and across -v to v, less the sink: the downhill side as well as the uphill
    return min(bridges_module.top_of(ground, *b.world(u, w)) for u in bridges_module._span(u0, u1, 1.0) + [u1] for w in (-v, 0.0, v)) - SINK

  solids = []
  h = b.half
  # the slab, with its cornice, and the parapets, level with the road
  c = wd + CORNICE
  solids.append(([(u, v, deck.top(u) - VIADUCT_THICK * k) for u in (-h, h) for v in (-c, c) for k in (0, 1)], "deck"))
  for side in (1, -1):
    inner, outer = side * (wd - bridges_module.PARAPET_THICK), side * wd
    solids.append(([(u, v, deck.top(u) + bridges_module.PARAPET_HEIGHT * k) for u in (-h, h) for v in (inner, outer) for k in (0, 1)], "deck"))
  # each bay: its arch, and the springing of both its feet; the lower of a pier's two springings is where its stone stops widening and its cap begins
  springing = []
  for k in range(len(piers) - 1):
    span = piers[k + 1] - piers[k]
    radius = (span - PIER_TOP) / 2
    centre = (piers[k] + piers[k + 1]) / 2
    z0 = bottom(centre) - CROWN - radius
    springing.append(z0)
    angles = [math.pi * i / ARCH_CHORDS for i in range(ARCH_CHORDS + 1)]
    edge = [(centre - radius * math.cos(t), z0 + radius * math.sin(t)) for t in angles]
    for (ua, za), (ub, zb) in zip(edge, edge[1:]):
      solids.append(([(u, v, z) for u, z in ((ua, za), (ub, zb), (ub, bottom(ub)), (ua, bottom(ua))) for v in (-wd, wd)], "stone"))
  for k, u in enumerate(piers):
    sides = [springing[j] for j in (k - 1, k) if 0 <= j < len(springing)]
    z0 = min(sides)
    if k in (0, len(piers) - 1):
      # an abutment: from the deck's end, in the bank, to the foot of the first arch
      end = -h if k == 0 else h
      inner = u + (PIER_TOP / 2 if k == 0 else -PIER_TOP / 2)
      lo = floor(min(end, inner), max(end, inner), wd)
      solids.append(([(x, v, z) for x in (end, inner) for v in (-wd, wd) for z in (lo, bottom(x))], "stone"))
      continue
    # the foot is as wide as the pier is there, and the ground is lowest at its lowest corner, so the sink is under that: the width depends on the depth and the
    # depth on the width, a few passes settle it, and the last leaves the foot a little deeper than the edge it is measured at
    foot = z0 - 2.0
    for _ in range(4):
      reach = PIER_TOP / 2 + PIER_BATTER * (z0 - foot) + 0.05
      foot = min(floor(u - reach, u + reach, wd + reach), z0 - 2.0)
    extra = PIER_BATTER * (z0 - foot)
    pier = [(u + du, v, z) for du, dv, z in ((-PIER_TOP / 2 - extra, wd + extra, foot), (PIER_TOP / 2 + extra, wd + extra, foot),
                                              (-PIER_TOP / 2, wd, z0), (PIER_TOP / 2, wd, z0)) for v in (-dv, dv)]
    solids.append((pier, "stone"))
    solids.append(([(u + du, v, z) for du in (-PIER_TOP / 2, PIER_TOP / 2) for v in (-wd, wd) for z in (z0, bottom(u + du))], "stone"))
  return [([(*b.world(u, v), z) for u, v, z in points], kind) for points, kind in solids]


def deck_brushes(deck, rng, ground=None) -> list:
  """A deck's brushes, as the lines of their faces: the slab, a parapet each side, the piers, and the ramps of a lifted one."""
  b = deck.bridge
  h = b.half
  wd = b.width / 2 + bridges_module.PARAPET
  c, s = b.frame()
  axes = ((c, s, 0.0), (-s, c, 0.0))
  if ground is not None and height_over(deck, ground) >= ARCH_FROM:
    return [convex(points, ROAD if kind == "deck" else STONE, STONE, axes, rng, 1.0 if kind == "deck" else STONE_SCALE)
            for points, kind in viaduct_solids(deck, ground)]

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
    wall.brushes = deck_brushes(deck, rng, ground)
    if height_over(deck, ground) >= ARCH_FROM:
      rises = end_rises(deck, ground)
      if max(rises) > 1.0:
        print(f"bridgefu: {bridge.name}: the ground climbs {rises[0]:.1f} and {rises[1]:.1f} units over the deck's ends in the 10 units beyond them: the road there "
              "needs a cutting in the heightmap", file=sys.stderr)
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
  shine = reflectance(shine, STONE_SPECULARITY)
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
  shine = reflectance(shine, ROAD_SPECULARITY)
  save_picture(np.dstack([shine] * 3), os.path.join(directory, "bridge-road_spec.jpg"))
  for name, specularity in (("bridge-stone", STONE_SPECULARITY), ("bridge-road", ROAD_SPECULARITY)):
    with open(os.path.join(directory, name + ".mat"), "w", encoding="utf-8") as f:
      f.write(f"{{\n\tdiffusemap aces/{name}\n\troughness 1.3\n\tspecularity {specularity}\n}}\n")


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
