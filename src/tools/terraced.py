#!/usr/bin/env python3
"""A terraced town's terraces as designs, for terracefu's `--list`.

A terrace that is a brush is drawn by the BSP, each its own faces, and a town of them is the map's biggest part. Here each is one
of a few designs, a mesh that the aces client game draws wherever a list says (`misc_terraces`, as London's are), all of one design
together, its walls and roof at any distance, its chimneys near. The map keeps a solid of each, which is not drawn, for aircraft to
strike. A design is its houses (2 to 6, each `HOUSE` wide), its storeys, its roof (tile or slate) and one of `VARIANTS` places on
the texture to start from, so that two terraces of one size do not wear the same fronts.

A design stands with its ground floor at its origin, its wall going on below it, as its plinth and then `SKIRT` deep in a plain
stone colour, so that a terrace on a slope stands on the ground at its uphill end and shows its foundations at the other.

The list and its models are londonfu's, and so are the chimneys and the texture that they wear: a terrace's walls and roof wear
`aces/terraces`, as the brushes did.
"""

import math
import os
import random

import londonfu
import terracefu

HOUSE = londonfu.HOUSE
DEPTH = londonfu.DEPTH
HOUSES = (1, 6)
STOREYS = (2, 3)
ROOFS = ("tile", "slate")
VARIANTS = 1
COUNT = (HOUSES[1] - HOUSES[0] + 1) * len(STOREYS) * len(ROOFS) * VARIANTS


def design(houses, storeys, roof, variant):
  """A design's number, from 0."""
  return (((houses - HOUSES[0]) * len(STOREYS) + storeys - STOREYS[0]) * len(ROOFS) + ROOFS.index(roof)) * VARIANTS + variant


def parts(number):
  """The houses, storeys, roof and variant of a design."""
  number, variant = divmod(number, VARIANTS)
  number, roof = divmod(number, len(ROOFS))
  houses, storeys = divmod(number, len(STOREYS))
  return houses + HOUSES[0], storeys + STOREYS[0], ROOFS[roof], variant


def model_names():
  """The models' names, in the order that the list names them: each design's from any distance, then each design's chimneys."""
  return [f"far{i}" for i in range(COUNT)] + [f"stacks{i}" for i in range(COUNT)]


def records(designs):
  """The list's records of the designs that terracefu stood: (x, y, z, along, away, design) each."""
  return [(x, y, z, londonfu.turn_of(along, away), number, COUNT + number) for x, y, z, along, away, number in designs]


def write_list(path, names, records):
  londonfu.write_list(path, names, records)


def shell(number):
  """A design's walls, gables and roof, as terracefu's brush has them, and the stone of their foundations: each face's corners,
  its normal and its texture coordinates, built about the origin along x, its front to the south."""
  import numpy as np
  import re
  from mapfile import brush_planes, brush_vertices
  houses, storeys, roof, variant = parts(number)
  rng = random.Random(number * 7919 + 1916)
  long = houses * HOUSE
  eave = terracefu.STOREYS[storeys] + londonfu.EAVE_OVER
  texel = terracefu.SPAN / terracefu.PIXELS
  # a whole number of the texture's houses in, so that a roof's tone changes at a party wall
  offset = int(round(rng.randrange(10) * terracefu.PIXELS / 10))
  faces = (f"front{storeys}", "rear", roof, storeys)
  lines = terracefu.terrace((-long / 2, 0.0), (1.0, 0.0), (0.0, -1.0), long, DEPTH, -terracefu.PLINTH, eave, faces, offset, "shell")
  planes = brush_planes(lines)
  corners = brush_vertices(planes)
  out = []
  for line, plane in zip(lines, planes):
    if " shell " not in line:
      continue  # the caulked foot
    axes = [[float(v) for v in m.split()] for m in re.findall(r"\[ ([^\]]+) \]", line)]
    scale = float(line.split()[-1])
    n = np.array(plane.normal)
    on = [np.array(c) for c in corners if abs(n @ np.array(c) - plane.dist) < 1e-2]
    middle = sum(on) / len(on)
    u = (on[0] - middle) / np.linalg.norm(on[0] - middle)
    v = np.cross(n, u)
    on.sort(key=lambda p: math.atan2((p - middle) @ v, (p - middle) @ u))
    uvs = [tuple((p @ np.array(axis[:3]) / scale + axis[3]) / terracefu.PIXELS for axis in axes) for p in on]
    out.append(([tuple(p) for p in on], tuple(n), uvs))
    if abs(n[2]) < 0.5 and n[0] ** 2 + n[1] ** 2 > 0.9:
      # a wall goes on down below its plinth, in the plinth's stone, as a colour: the texture's row just above the wall's foot
      low = [k for k, p in enumerate(on) if abs(p[2] + terracefu.PLINTH) < 1e-2]
      if len(low) == 2:
        a, b = low
        v_row = max(uvs[a][1], uvs[b][1]) - 0.4 * texel
        under = [(on[a][0], on[a][1], -terracefu.SKIRT), (on[b][0], on[b][1], -terracefu.SKIRT)]
        out.append(([tuple(on[a]), tuple(on[b]), under[1], under[0]], tuple(n),
                    [(uvs[a][0], v_row), (uvs[b][0], v_row), (uvs[b][0], v_row), (uvs[a][0], v_row)]))
  return out


def write_model(path, material, faces):
  """Writes a mesh of one material, its faces each (corners, normal, texture coordinates from the top left), the lowest corners
  of the walls' foundations a little darker."""
  lines = [f"usemtl {material}"]
  vertexes = normals = 0
  for corners, normal, uvs in faces:
    a, b, c = corners[0], corners[1], corners[2]
    u, v = [b[k] - a[k] for k in range(3)], [c[k] - a[k] for k in range(3)]
    turn = ((u[1] * v[2] - u[2] * v[1]) * normal[0] + (u[2] * v[0] - u[0] * v[2]) * normal[1] +
            (u[0] * v[1] - u[1] * v[0]) * normal[2])
    order = range(len(corners)) if turn < 0 else range(len(corners) - 1, -1, -1)
    for k in order:
      x, y, z = corners[k]
      shade = " 0.6 0.6 0.6" if z < -terracefu.PLINTH - 0.01 else ""
      lines.append(f"v {x:.2f} {z:.2f} {y:.2f}{shade}")
      lines.append(f"vt {uvs[k][0]:.5f} {-uvs[k][1]:.5f}")
    lines.append(f"vn {normal[0]:.4f} {normal[2]:.4f} {normal[1]:.4f}")
    normals += 1
    for k in range(1, len(corners) - 1):
      lines.append("f " + " ".join(f"{vertexes + m + 1}/{vertexes + m + 1}/{normals}" for m in (0, k, k + 1)))
    vertexes += len(corners)
  with open(path, "w") as f:
    f.write("\n".join(lines) + "\n")


SHARED = "mapobjects/streets/terraces"  # the atlas that every terraced town's models wear, beside the towns' own directories


def share(directory):
  """Gives the models the atlas `aces/terraces` as a material of their own, in `SHARED` beside the directory's towns: a model's
  material is found under models/, and not under textures/. The atlas's pictures are copied from the game data's textures, with
  the normal maps and winter's."""
  import shutil
  data = os.path.abspath(directory).replace(os.sep, "/")
  data = data[:data.index("/models/")]
  shared = os.path.join(data, "models", SHARED)
  os.makedirs(shared, exist_ok=True)
  for name in ("terraces.jpg", "terraces_norm.jpg", "terraces_spec.png", "terraces-winter.jpg", "terraces-winter_norm.jpg",
               "terraces-winter_spec.png"):
    shutil.copyfile(os.path.join(data, "textures", terracefu.TEXTURE.rsplit("/", 1)[0], name), os.path.join(shared, name))
  with open(os.path.join(shared, "terraces.mat"), "w") as f:
    f.write(f"{{\n\tdiffusemap {SHARED}/terraces\n\troughness 1.3\n\tspecularity {terracefu.SPECULARITY:g}\n}}\n")


def write_designs(directory, seed=1916):
  """Writes the designs' models, and the chimneys' texture, under `directory`, a game data's models/... directory. Returns
  the models' paths, as the list names them."""
  os.makedirs(directory, exist_ok=True)
  root = londonfu.models_root(directory)
  material = root[len("models/"):]
  for number in range(COUNT):
    houses, storeys, roof, variant = parts(number)
    write_model(os.path.join(directory, f"far{number}.obj"), f"{SHARED}/terraces", shell(number))
    faces = londonfu.near_faces(houses, storeys, False, random.Random(seed + number))
    londonfu.write_model(os.path.join(directory, f"stacks{number}.obj"), f"{material}/details",
                         [(corners, normal, londonfu.quartered(m, corners, normal)) for m, corners, normal in faces])
  share(directory)
  londonfu.paint_details(os.path.join(directory, "details.jpg"), seed)
  with open(os.path.join(directory, "details.mat"), "w") as f:
    f.write(f"{{\n\tdiffusemap {material}/details\n\troughness 1.3\n\tspecularity {londonfu.SPECULARITY:g}\n}}\n")
  return [f"{root}/{name}.obj" for name in model_names()]
