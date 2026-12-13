#!/usr/bin/env python3
"""Scatter models over a map's ground, and merge hand-made layers into it: a .map in, a .map out.

Each pass reads a map, adds to it and writes it, so that passes chain through pipes:

  terrainfu.py heights.png ... | sceneryfu.py --scatter models/pine.obj ... | sceneryfu.py --include hand.map

The ground is found from the map itself. A vertical ray at (x, y) meets the world's brushes, those of
worldspawn and of func_groups, and the highest top it meets is the ground there. A brush whose faces are
all tool textures (common/, such as sky, caulk and clip) is not ground. So scenery stands on any map's
brushes, not only on terrainfu's, and its extent is that of the ground brushes.

A density mask is an image over the ground's extent, with its top row to the north, as a heightmap is.
A channel's value is the chance that a model is kept there. By convention the channels are R for roads,
G for trees and B for rivers; only G is used yet.
"""

import argparse
import math
import os
import random
import sys
from dataclasses import dataclass, field

from mapfile import Entity, MapError, brush_planes, brush_vertices, fmt, load_image, read_map, write_map

# the size of the grid cells by which brushes and models are found near a point
GRID = 256.0


class SceneryError(ValueError):
  pass


class Ground:
  """The ground of a map: the highest top of its world brushes, under any point."""

  def __init__(self, entities):
    self.cells = {}
    self.bounds = None
    for entity in entities:
      if entity.classname not in ("worldspawn", "func_group"):
        continue
      for lines in entity.brushes:
        planes = brush_planes(lines)
        if not planes or all(p.texture.startswith("common/") for p in planes):
          continue
        corners = brush_vertices(planes)
        if not corners:
          continue
        x0, y0 = min(c[0] for c in corners), min(c[1] for c in corners)
        x1, y1 = max(c[0] for c in corners), max(c[1] for c in corners)
        if self.bounds is None:
          self.bounds = [x0, y0, x1, y1]
        else:
          self.bounds = [min(self.bounds[0], x0), min(self.bounds[1], y0),
                         max(self.bounds[2], x1), max(self.bounds[3], y1)]
        for i in range(math.floor(x0 / GRID), math.floor(x1 / GRID) + 1):
          for j in range(math.floor(y0 / GRID), math.floor(y1 / GRID) + 1):
            self.cells.setdefault((i, j), []).append(planes)
    if self.bounds is None:
      raise SceneryError("the map has no ground: no world brush shows anything but tool textures")

  def at(self, x: float, y: float):
    """The height of the ground at (x, y), and the normal of the face there; None if there is none."""
    best = None
    for planes in self.cells.get((math.floor(x / GRID), math.floor(y / GRID)), ()):
      top, low, normal = math.inf, -math.inf, None
      for p in planes:
        nx, ny, nz = p.normal
        s = p.dist - nx * x - ny * y
        if nz > 1e-9:
          if s / nz < top:
            top, normal = s / nz, p.normal
        elif nz < -1e-9:
          low = max(low, s / nz)
        elif s < -1e-6:
          break
      else:
        if normal and low <= top + 1e-6 and (best is None or top > best[0]):
          best = (top, normal)
    return best


def model_height(game: str, model: str) -> float:
  """The height of an OBJ model, which stands on 0 with its Y up."""
  path = os.path.join(game, model)
  try:
    with open(path) as f:
      height = max((float(line.split()[2]) for line in f if line.startswith("v ")), default=0.0)
  except OSError as e:
    raise SceneryError(f"cannot read {path}: {e}") from e
  if height <= 0:
    raise SceneryError(f"{path} has no height above 0")
  return height


@dataclass
class Scatter:
  """A scatter of one model: how many, how big, and where they may and may not stand."""
  model: str
  count: int
  heights: tuple = None
  model_height: float = 1.0
  spacing: float = 0.0
  max_slope: float = 90.0
  clusters: int = 0
  cluster_radius: tuple = None
  cluster_share: float = 1.0
  cluster_at: list = field(default_factory=list)
  keep_out: list = field(default_factory=list)
  margin: float = 0.0
  mask: object = None
  seed: int = 0


def origins(entities, classname: str = "misc_model") -> list:
  out = []
  for entity in entities:
    if entity.classname == classname and "origin" in entity.keys:
      x, y = (float(v) for v in entity.keys["origin"].split()[:2])
      out.append((x, y))
  return out


def scatter(entities, ground: Ground, s: Scatter) -> tuple:
  """Places the models of `s` on the ground, clear of each other and of the models already in the map.

  Returns their entities, and the clusters they were placed in.
  """
  if s.count <= 0:
    raise SceneryError("the count must be positive")
  if not 0 <= s.cluster_share <= 1:
    raise SceneryError("the cluster share must be from 0 to 1")
  if s.clusters and not s.cluster_radius:
    raise SceneryError("clusters need a radius")

  rng = random.Random(s.seed)
  gx0, gy0, gx1, gy1 = ground.bounds
  x0, y0, x1, y1 = gx0 + s.margin, gy0 + s.margin, gx1 - s.margin, gy1 - s.margin
  if x0 >= x1 or y0 >= y1:
    raise SceneryError("the margin leaves no ground")
  steepest = math.cos(math.radians(s.max_slope))

  near = {}
  cell = max(s.spacing, 1.0)

  def crowded(x, y):
    i, j = math.floor(x / cell), math.floor(y / cell)
    return any(math.hypot(x - ox, y - oy) < s.spacing
               for di in (-1, 0, 1) for dj in (-1, 0, 1) for ox, oy in near.get((i + di, j + dj), ()))

  def keep(x, y):
    near.setdefault((math.floor(x / cell), math.floor(y / cell)), []).append((x, y))

  if s.spacing > 0:
    for x, y in origins(entities):
      keep(x, y)

  def ground_at(x, y, spaced):
    if not (x0 <= x <= x1 and y0 <= y <= y1):
      return None
    if any(math.hypot(x - kx, y - ky) <= kr for kx, ky, kr in s.keep_out):
      return None
    if s.mask and rng.random() >= s.mask((x - gx0) / (gx1 - gx0), (y - gy0) / (gy1 - gy0)):
      return None
    hit = ground.at(x, y)
    if hit is None or hit[1][2] < steepest - 1e-9:
      return None
    if spaced and s.spacing > 0 and crowded(x, y):
      return None
    return hit[0]

  limit = max(1000, 100 * s.count)

  centers, attempts = list(s.cluster_at), 0
  while len(centers) < len(s.cluster_at) + s.clusters:
    attempts += 1
    if attempts > limit:
      raise SceneryError(f"found room for only {len(centers)} clusters in {limit} tries")
    x, y = rng.uniform(x0, x1), rng.uniform(y0, y1)
    if ground_at(x, y, False) is not None:
      centers.append((x, y, rng.uniform(*s.cluster_radius)))

  placed, attempts = [], 0
  while len(placed) < s.count:
    attempts += 1
    if attempts > limit:
      raise SceneryError(f"placed only {len(placed)} of {s.count} {s.model} in {limit} tries; loosen the "
                         f"spacing, slope, keep-outs or mask")
    if centers and rng.random() < s.cluster_share:
      cx, cy, radius = rng.choice(centers)
      x, y = rng.gauss(cx, radius / 2), rng.gauss(cy, radius / 2)
    else:
      x, y = rng.uniform(x0, x1), rng.uniform(y0, y1)
    x, y = int(x), int(y)
    z = ground_at(x, y, True)
    if z is None:
      continue
    keep(x, y)
    keys = {"classname": "misc_model", "model": s.model, "origin": f"{x} {y} {fmt(round(z, 2))}",
            "angles": f"0 {int(rng.uniform(0, 360))} 0"}
    if s.heights:
      keys["scale"] = "%.2f" % (rng.uniform(*s.heights) / s.model_height)
    placed.append(Entity(keys))
  return placed, centers


def include(entities, other) -> tuple:
  """Merges another map into this one: its worldspawn's keys and brushes into the worldspawn, and its
  other entities after this map's. Returns the counts of entities and brushes merged."""
  if not entities or entities[0].classname != "worldspawn":
    raise SceneryError("the map does not begin with its worldspawn")
  world = entities[0]
  brushes = 0
  for entity in other:
    if entity.classname == "worldspawn":
      world.keys.update((k, v) for k, v in entity.keys.items() if k != "classname")
      world.brushes.extend(entity.brushes)
      brushes += len(entity.brushes)
    else:
      entities.append(entity)
  return len(other) - sum(1 for e in other if e.classname == "worldspawn"), brushes


SCATTER_OPTIONS = ("count", "height", "spacing", "clusters", "cluster_radius", "cluster_at", "keep_out", "mask")


def parse_args(argv=None):
  p = argparse.ArgumentParser(
    description="Scatter models over a map's ground, and merge other maps into it. Reads a .map and writes it, "
                "so that passes chain through pipes.",
    epilog="The ground is the highest top of the world brushes under each point, skipping brushes of tool "
           "textures only (common/). A --mask covers the ground's extent, top row to +Y; its channels are, by "
           "convention, R roads, G trees and B rivers. Includes are merged before the scatter.")
  p.add_argument("-i", "--input", help="input .map file; standard input if omitted")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")
  p.add_argument("--include", action="append", default=[], metavar="FILE",
                 help="merge this map: its worldspawn keys and brushes into worldspawn, its other entities after "
                      "the map's; repeatable")
  p.add_argument("--scatter", metavar="MODEL", help="scatter misc_models of this model, a path in the game")
  p.add_argument("--count", type=int, help="scatter: how many to place")
  p.add_argument("--height", type=float, nargs=2, metavar=("MIN", "MAX"),
                 help="scatter: the range of their heights, in units; each is scaled from the model's own height")
  p.add_argument("--game", help="scatter: the game data directory holding the model, to read its height")
  p.add_argument("--spacing", type=float, default=0.0,
                 help="scatter: the least distance between two misc_models, these or the map's (default 0)")
  p.add_argument("--max-slope", type=float, default=90.0,
                 help="scatter: the steepest ground to stand on, in degrees from level (default 90)")
  p.add_argument("--clusters", type=int, default=0, help="scatter: how many clusters to place at random (default 0)")
  p.add_argument("--cluster-radius", type=float, nargs=2, metavar=("MIN", "MAX"),
                 help="scatter: the range of the random clusters' radii")
  p.add_argument("--cluster-share", type=float, default=1.0,
                 help="scatter: the share of the models placed in clusters, the rest anywhere (default 1)")
  p.add_argument("--cluster-at", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="scatter: a cluster at this point, of this radius, besides the random ones; repeatable")
  p.add_argument("--keep-out", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="scatter: place nothing within R of this point; repeatable")
  p.add_argument("--margin", type=float, default=0.0,
                 help="scatter: place nothing within this distance of the ground's edges (default 0)")
  p.add_argument("--mask", metavar="IMAGE", help="scatter: a density mask over the ground's extent")
  p.add_argument("--channel", choices=("R", "G", "B"), default="G", help="scatter: the mask's channel (default G)")
  p.add_argument("--seed", type=int, default=0, help="scatter: the random seed (default 0)")
  args = p.parse_args(argv)
  if not args.scatter:
    given = [name for name in SCATTER_OPTIONS if getattr(args, name) not in (None, [], 0, 0.0)]
    if given:
      p.error(f"--{given[0].replace('_', '-')} needs --scatter")
  elif args.count is None:
    p.error("--scatter needs --count")
  elif args.height and not args.game:
    p.error("--height needs --game, to read the model's own height")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    entities = read_map(args.input)
    if not entities:
      raise SceneryError(f"{args.input or 'the input'} holds no map")
    for path in args.include:
      merged, brushes = include(entities, read_map(path))
      print(f"sceneryfu: merged {merged} entities and {brushes} brushes from {path}", file=sys.stderr)

    if args.scatter:
      s = Scatter(args.scatter, args.count, tuple(args.height) if args.height else None,
                  model_height(args.game, args.scatter) if args.height else 1.0, args.spacing, args.max_slope,
                  args.clusters, tuple(args.cluster_radius) if args.cluster_radius else None, args.cluster_share,
                  [tuple(c) for c in args.cluster_at], [tuple(k) for k in args.keep_out], args.margin,
                  load_image(args.mask, args.channel) if args.mask else None, args.seed)
      placed, centers = scatter(entities, Ground(entities), s)
      entities.extend(placed)
      where = f" in {len(centers)} clusters and alone" if centers else ""
      print(f"sceneryfu: placed {len(placed)} {args.scatter}{where}", file=sys.stderr)

    write_map(entities, args.output)
  except (SceneryError, MapError, OSError) as e:
    print(f"sceneryfu: {e}", file=sys.stderr)
    return 1
  return 0


if __name__ == "__main__":
  sys.exit(main())
