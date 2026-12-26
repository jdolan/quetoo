#!/usr/bin/env python3
"""
aofu.py - bake a model's ambient occlusion into its vertices

How much of the light from all about reaches each vertex of an OBJ, past the rest of the model, is written as the
vertex's color, a grey, `v x y z r g b`: 1 in the open, and 0 where none does. The renderer keeps the ambient light from
the model by it, and no other light. A model that is baked again is baked afresh.

Usage:
    aofu.py [--together] [--with OTHER.obj ...] [-o DIR] MODEL.obj [...]

for example `aofu.py target/default/models/weapons/*/tris.obj`. Each model is written over, unless -o names a directory,
which is made if need be: each goes there by its name, or, where two share one, under its own directory's name too.
Each casts on itself alone, or, with --together, on all the others given, as the parts of an aircraft do. The models given
--with cast on them too, and are not written.

The model is seen from some hundreds of directions, evenly about it. From each, whatever lies nearest hides what is behind
it, as a depth buffer has it, and a vertex that faces that way counts it by how squarely it does. A material's .mat says
what casts: glass, which is a `blend_` surface, casts nothing, and an `alpha_test` one only where its picture is solid.

Light that has bounced reaches even the deepest corner, so none is darker than BOUNCED.

It needs numpy and Pillow.
"""

import argparse
import math
import os
import re
import sys
from collections import Counter
from pathlib import Path

import numpy as np

DIRECTIONS = 512  # how many ways each vertex is looked at from
CELLS = 768  # the depth buffer's cells, across the longest side of all that casts
BOUNCED = 0.33  # the share of the light that reaches where none comes straight, off what is about it
BIAS = 1.5  # how far off its surface a vertex stands, in cells, so that the surface does not hide itself
POINTS = 6000000  # the most points that the surfaces are drawn by, from each direction


class Model:
  """An OBJ: its lines, its vertexes, their normals, each the mean of its corners', and its triangles, by material, each
  the vertexes and the texture coordinates of its corners."""

  def __init__(self, path):
    self.path = Path(path)
    self.lines = self.path.read_text().split("\n")
    vertexes, normals, coords, corners, self.faces, name = [], [], [(0.0, 0.0)], [], {}, ""
    for line in self.lines:
      if line.startswith("v "):
        vertexes.append([float(x) for x in line.split()[1:4]])
      elif line.startswith("vn "):
        normals.append([float(x) for x in line.split()[1:4]])
      elif line.startswith("vt "):
        coords.append([float(x) for x in line.split()[1:3]])
      elif line.startswith(("usemtl ", "g ")):
        name = line.split(maxsplit=1)[1].strip()
      elif line.startswith("f "):
        face = [[int(i) if i else 0 for i in (corner + "//").split("/")[:3]] for corner in line.split()[1:]]
        corners += [(c[0] - 1, c[2] - 1) for c in face]
        self.faces.setdefault(name, []).extend([[c[0] - 1, c[1]] for c in (face[0], face[k - 1], face[k])] for k in range(2, len(face)))
    self.vertexes, normals, self.coords, corners = np.array(vertexes), np.array(normals), np.array(coords), np.array(corners)
    self.normals = np.zeros_like(self.vertexes)
    np.add.at(self.normals, corners[:, 0], normals[corners[:, 1]])
    self.normals /= np.maximum(np.linalg.norm(self.normals, axis=1, keepdims=True), 1e-9)

  def move(self, offset):
    """Stands the model elsewhere among the others, for one that is drawn away from its origin. It is written as it was."""
    self.vertexes = self.vertexes + np.array(offset)

  def material(self, name):
    """The .mat of a material that the model names, by its path under `models` or beside the model, or nothing."""
    models = next((p for p in self.path.resolve().parents if p.name == "models"), self.path.parent)
    for path in (models / f"{name}.mat", self.path.parent / f"{Path(name).name}.mat"):
      if path.exists():
        return models, path.read_text()
    return models, ""

  def picture(self, name):
    """How solid the picture of an `alpha_test` material is, over it, and the least that is drawn. None for any other."""
    models, text = self.material(name)
    diffusemap = re.search(r"^\s*diffusemap\s+(\S+)", text, re.M)
    if not re.search(r"alpha_test", text) or not diffusemap:
      return None
    path = next((p for p in (models / f"{diffusemap[1]}{e}" for e in (".tga", ".png")) if p.exists()), None)
    if not path:
      return None
    from PIL import Image
    least = re.search(r"^\s*alpha_test\s+([\d.]+)", text, re.M)
    return np.asarray(Image.open(path).convert("RGBA"))[:, :, 3] / 255.0, float(least[1]) if least else 0.5

  def points(self, spacing):
    """Points over all of the model that casts, no farther apart than the spacing."""
    found = [np.zeros((0, 3), np.float32)]
    for name, faces in self.faces.items():
      if re.search(r"^\s*surface\s.*blend_", self.material(name)[1], re.M):
        continue
      faces = np.array(faces)
      at = np.concatenate([self.vertexes[faces[:, :, 0]], self.coords[faces[:, :, 1]]], axis=2)
      at = surface_points(at, spacing)
      picture = self.picture(name)
      if picture:
        alpha, least = picture
        x = (at[:, 3] % 1.0 * alpha.shape[1]).astype(int) % alpha.shape[1]
        y = (-at[:, 4] % 1.0 * alpha.shape[0]).astype(int) % alpha.shape[0]
        at = at[alpha[y, x] >= least]
      found.append(at[:, :3].astype(np.float32))
    return np.concatenate(found)

  def write(self, path, light):
    """Writes the model with a grey for each vertex: the share of the light that reaches it."""
    greys = iter(light)
    lines = [" ".join(l.split()[:4] + [f"{next(greys):.2f}"] * 3) if l.startswith("v ") else l for l in self.lines]
    Path(path).write_text("\n".join(lines))


def surface_points(triangles, spacing):
  """Points over the triangles, no farther apart than the spacing. What a corner holds after its position goes with it."""
  a, b, c = (triangles[:, k] for k in range(3))
  longest = np.max([np.linalg.norm((p - q)[:, :3], axis=1) for p, q in ((a, b), (b, c), (c, a))], axis=0)
  rows = np.maximum(np.ceil(longest / spacing).astype(int), 1)
  points = []
  for n in np.unique(rows):
    which = rows == n
    i, j = np.meshgrid(np.arange(n + 1), np.arange(n + 1), indexing="ij")
    u, v = i[i + j <= n] / n, j[i + j <= n] / n
    points.append((a[which, None] + u[None, :, None] * (b - a)[which, None] + v[None, :, None] * (c - a)[which, None]).reshape(-1, a.shape[1]))
  return np.concatenate(points)


def directions(count):
  """Directions evenly about a sphere, along a Fibonacci spiral."""
  k = np.arange(count) + 0.5
  z, turn = 1 - 2 * k / count, math.pi * (1 + math.sqrt(5)) * k
  r = np.sqrt(1 - z * z)
  return np.stack([r * np.cos(turn), r * np.sin(turn), z], axis=1)


def occlusion(vertexes, normals, casters, count=DIRECTIONS, cells=CELLS):
  """The share of the light from all about that the casters, which are models, keep from each vertex."""
  low = np.min([m.vertexes.min(axis=0) for m in casters], axis=0)
  high = np.max([m.vertexes.max(axis=0) for m in casters], axis=0)
  cell = float(np.max(high - low)) / cells
  points = np.concatenate([m.points(cell * 0.7) for m in casters])
  while len(points) > POINTS:  # too fine for so much surface
    cell *= 1.25
    points = np.concatenate([m.points(cell * 0.7) for m in casters])
  middle, side = (low + high) / 2, int(np.linalg.norm(high - low) / cell) + 4
  points, eyes = (points - middle).astype(np.float32), vertexes - middle + normals * cell * BIAS
  hidden, total = np.zeros(len(vertexes)), np.zeros(len(vertexes))
  for d in directions(count):
    across = np.cross(d, [0, 0, 1] if abs(d[2]) < 0.9 else [1, 0, 0])
    across /= np.linalg.norm(across)
    axes = np.stack([across, np.cross(d, across)], axis=1)
    at = ((points @ axes.astype(np.float32)) / cell + side / 2).astype(np.int32)
    depth = np.full(side * side, -np.inf, np.float32)
    np.maximum.at(depth, at[:, 0] * side + at[:, 1], points @ d.astype(np.float32))
    facing = normals @ d
    seen = np.flatnonzero(facing > 0.02)
    at = ((eyes[seen] @ axes) / cell + side / 2).astype(np.int32)
    # a surface seen aslant rises within a cell, by as much as it leans away
    slack = cell * (1 + np.minimum(np.sqrt(1 - np.minimum(facing[seen], 1) ** 2) / facing[seen], 8))
    hidden[seen] += facing[seen] * (depth[at[:, 0] * side + at[:, 1]] > eyes[seen] @ d + slack)
    total[seen] += facing[seen]
  return hidden / np.maximum(total, 1e-9)


def bake(models, others=(), count=DIRECTIONS):
  """The share of the light that reaches each vertex of the models, which cast on each other, as the others do on them."""
  vertexes, normals = (np.concatenate([getattr(m, k) for m in models]) for k in ("vertexes", "normals"))
  light = 1 - occlusion(vertexes, normals, [*models, *others], count) * (1 - BOUNCED)
  return np.split(light, np.cumsum([len(m.vertexes) for m in models])[:-1])


def outputs(paths, directory=None):
  """Where each model is written: over itself, or into `directory` by its name, and by its own directory's name too where
  two share one. Raises ValueError where two would still be written to one file."""
  if not directory:
    return [Path(p) for p in paths]
  paths = [Path(os.path.abspath(p)) for p in paths]
  shared = Counter(p.name for p in set(paths))
  outs = [Path(directory, p.parent.name if shared[p.name] > 1 else "", p.name) for p in paths]
  if len(set(outs)) < len(set(paths)):
    twice = sorted(str(out) for out, count in Counter(outs).items() if count > 1)
    raise ValueError(f"more than one model would be written to {', '.join(twice)}")
  return outs


def main(argv=None):
  parser = argparse.ArgumentParser(description="Bake a model's ambient occlusion into its vertices.")
  parser.add_argument("models", nargs="+", metavar="MODEL.obj", help="the models to bake")
  parser.add_argument("--together", action="store_true", help="the models are parts of one, and cast on each other")
  parser.add_argument("--with", dest="others", action="append", default=[], metavar="OTHER.obj", help="a model that casts on them; repeatable")
  parser.add_argument("-o", dest="out", metavar="DIR", help="the directory to write to, in place of the models themselves")
  parser.add_argument("--directions", type=int, default=DIRECTIONS, help=f"how many to look from (default {DIRECTIONS})")
  args = parser.parse_args(argv)
  try:
    targets = outputs(args.models, args.out)  # settled before the bake, which takes minutes
    if args.out:
      for target in targets:
        target.parent.mkdir(parents=True, exist_ok=True)
  except (OSError, ValueError) as e:
    print(f"aofu: {e}", file=sys.stderr)
    return 1
  models, others = [Model(p) for p in args.models], [Model(p) for p in args.others]
  targets = dict(zip(models, targets))
  for group in [models] if args.together else [[m] for m in models]:
    for model, light in zip(group, bake(group, others, args.directions)):
      out = targets[model]
      model.write(out, light)
      print(f"{out}: {len(light)} vertexes, {100 * light.mean():.0f}% lit on average, {100 * light.min():.0f}% at the least")
  return 0


if __name__ == "__main__":
  sys.exit(main())
