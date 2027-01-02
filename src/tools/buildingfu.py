#!/usr/bin/env python3
"""The shared set of large buildings: dock warehouses, mills, a saw-tooth factory, a boiler house, a gasholder, a goods shed, barracks, and the civic
buildings of London and Verdun, as block models that a map stands from a list, as `misc_terraces` stands its terraces.

    buildingfu.py --models DIR          writes the models, the atlas and its material, under a game data's models/... directory
    buildingfu.py --models DIR --only warehouse   writes one building (the designs are in `BUILDINGS`)

Each building is two models. `<name>_far.obj` is its mass: walls, roofs and the chimney's shaft, drawn to the entity's distance. `<name>_near.obj` is
what only a near view needs: columns, a portico, a pediment's frame, dormers, cornices, a lantern. They wear one atlas, `atlas.jpg`, with its normal map,
its winter and its specular maps (0.04 reflectance everywhere and a gloss to each surface, as the terraces' have), painted in bands of the facades' kinds.
A building also has a footprint, a polygon, for the map's undrawn solid."""

import argparse
import math
import os
import random
import sys

from toolcommon import write_texture
import londonfu

K = 64  # texels to the metre
WIDTH, TALL = 4096, 10240  # the atlas, 64 m by 160 m: two columns of 32 m
COLUMN = 32.0
SHARED = "mapobjects/streets/buildings"
STOREY = {"arch": 3.6, "door": 3.6, "mill": 4.0, "plain": 4.0, "barracks": 3.8, "bank": 4.0, "gothic": 4.0, "cathedral": 24.0, "frame": 4.0}

# the bands: the column (0 or 1) and the top, in metres from the atlas's top; the height is the band's
BANDS = {
  "arch": (0, 0.0, 18.0, 4.0),  # name: (column, top, height, bay); _r is the same in red brick
  "arch_r": (0, 18.0, 18.0, 4.0),
  "door": (0, 36.0, 18.0, 4.0),
  "door_r": (0, 54.0, 18.0, 4.0),
  "mill": (0, 72.0, 16.0, 3.2),
  "plain": (0, 88.0, 10.0, 8.0),  # plain brick, with a door and small windows: yellow, red (_r) and brown (_b)
  "plain_r": (0, 98.0, 10.0, 8.0),
  "plain_b": (0, 108.0, 10.0, 8.0),
  "cornice": (0, 118.0, 2.0, 4.0),
  "glass": (0, 120.0, 6.0, 4.0),  # a saw-tooth roof's glazed face
  "slate": (0, 126.0, 12.0, 0.3),
  "mansard": (0, 138.0, 10.0, 3.2),
  "bank": (1, 0.0, 16.0, 6.4),
  "gothic": (1, 16.0, 16.0, 4.0),
  "barracks": (1, 32.0, 12.0, 3.2),
  "cathedral": (1, 44.0, 26.0, 6.4),
  "frame": (1, 70.0, 16.0, 4.0),
  "stone": (1, 86.0, 10.0, 6.4),
  "clock": (1, 96.0, 4.0, 6.4),
  "gable": (1, 100.0, 12.0, 19.2),  # plain ashlar with a rose window, for a gable 19.2 m across
  "lead": (1, 112.0, 8.0, 1.0),
  "iron": (1, 120.0, 8.0, 1.0),
  "dormer": (1, 128.0, 4.0, 3.2),
  "tile": (1, 132.0, 12.0, 0.3),
}


def uv(band, along, up):
  """The atlas's coordinates of a point `along` a band's 32 m and `up` its height, in metres from its bottom left."""
  column, top, high, _ = BANDS[band]
  return ((column * COLUMN + along) / (WIDTH / K), (top + high - up) / (TALL / K))


REPEAT = {"plain": 3.4, "plain_r": 3.4, "plain_b": 3.4}  # where a tall wall's next piece starts in its band: above the door


# the mesh


class Mesh:
  def __init__(self):
    self.faces = []  # (corners, normal, uvs)

  def quad(self, corners, uvs, normal=None):
    a, b, c = corners[0], corners[1], corners[2]
    u, v = [b[k] - a[k] for k in range(3)], [c[k] - a[k] for k in range(3)]
    cross = (u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0])
    length = math.sqrt(sum(x * x for x in cross)) or 1.0
    n = normal or tuple(x / length for x in cross)
    self.faces.append((list(corners), n, list(uvs)))

  def face(self, corners, uvs, normal):
    """A polygon of any number of corners, turned to face the way `normal` points."""
    nx = ny = nz = 0.0
    for i, p in enumerate(corners):
      q = corners[(i + 1) % len(corners)]
      nx += (p[1] - q[1]) * (p[2] + q[2])
      ny += (p[2] - q[2]) * (p[0] + q[0])
      nz += (p[0] - q[0]) * (p[1] + q[1])
    if nx * normal[0] + ny * normal[1] + nz * normal[2] < 0:
      corners, uvs = corners[::-1], uvs[::-1]
    self.faces.append((list(corners), normal, list(uvs)))

  def wall(self, p0, p1, z0, z1, band, tall=None, skip=0.0):
    """A wall from `p0` to `p1`, the interior on its left, from `z0` to `z1`, in the texture of `band`, its storeys counted from the ground up;
    cut to the 32 m of a column, each piece beginning at a bay."""
    bay = BANDS[band][3]
    length = math.hypot(p1[0] - p0[0], p1[1] - p0[1])
    bays = int(math.ceil(length / bay - 1e-6))
    per = max(int(COLUMN / bay + 1e-6), 1)
    if bays == 0:  # thinner than a bay: cropped, not squeezed
      bay, bays, per = length, 1, 1
    n = (p1[1] - p0[1], -(p1[0] - p0[0]), 0.0)
    norm = math.hypot(n[0], n[1])
    n = (n[0] / norm, n[1] / norm, 0.0)
    done = 0
    while done < bays:
      take = min(per, bays - done)
      a, b = done * bay / length, min((done + take) * bay / length, 1.0)
      q0 = (p0[0] + (p1[0] - p0[0]) * a, p0[1] + (p1[1] - p0[1]) * a)
      q1 = (p0[0] + (p1[0] - p0[0]) * b, p0[1] + (p1[1] - p0[1]) * b)
      span = (b - a) * length
      high = BANDS[band][2]
      v0, z = skip, z0
      while z < z1 - 1e-9:  # a wall taller than its band goes up in pieces, each above the ground floor's door after the first
        step = min(z1 - z, high - v0)
        self.quad([(q0[0], q0[1], z), (q1[0], q1[1], z), (q1[0], q1[1], z + step), (q0[0], q0[1], z + step)],
                  [uv(band, 0, v0), uv(band, span, v0), uv(band, span, v0 + step), uv(band, 0, v0 + step)], n)
        z += step
        v0 = REPEAT.get(band, 0.0)
      done += take

  def box(self, x0, y0, x1, y1, z0, z1, band, skip=0.0, sides="sewn"):
    """Walls round a rectangle, counter-clockwise from above, as `wall` makes them; `sides` names the ones to make (s, e, n, w)."""
    corners = [(x0, y0), (x1, y0), (x1, y1), (x0, y1)]
    for side, (i, j) in (("s", (0, 1)), ("e", (1, 2)), ("n", (2, 3)), ("w", (3, 0))):
      if side in sides:
        self.wall(corners[i], corners[j], z0, z1, band, skip=skip)

  def roof(self, x0, y0, x1, y1, z, rise, band="slate", ends="plain", ground=0.0, closed=(True, True), skip=0.0, gable=False):
    """A pitched roof over the rectangle, its ridge along x, from the eaves at `z` up `rise` metres, and the triangles at its two ends in the texture
    of `ends`, which goes on up from the walls below (`ground` is the height of their bottom)."""
    ym = (y0 + y1) / 2
    slope = math.hypot((y1 - y0) / 2, rise)
    pieces = int(math.ceil((x1 - x0) / COLUMN))
    for piece in range(pieces):
      xa, xb = x0 + piece * COLUMN, min(x0 + (piece + 1) * COLUMN, x1)
      span, high = xb - xa, min(slope, BANDS[band][2])
      for sign, ya in ((-1, y0), (1, y1)):
        normal = (0.0, sign * rise / slope, ((y1 - y0) / 2) / slope)
        self.quad([(xa, ya, z), (xb, ya, z), (xb, ym, z + rise), (xa, ym, z + rise)],
                  [uv(band, 0, 0), uv(band, span, 0), uv(band, span, high), uv(band, 0, high)], normal)
    for (xa, sign), draw in zip(((x0, -1.0), (x1, 1.0)), closed):
      if draw:
        if gable:
          self.quad([(xa, y0, z), (xa, y1, z), (xa, ym, z + rise)], [uv(ends, 0, 0), uv(ends, y1 - y0, 0), uv(ends, (y1 - y0) / 2, rise)], (sign, 0.0, 0.0))
          continue
        self.quad([(xa, y0, z), (xa, y1, z), (xa, ym, z + rise)],
                  [uv(ends, 0, 2.0), uv(ends, y1 - y0, 2.0), uv(ends, (y1 - y0) / 2, 2.0 + rise)], (sign, 0.0, 0.0))

  def flat(self, x0, y0, x1, y1, z, band="lead"):
    """A flat roof: a rectangle facing up, in the band's texture at its metres."""
    self.quad([(x0, y0, z), (x1, y0, z), (x1, y1, z), (x0, y1, z)],
              [uv(band, 0, 0), uv(band, min(x1 - x0, COLUMN), 0), uv(band, min(x1 - x0, COLUMN), min(y1 - y0, BANDS[band][2])),
               uv(band, 0, min(y1 - y0, BANDS[band][2]))], (0.0, 0.0, 1.0))


def _swap(mesh):
  """A mesh with its x and y exchanged: a roof made along x, turned to run along y."""
  out = Mesh()
  for corners, normal, uvs in mesh.faces:
    out.faces.append(([(y, x, z) for x, y, z in corners], (normal[1], normal[0], normal[2]), list(uvs)))
  return out


def add_swapped(mesh, build):
  """Adds what `build(m)` makes, with x and y exchanged, to `mesh`."""
  m = Mesh()
  build(m)
  mesh.faces.extend(_swap(m).faces)


def ring(cx, cy, r, n, start=0.0):
  return [(cx + r * math.cos(start + 2 * math.pi * i / n), cy + r * math.sin(start + 2 * math.pi * i / n)) for i in range(n)]


def prism(mesh, points, z0, z1, band, skip=0.0):
  """Walls up from a counter-clockwise polygon, and its top as a fan, in the band's texture."""
  for i in range(len(points)):
    mesh.wall(points[i], points[(i + 1) % len(points)], z0, z1, band, skip=skip)


def _clip(points, axis, limit, keep_below):
  """A convex polygon cut by the line `axis` = `limit`, keeping the side below it or above it."""
  inside = (lambda p: p[axis] <= limit) if keep_below else (lambda p: p[axis] >= limit)
  out = []
  for i, p in enumerate(points):
    q = points[(i + 1) % len(points)]
    if inside(p):
      out.append(p)
    if inside(p) != inside(q):
      t = (limit - p[axis]) / (q[axis] - p[axis])
      out.append((p[0] + t * (q[0] - p[0]), p[1] + t * (q[1] - p[1])))
  return out


def cap(mesh, points, z, band, scale=1.0):
  """A convex cap at height `z`, cut into strips the height of the band so that its texture never wraps inside a face, and 32 m across at most."""
  high = BANDS[band][2]
  x0, y0 = min(p[0] for p in points), min(p[1] for p in points)
  y1 = max(p[1] for p in points)
  for k in range(int(math.ceil((y1 - y0) / high))):
    ya, yb = y0 + k * high, y0 + (k + 1) * high
    piece = _clip(_clip(list(points), 1, ya, False), 1, yb, True)
    if len(piece) >= 3:
      mesh.quad([(x, y, z) for x, y in piece], [uv(band, min(x - x0, COLUMN), y - ya) for x, y in piece], (0.0, 0.0, 1.0))


def cylinder(mesh, cx, cy, r0, r1, z0, z1, n, band, v0=0.0, v1=None):
  """A shaft of n sides from radius r0 at z0 to r1 at z1, its texture from v0 up to v1 (a band's metres) along its height, by its circumference."""
  for i in range(n):
    a0, a1 = 2 * math.pi * i / n, 2 * math.pi * (i + 1) / n
    p0 = (cx + r0 * math.cos(a0), cy + r0 * math.sin(a0))
    p1 = (cx + r0 * math.cos(a1), cy + r0 * math.sin(a1))
    q0 = (cx + r1 * math.cos(a0), cy + r1 * math.sin(a0))
    q1 = (cx + r1 * math.cos(a1), cy + r1 * math.sin(a1))
    width = math.hypot(p1[0] - p0[0], p1[1] - p0[1])
    am = (a0 + a1) / 2
    hi = (v1 if v1 is not None else z1 - z0)
    mesh.quad([(p0[0], p0[1], z0), (p1[0], p1[1], z0), (q1[0], q1[1], z1), (q0[0], q0[1], z1)],
              [uv(band, 0, v0), uv(band, width, v0), uv(band, width, v0 + hi), uv(band, 0, v0 + hi)], (math.cos(am), math.sin(am), 0.0))


def pyramid(mesh, cx, cy, half, z, rise, band="slate", n=4):
  """A spire: n slate faces from a square of side 2 * half to an apex."""
  pts = ring(cx, cy, half * math.sqrt(2), n, math.pi / 4)
  for i in range(n):
    p0, p1 = pts[i], pts[(i + 1) % n]
    width = math.hypot(p1[0] - p0[0], p1[1] - p0[1])
    slope = math.hypot(half, rise)
    mid = ((p0[0] + p1[0]) / 2 - cx, (p0[1] + p1[1]) / 2 - cy)
    ml = math.hypot(*mid)
    mesh.quad([(p0[0], p0[1], z), (p1[0], p1[1], z), (cx, cy, z + rise)], [uv(band, 0, 0), uv(band, width, 0), uv(band, width / 2, min(slope, BANDS[band][2]))],
              (mid[0] / ml * rise / slope, mid[1] / ml * rise / slope, half / slope))


def dome(mesh, cx, cy, r, z, n=16, rings=6, band="slate"):
  """A dome of radius r, a quarter circle of rings from its springing at z."""
  prev = None
  for j in range(rings + 1):
    t = j / rings * math.pi / 2
    cur = (r * math.cos(t), z + r * math.sin(t))
    if prev:
      for i in range(n):
        a0, a1 = 2 * math.pi * i / n, 2 * math.pi * (i + 1) / n
        w0 = 2 * math.pi * prev[0] / n
        w1 = 2 * math.pi * cur[0] / n
        run = math.hypot(cur[0] - prev[0], cur[1] - prev[1])
        v = (j - 1) * run % BANDS[band][2]
        p = [(cx + prev[0] * math.cos(a0), cy + prev[0] * math.sin(a0), prev[1]), (cx + prev[0] * math.cos(a1), cy + prev[0] * math.sin(a1), prev[1]),
             (cx + cur[0] * math.cos(a1), cy + cur[0] * math.sin(a1), cur[1]), (cx + cur[0] * math.cos(a0), cy + cur[0] * math.sin(a0), cur[1])]
        am = (a0 + a1) / 2
        nz = math.sin((t + (j - 1) / rings * math.pi / 2) / 2)
        ct = math.cos((t + (j - 1) / rings * math.pi / 2) / 2)
        if j == rings:
          p = p[:3]
          uvs = [uv(band, 0, v), uv(band, w0, v), uv(band, w0 / 2, v + run)]
        else:
          uvs = [uv(band, 0, v), uv(band, w0, v), uv(band, w1, v + run), uv(band, 0, v + run)]
        mesh.quad(p, uvs, (math.cos(am) * ct, math.sin(am) * ct, nz))
    prev = cur


def write_obj(path, material, faces):
  """Writes a mesh of one material, its faces each (corners, normal, texture coordinates from the top left)."""
  lines = [f"usemtl {material}"]
  vertexes = normals = 0
  for corners, normal, uvs in faces:
    a, b, c = corners[0], corners[1], corners[2]
    u, v = [b[k] - a[k] for k in range(3)], [c[k] - a[k] for k in range(3)]
    turn = ((u[1] * v[2] - u[2] * v[1]) * normal[0] + (u[2] * v[0] - u[0] * v[2]) * normal[1] + (u[0] * v[1] - u[1] * v[0]) * normal[2])
    order = range(len(corners)) if turn < 0 else range(len(corners) - 1, -1, -1)
    for k in order:
      x, y, z = corners[k]
      lines.append(f"v {x:.2f} {z:.2f} {y:.2f}")
      lines.append(f"vt {uvs[k][0]:.5f} {1 - uvs[k][1]:.5f}")
    lines.append(f"vn {normal[0]:.4f} {normal[2]:.4f} {normal[1]:.4f}")
    normals += 1
    for k in range(1, len(corners) - 1):
      lines.append("f " + " ".join(f"{vertexes + m + 1}/{vertexes + m + 1}/{normals}" for m in (0, k, k + 1)))
    vertexes += len(corners)
  with open(path, "w") as f:
    f.write("\n".join(lines) + "\n")


# the atlas


class Atlas:
  """The atlas being painted: colours from 0 to 255, height in metres out of the surface, the share of each texel that snow whitens, and what it shines
  with (its gloss and brightness, as londonfu's are). Bands are painted in metres up from their bottom left."""

  def __init__(self, seed=1916):
    import numpy as np
    self.np = np
    self.rng = random.Random(seed)
    self.nprng = np.random.default_rng(seed)
    self.colour = np.zeros((TALL, WIDTH, 3), np.float32) + np.array((120, 116, 108), np.float32)
    self.height = np.zeros((TALL, WIDTH), np.float32)
    self.snow = np.full((TALL, WIDTH), 0.06, np.float32)
    self.shine = np.zeros((TALL, WIDTH, 2), np.float32) + np.array(londonfu.WALL, np.float32)

  def origin(self, band):
    column, top, high, _ = BANDS[band]
    return int(column * COLUMN * K), int(top * K), int(high * K)

  def cells(self, band, x, y, w, h):
    """The rows' and the columns' slices of a rectangle of a band, `x` metres from its left and `y` up from its bottom."""
    ox, oy, high = self.origin(band)
    r1 = oy + high - int(round(y * K))
    r0 = r1 - int(round(h * K))
    c0 = ox + int(round(x * K))
    c1 = c0 + int(round(w * K))
    return slice(max(r0, oy), min(r1, oy + high)), slice(max(c0, ox), min(c1, ox + int(COLUMN * K)))

  def rect(self, band, x, y, w, h, colour=None, lift=None, snow=None, gloss=None):
    rows, cols = self.cells(band, x, y, w, h)
    if colour is not None:
      self.colour[rows, cols] = colour
    if lift is not None:
      self.height[rows, cols] = lift
    if snow is not None:
      self.snow[rows, cols] = snow
    if gloss is not None:
      self.shine[rows, cols] = gloss

  def shade(self, band, x, y, w, h, factor):
    rows, cols = self.cells(band, x, y, w, h)
    self.colour[rows, cols] *= factor

  def shape(self, band, x, y, w, h, draw, colour=None, lift=None, snow=None, gloss=None):
    """Paints where `draw(d, k)` draws, on a picture of the rectangle's size, `d` a PIL ImageDraw with white as the mark and `k` the texels to the
    metre, from the rectangle's top left."""
    from PIL import Image, ImageDraw
    rows, cols = self.cells(band, x, y, w, h)
    if rows.stop <= rows.start or cols.stop <= cols.start:
      return
    image = Image.new("L", (cols.stop - cols.start, rows.stop - rows.start), 0)
    d = ImageDraw.Draw(image)
    ox, oy, high = self.origin(band)
    draw(d, K, (cols.start, rows.start))
    mask = self.np.asarray(image) > 127
    if colour is not None:
      self.colour[rows, cols][mask] = colour
    if lift is not None:
      self.height[rows, cols][mask] = lift
    if snow is not None:
      self.snow[rows, cols][mask] = snow
    if gloss is not None:
      self.shine[rows, cols][mask] = gloss

  def bricks(self, band, x, y, w, h, base, course=0.078, length=0.235, spread=0.16, mortar=(170, 162, 146)):
    """Courses of bricks over a rectangle of a band, each a little darker or lighter and warmer than its neighbours, in running bond."""
    np = self.np
    rows, cols = self.cells(band, x, y, w, h)
    if rows.stop <= rows.start or cols.stop <= cols.start:
      return
    ph, pw = rows.stop - rows.start, cols.stop - cols.start
    ch, cl = max(int(round(course * K)), 3), max(int(round(length * K)), 6)
    yy = (np.arange(ph) + (rows.start % ch))[:, None]
    xx = (np.arange(pw) + (cols.start % (cl * 2)))[None, :]
    row = yy // ch
    offset = (row % 2) * (cl // 2)
    col = (xx + offset) // cl
    joint = ((yy % ch) == ch - 1) | (((xx + offset) % cl) == cl - 1)
    table = self.nprng.uniform(1 - spread, 1 + spread, (int(row.max()) + 2, int(col.max()) + 2)).astype(np.float32)
    warm = self.nprng.uniform(-0.04, 0.04, table.shape).astype(np.float32)
    shade = table[row, col][..., None]
    tone = np.array(base, np.float32)[None, None, :] * shade
    tone[..., 0] *= 1 + warm[row, col]
    tone[..., 2] *= 1 - warm[row, col]
    out = np.where(joint[..., None], np.array(mortar, np.float32), tone)
    self.colour[rows, cols] = out
    self.height[rows, cols] = np.where(joint, -0.012, 0.004)
    self.shine[rows, cols] = np.array(londonfu.WALL, np.float32)

  def ashlar(self, band, x, y, w, h, base, course=0.32, length=0.66, spread=0.07, joint=(150, 146, 136), rusticated=0.0):
    """Courses of cut stone over a rectangle of a band, with a joint between them; `rusticated` sinks the joints that deep, in metres."""
    np = self.np
    rows, cols = self.cells(band, x, y, w, h)
    if rows.stop <= rows.start or cols.stop <= cols.start:
      return
    ph, pw = rows.stop - rows.start, cols.stop - cols.start
    ch, cl = max(int(round(course * K)), 4), max(int(round(length * K)), 8)
    yy = (np.arange(ph) + (rows.start % ch))[:, None]
    xx = (np.arange(pw) + (cols.start % (cl * 2)))[None, :]
    row = yy // ch
    offset = (row % 2) * (cl // 2)
    col = (xx + offset) // cl
    edge = ((yy % ch) >= ch - 1 - (1 if rusticated else 0)) | (((xx + offset) % cl) >= cl - 1 - (1 if rusticated else 0))
    table = self.nprng.uniform(1 - spread, 1 + spread, (int(row.max()) + 2, int(col.max()) + 2)).astype(np.float32)
    tone = np.array(base, np.float32)[None, None, :] * table[row, col][..., None]
    self.colour[rows, cols] = np.where(edge[..., None], np.array(joint, np.float32), tone)
    self.height[rows, cols] = np.where(edge, -0.01 - rusticated, 0.003)
    self.shine[rows, cols] = np.array(londonfu.STONE, np.float32)

  def slates(self, band, x, y, w, h, base, course=0.22, length=0.3):
    """Courses of slates over a rectangle, each its own dark grey-blue, with their lower edges shadowed."""
    np = self.np
    rows, cols = self.cells(band, x, y, w, h)
    ph, pw = rows.stop - rows.start, cols.stop - cols.start
    ch, cl = max(int(round(course * K)), 4), max(int(round(length * K)), 6)
    yy = (np.arange(ph) + (rows.start % ch))[:, None]
    xx = (np.arange(pw) + (cols.start % (cl * 2)))[None, :]
    row = yy // ch
    col = (xx + (row % 2) * (cl // 2)) // cl
    table = self.nprng.uniform(0.78, 1.18, (int(row.max()) + 2, int(col.max()) + 2)).astype(np.float32)
    within = (yy % ch) / ch
    tone = np.array(base, np.float32)[None, None, :] * (table[row, col] * (0.74 + 0.26 * within))[..., None]
    tone[..., 2] *= 1.08
    self.colour[rows, cols] = tone
    self.height[rows, cols] = (within - 0.5) * 0.03
    self.shine[rows, cols] = np.array(londonfu.SLATE, np.float32)
    self.snow[rows, cols] = 0.86


BRICK = {"yellow": (176, 142, 90), "red": (152, 78, 54), "brown": (116, 92, 70)}
STONE = {"pale": (206, 198, 178), "grey": (176, 172, 164), "warm": (196, 178, 146)}
SLATE_TONE = (74, 80, 92)
FRAME = (220, 216, 204)
IRON = (58, 62, 64)


def glass(atlas, band, x, y, w, h, rows=6, cols=2, frame=FRAME):
  """Dark glass with white glazing bars over a rectangle, lit a little brighter at the bottom."""
  rng = atlas.rng
  atlas.rect(band, x, y, w, h, frame, -0.05, gloss=londonfu.PAINT)
  inner = 0.06
  for i in range(rows):
    tone = 30 + 34 * i / max(rows - 1, 1) + rng.uniform(-4, 4)
    for j in range(cols):
      cw = (w - 2 * inner - (cols - 1) * 0.04) / cols
      atlas.rect(band, x + inner + j * (cw + 0.04), y + inner + i * (h - 2 * inner) / rows, cw, (h - 2 * inner) / rows - 0.03,
                 (tone * 0.84, tone * 0.98, tone * 1.2), -0.1, gloss=londonfu.GLASS)


def arched(atlas, band, x, y, w, h, ring, frame=FRAME):
  """A round-headed window, glass below a half circle, with a ring of voussoirs round its head, and a sill."""
  r = w / 2

  def head(d, k, _):
    d.ellipse([0, 0, w * k, w * k], fill=255)
    d.rectangle([0, r * k, w * k, h * k], fill=255)

  pad = 0.2
  atlas.shape(band, x - pad, y, w + 2 * pad, h + pad, lambda d, k, o: (d.ellipse([0, 0, (w + 2 * pad) * k, (w + 2 * pad) * k], fill=255),
                                                                         d.rectangle([0, (r + pad) * k, (w + 2 * pad) * k, (h + pad) * k], fill=255)),
              colour=ring, lift=0.03, gloss=londonfu.STONE)
  atlas.shape(band, x, y, w, h, head, colour=(34, 40, 52), lift=-0.12, gloss=londonfu.GLASS)
  atlas.rect(band, x + r - 0.03, y, 0.06, h - r + 0.05, frame, -0.08)
  atlas.rect(band, x, y + h * 0.42, w, 0.05, frame, -0.08)
  atlas.rect(band, x - 0.18, y - 0.16, w + 0.36, 0.16, (196, 190, 176), 0.06, snow=0.95, gloss=londonfu.STONE)


def pointed(atlas, band, x, y, w, h, surround, tracery=True):
  """A lancet: a window under a pointed arch of two arcs, glass in a stone surround with a mullion and a small circle over it."""
  k = K

  def arch(scale, pad=0.0):
    def draw(d, k, _):
      ww, hh = w + 2 * pad, h + pad
      rise = 0.866 * ww
      spring = rise
      pts = [(0, hh * k)]
      arc = []
      for i in range(0, 13):
        theta = math.pi - (math.pi / 3) * i / 12
        arc.append(((ww + ww * math.cos(theta)) * k, (spring - ww * math.sin(theta)) * k))
      pts += arc + [(ww * k - px, py) for px, py in reversed(arc)] + [(ww * k, hh * k)]
      d.polygon(pts, fill=255)
    return draw

  atlas.shape(band, x - 0.18, y, w + 0.36, h + 0.18, arch(1, 0.18), colour=surround, lift=0.04, gloss=londonfu.STONE)
  atlas.shape(band, x, y, w, h, arch(1), colour=(34, 40, 54), lift=-0.14, gloss=londonfu.GLASS)
  atlas.rect(band, x + w / 2 - 0.03, y, 0.06, h * 0.7, surround, -0.05)
  if tracery:
    atlas.shape(band, x + w / 2 - 0.16, y + h * 0.7, 0.32, 0.32, lambda d, k, _: d.ellipse([0, 0, 0.32 * k, 0.32 * k], fill=255), colour=surround, lift=0.0)


def paint_arch(a, band="arch", brick="yellow"):
  bay, storey = 4.0, STOREY["arch"]
  a.bricks(band, 0, 0, COLUMN, 18.0, BRICK[brick])
  ring = tuple(min(c * 1.08 + 4, 255) for c in BRICK[brick])
  for s in range(5):
    y0 = s * storey
    for b in range(8):
      arched(a, band, b * bay + bay / 2 - 0.65, y0 + 0.7, 1.3, 2.2, ring)
    a.rect(band, 0, y0, COLUMN, 0.12, (196, 190, 176), 0.04, snow=0.95, gloss=londonfu.STONE)
  for b in range(0, 9):
    a.rect(band, b * bay - 0.05, 0, 0.1, 18.0, tuple(c * 0.86 for c in BRICK[brick]), 0.01)


def paint_door(a, band="door", brick="yellow"):
  bay, storey = 4.0, STOREY["door"]
  a.bricks(band, 0, 0, COLUMN, 18.0, BRICK[brick])
  for s in range(5):
    y0 = s * storey
    for b in range(8):
      cx = b * bay + bay / 2
      a.rect(band, cx - 1.2, y0 + 0.12, 2.4, 0.22, (186, 172, 150), 0.04, gloss=londonfu.STONE)
      a.rect(band, cx - 0.95, y0 + 0.34, 1.9, 2.5, (82, 62, 44), -0.08, gloss=londonfu.PAINT)
      for plank in range(8):
        a.rect(band, cx - 0.95 + plank * 0.2375, y0 + 0.34, 0.012, 2.5, (46, 34, 24), -0.1)
      a.rect(band, cx - 0.95, y0 + 2.7, 1.9, 0.1, IRON, 0.02)
      a.rect(band, cx - 0.95, y0 + 1.4, 1.9, 0.1, IRON, 0.02)
      a.rect(band, cx - 1.1, y0 + 2.86, 2.2, 0.24, (188, 172, 150), 0.07, snow=0.9, gloss=londonfu.STONE)
      if s == 4:
        a.rect(band, cx - 0.06, y0 + 3.2, 0.12, 0.4, IRON, 0.05)


def paint_mill(a):
  bay = 3.2
  a.bricks("mill", 0, 0, COLUMN, 16.0, BRICK["brown"])
  for s in range(4):
    y0 = s * STOREY["mill"]
    for b in range(10):
      cx = b * bay + bay / 2
      glass(a, "mill", cx - 0.65, y0 + 0.5, 1.3, 2.8, rows=8, cols=2)
      a.rect("mill", cx - 0.82, y0 + 3.3, 1.64, 0.2, (190, 184, 170), 0.05, snow=0.9, gloss=londonfu.STONE)
      a.rect("mill", cx - 0.8, y0 + 0.3, 1.6, 0.2, (196, 190, 176), 0.05, snow=0.95, gloss=londonfu.STONE)
    a.rect("mill", 0, y0, COLUMN, 0.1, (196, 190, 176), 0.03, gloss=londonfu.STONE)


def paint_plain(a, band="plain", brick="yellow"):
  a.bricks(band, 0, 0, COLUMN, 10.0, BRICK[brick], spread=0.2)
  for b in range(4):
    cx = b * 8.0 + 4.0
    glass(a, band, cx - 0.5, 4.6, 1.0, 1.4, rows=3, cols=2)
    glass(a, band, cx - 0.5, 7.2, 1.0, 1.4, rows=3, cols=2)
    a.rect(band, cx - 1.2, 0, 2.4, 3.2, (78, 58, 42), -0.08, gloss=londonfu.PAINT)
    a.rect(band, cx - 1.3, 3.2, 2.6, 0.2, (188, 172, 150), 0.06, snow=0.9, gloss=londonfu.STONE)


def paint_cornice(a):
  a.ashlar("cornice", 0, 0, COLUMN, 2.0, STONE["pale"])
  a.rect("cornice", 0, 1.7, COLUMN, 0.3, (214, 208, 190), 0.08, snow=0.9, gloss=londonfu.STONE)
  for b in range(40):
    a.rect("cornice", b * 0.8 + 0.2, 0.7, 0.3, 0.8, (186, 178, 158), 0.05)


def paint_glass(a):
  """A saw-tooth's north light: panes of pale sky-grey glass between white-painted bars, brighter up the face, with a gutter along its foot."""
  a.rect("glass", 0, 0, COLUMN, 6.0, (170, 190, 206), -0.02, gloss=londonfu.GLASS)
  for c in range(int(COLUMN / 0.8)):
    for r in range(24):
      tone = 0.78 + 0.22 * r / 23 + a.rng.uniform(-0.05, 0.05)
      a.shade("glass", c * 0.8 + 0.05, r * 0.25 + 0.04, 0.72, 0.2, tone)
  for r in range(0, 25):
    a.rect("glass", 0, r * 0.25 - 0.02 if r else 0, COLUMN, 0.05, (226, 224, 216), 0.03, gloss=londonfu.PAINT)
  for c in range(int(COLUMN / 0.8) + 1):
    a.rect("glass", c * 0.8 - 0.025, 0, 0.05, 6.0, (226, 224, 216), 0.03, gloss=londonfu.PAINT)
  a.rect("glass", 0, 0, COLUMN, 0.3, (84, 88, 88), 0.06, gloss=londonfu.LEAD)


def paint_slate(a):
  a.slates("slate", 0, 0, COLUMN, 12.0, SLATE_TONE)


def paint_mansard(a):
  a.slates("mansard", 0, 0, COLUMN, 10.0, (70, 76, 88), course=0.2, length=0.26)
  for b in range(0):
    cx = b * 3.2 + 1.6
    a.rect("mansard", cx - 0.95, 2.2, 1.9, 2.6, (210, 204, 188), 0.06, snow=0.9, gloss=londonfu.STONE)
    glass(a, "mansard", cx - 0.6, 2.4, 1.2, 1.7, rows=5, cols=2)
    a.shape("mansard", cx - 0.95, 4.8, 1.9, 0.8, lambda d, k, _: d.polygon([(0, 0.8 * k), (0.95 * k, 0), (1.9 * k, 0.8 * k)], fill=255), colour=(210, 204, 188), lift=0.05,
            snow=0.9)


def paint_tile(a):
  a.slates("tile", 0, 0, COLUMN, 12.0, (158, 88, 62), course=0.3, length=0.22)


def paint_dormer(a):
  """One dormer front, 1.9 m wide and 3.4 high, at 0.65 m: stone, a window and a pediment."""
  a.rect("dormer", 0, 0, COLUMN, 4.0, (210, 204, 188), 0.0, snow=0.9, gloss=londonfu.STONE)
  glass(a, "dormer", 0.95, 0.4, 1.3, 1.9, rows=5, cols=2)
  a.rect("dormer", 0.65, 2.4, 1.9, 0.12, (196, 190, 176), 0.04, gloss=londonfu.STONE)


def paint_bank(a):
  bay = 6.4
  a.ashlar("bank", 0, 0, COLUMN, 16.0, STONE["pale"], course=0.36, length=0.72)
  a.ashlar("bank", 0, 0, COLUMN, 4.6, STONE["pale"], course=0.7, length=1.0, rusticated=0.025)
  for b in range(5):
    x0 = b * bay
    cx = x0 + bay / 2
    arched(a, "bank", cx - 0.95, 0.7, 1.9, 3.3, (190, 182, 164))
    for s in range(3):
      y0 = 4.6 + s * 3.8 + (0.4 if s == 0 else 0)
      hgt = 2.6 if s == 0 else 2.2
      glass(a, "bank", cx - 0.85, y0 + 0.4, 1.7, hgt, rows=7, cols=2)
      a.rect("bank", cx - 1.05, y0 + 0.4 + hgt, 2.1, 0.22, (216, 210, 192), 0.07, snow=0.9, gloss=londonfu.STONE)
      if s == 0:
        a.shape("bank", cx - 1.15, y0 + 0.62 + hgt, 2.3, 0.7, lambda d, k, _: d.polygon([(0, 0.7 * k), (1.15 * k, 0), (2.3 * k, 0.7 * k)], fill=255),
                colour=(214, 208, 190), lift=0.07, snow=0.9)
      a.rect("bank", cx - 1.0, y0 + 0.16, 2.0, 0.24, (210, 204, 186), 0.05, snow=0.95, gloss=londonfu.STONE)
    a.rect("bank", x0 - 0.02, 4.6, 0.6, 11.4, (216, 210, 192), 0.05)
    a.rect("bank", x0 + bay - 0.58, 4.6, 0.6, 11.4, (216, 210, 192), 0.05)
  a.rect("bank", 0, 4.5, COLUMN, 0.16, (200, 194, 176), 0.06, gloss=londonfu.STONE)
  a.rect("bank", 0, 15.7, COLUMN, 0.3, (214, 208, 190), 0.09, snow=0.9, gloss=londonfu.STONE)


def paint_gothic(a):
  bay = 4.0
  a.bricks("gothic", 0, 0, COLUMN, 16.0, BRICK["red"], spread=0.2)
  for b in range(8):
    cx = b * bay + bay / 2
    for s in range(4):
      y0 = s * 4.0
      pointed(a, "gothic", cx - 0.55, y0 + 0.8, 1.1, 2.6 if s else 2.8, (214, 204, 176), tracery=s > 0)
  for s in range(5):
    a.rect("gothic", 0, s * 4.0 - 0.05 if s else 0, COLUMN, 0.14, (204, 196, 170), 0.04, snow=0.95, gloss=londonfu.STONE)
  for b in range(9):
    a.rect("gothic", b * bay - 0.18, 0, 0.36, 16.0, (206, 198, 172), 0.05)


def paint_barracks(a):
  bay = 3.2
  a.ashlar("barracks", 0, 0, COLUMN, 12.0, STONE["pale"], course=0.3, length=0.6)
  for b in range(10):
    cx = b * bay + bay / 2
    for s in range(3):
      y0 = s * 3.8
      glass(a, "barracks", cx - 0.55, y0 + 0.9, 1.1, 2.0, rows=6, cols=2)
      a.rect("barracks", cx - 0.72, y0 + 2.9, 1.44, 0.2, (204, 198, 180), 0.06, snow=0.9, gloss=londonfu.STONE)
      a.rect("barracks", cx - 0.72, y0 + 0.7, 1.44, 0.2, (204, 198, 180), 0.06, snow=0.95, gloss=londonfu.STONE)
    a.rect("barracks", cx - 1.0, 0, 2.0, 0.08, (130, 124, 110), -0.02)
  for s in range(1, 4):
    a.rect("barracks", 0, s * 3.8 - 0.1, COLUMN, 0.16, (196, 190, 172), 0.05, gloss=londonfu.STONE)


def paint_cathedral(a):
  bay = 6.4
  a.ashlar("cathedral", 0, 0, COLUMN, 26.0, STONE["grey"], course=0.42, length=0.9, spread=0.09)
  for b in range(5):
    cx = b * bay + bay / 2
    pointed(a, "cathedral", cx - 1.35, 1.0, 1.1, 3.2, (190, 184, 170), tracery=False)
    pointed(a, "cathedral", cx + 0.25, 1.0, 1.1, 3.2, (190, 184, 170), tracery=False)
    pointed(a, "cathedral", cx - 1.5, 9.0, 1.2, 8.6, (186, 180, 164))
    pointed(a, "cathedral", cx + 0.3, 9.0, 1.2, 8.6, (186, 180, 164))
    pointed(a, "cathedral", cx - 0.8, 20.0, 1.6, 4.6, (186, 180, 164))
  for b in range(6):
    a.rect("cathedral", b * bay - 0.35, 0, 0.7, 26.0, (188, 182, 168), 0.09)
  a.rect("cathedral", 0, 5.6, COLUMN, 0.2, (196, 190, 176), 0.06, gloss=londonfu.STONE)
  a.rect("cathedral", 0, 18.6, COLUMN, 0.25, (196, 190, 176), 0.06, gloss=londonfu.STONE)


def paint_frame(a):
  bay = 4.0
  a.rect("frame", 0, 0, COLUMN, 16.0, (104, 108, 104), -0.05, gloss=londonfu.LEAD)
  for s in range(4):
    for b in range(8):
      x0 = b * bay
      y0 = s * 4.0

      def cross(d, k, _):
        d.line([(0, 4 * k), (4 * k, 0)], fill=255, width=6)
        d.line([(0, 0), (4 * k, 4 * k)], fill=255, width=6)
      a.shape("frame", x0, y0, 4.0, 4.0, cross, colour=(84, 90, 86), lift=0.04)
  for b in range(9):
    a.rect("frame", b * bay - 0.16, 0, 0.32, 16.0, (60, 66, 64), 0.06)
  for s in range(5):
    a.rect("frame", 0, s * 4.0 - 0.08 if s else 0, COLUMN, 0.2, (60, 66, 64), 0.06)
  a.rect("frame", 0, 0, COLUMN, 16.0, None)


def paint_stone(a):
  a.ashlar("stone", 0, 0, COLUMN, 10.0, STONE["pale"], course=0.36, length=0.72)
  for b in range(5):
    glass(a, "stone", b * 6.4 + 2.8, 3.0, 0.8, 2.6, rows=6, cols=1)
  a.rect("stone", 0, 9.6, COLUMN, 0.4, (214, 208, 190), 0.07, snow=0.9)


def paint_clock(a):
  """A clock face to each 6.4 m, a dial of 3 m with twelve hour marks, the quarters heavier, and two hands at ten past ten."""
  for b in range(5):
    cx = b * 6.4 + 3.2

    def dial(d, k, _, b=b):
      d.ellipse([0, 0, 3.0 * k, 3.0 * k], fill=255)
    a.shape("clock", cx - 1.5, 0.5, 3.0, 3.0, dial, colour=(60, 56, 50), lift=0.03, gloss=londonfu.PAINT)
    a.shape("clock", cx - 1.38, 0.62, 2.76, 2.76, lambda d, k, _: d.ellipse([0, 0, 2.76 * k, 2.76 * k], fill=255), colour=(244, 240, 228), lift=-0.01)

    def marks(d, k, _):
      c = 1.5 * k
      for h in range(12):
        ang = h * math.pi / 6
        r0, r1 = (1.08, 1.32) if h % 3 == 0 else (1.16, 1.32)
        d.line([(c + r0 * k * math.sin(ang), c - r0 * k * math.cos(ang)), (c + r1 * k * math.sin(ang), c - r1 * k * math.cos(ang))], fill=255,
               width=max(int(k * (0.08 if h % 3 == 0 else 0.05)), 2))
      for ang, length, width in ((math.radians(305), 0.78, 0.09), (math.radians(60), 1.08, 0.06)):
        d.line([(c, c), (c + length * k * math.sin(ang), c - length * k * math.cos(ang))], fill=255, width=max(int(k * width), 2))
    a.shape("clock", cx - 1.5, 0.5, 3.0, 3.0, marks, colour=(26, 26, 28), lift=0.03)



def paint_lead(a):
  """Lead sheet and asphalt: dull grey-green, with a seam every 0.6 m and a roll at each, streaked a little by weather."""
  a.rect("lead", 0, 0, COLUMN, 8.0, (104, 110, 104), 0.0, gloss=londonfu.LEAD)
  for i in range(int(COLUMN / 0.6)):
    a.rect("lead", i * 0.6, 0, 0.05, 8.0, (82, 88, 84), 0.025)
    a.shade("lead", i * 0.6 + 0.06, 0, 0.54, 8.0, a.rng.uniform(0.88, 1.08))
  for j in range(int(8.0 / 1.8)):
    a.rect("lead", 0, j * 1.8, COLUMN, 0.04, (90, 96, 92), 0.01)
  rows, cols = a.cells("lead", 0, 0, COLUMN, 8.0)
  a.snow[rows, cols] = 0.9


def paint_iron(a):
  """Riveted sheet iron, painted dull green-grey: plates 1.2 by 2.4 m with a row of rivets down each edge, rust at the seams."""
  a.rect("iron", 0, 0, COLUMN, 8.0, (82, 92, 84), 0.0, gloss=londonfu.LEAD)
  for i in range(int(COLUMN / 1.2) + 1):
    a.rect("iron", i * 1.2 - 0.02, 0, 0.04, 8.0, (60, 64, 58), 0.015)
    for j in range(40):
      a.rect("iron", i * 1.2 + 0.07, j * 0.2 + 0.05, 0.05, 0.05, (104, 112, 104), 0.02)
      a.rect("iron", i * 1.2 - 0.12, j * 0.2 + 0.05, 0.05, 0.05, (104, 112, 104), 0.02)
  for j in range(int(8.0 / 2.4) + 1):
    a.rect("iron", 0, j * 2.4 - 0.02, COLUMN, 0.04, (110, 70, 48), 0.015)
  for i in range(int(COLUMN / 1.2)):
    a.shade("iron", i * 1.2 + 0.08, 0, 1.04, 8.0, a.rng.uniform(0.86, 1.1))
  rows, cols = a.cells("iron", 0, 0, COLUMN, 8.0)
  a.snow[rows, cols] = 0.9


def paint_gable(a):
  """Plain ashlar for a gable 19.2 m across and 12 m high, with a rose window centred 6.6 m up: a ring of stone, twelve spokes and a circle of small lights."""
  a.ashlar("gable", 0, 0, COLUMN, 12.0, STONE["grey"], course=0.42, length=0.9, spread=0.09)
  cx, cy, r = 9.6, 3.3, 1.9

  def disc(rad):
    return lambda d, k, _: d.ellipse([0, 0, 2 * rad * k, 2 * rad * k], fill=255)
  a.shape("gable", cx - r - 0.3, cy - r - 0.3, 2 * r + 0.6, 2 * r + 0.6, disc(r + 0.3), colour=(196, 190, 174), lift=0.05, gloss=londonfu.STONE)
  a.shape("gable", cx - r, cy - r, 2 * r, 2 * r, disc(r), colour=(36, 42, 58), lift=-0.14, gloss=londonfu.GLASS)

  def spokes(d, k, _):
    c = (r + 0.3) * k
    for h in range(12):
      ang = h * math.pi / 6
      d.line([(c, c), (c + r * k * math.sin(ang), c - r * k * math.cos(ang))], fill=255, width=max(int(0.12 * k), 2))
    for rad in (0.55, r):
      d.ellipse([c - rad * k, c - rad * k, c + rad * k, c + rad * k], outline=255, width=max(int(0.14 * k), 2))
  a.shape("gable", cx - r - 0.3, cy - r - 0.3, 2 * r + 0.6, 2 * r + 0.6, spokes, colour=(196, 190, 174), lift=0.04)


PAINTERS = [paint_arch, lambda a: paint_arch(a, "arch_r", "red"), paint_door, lambda a: paint_door(a, "door_r", "red"), paint_mill, paint_plain,
            lambda a: paint_plain(a, "plain_r", "red"), lambda a: paint_plain(a, "plain_b", "brown"), paint_lead, paint_iron, paint_gable, paint_tile, paint_dormer, paint_cornice, paint_glass, paint_slate, paint_mansard, paint_bank, paint_gothic,
            paint_barracks, paint_cathedral, paint_frame, paint_stone, paint_clock]


def paint(path, seed=1916):
  """Paints the atlas at `path` with its normal map, winter's and the specular maps."""
  import numpy as np
  a = Atlas(seed)
  for painter in PAINTERS:
    painter(a)
  noise = a.nprng.standard_normal((TALL // 64, WIDTH // 64)).astype(np.float32)
  from scipy import ndimage
  broad = ndimage.zoom(noise, 64, order=1)[:TALL, :WIDTH]
  a.colour *= (1 + 0.025 * broad)[..., None]
  write_texture(path, a.colour, a.height, a.snow, K, a.shine, londonfu.SPECULARITY)


# the buildings: each `(far, near, footprint)`; x along the length and y across it, the front to the south (y low), z up from the ground


def pediment(near, x0, x1, y, z, rise, depth=1.2):
  """A triangular pediment facing south: its front in stone, with a cornice beam under it, and the slate of its two slopes."""
  near.quad([(x0, y, z), (x1, y, z), ((x0 + x1) / 2, y, z + rise)], [uv("stone", 0, 0), uv("stone", x1 - x0, 0), uv("stone", (x1 - x0) / 2, rise)],
            (0.0, -1.0, 0.0))
  slope = math.hypot((x1 - x0) / 2, rise)
  for sign, xa in ((-1, x0), (1, x1)):
    nx = sign * rise / slope
    near.quad([(xa, y, z), ((x0 + x1) / 2, y, z + rise), ((x0 + x1) / 2, y + depth, z + rise), (xa, y + depth, z)],
              [uv("slate", 2, 6)] * 4, (nx, 0.0, (x1 - x0) / 2 / slope))


def beam(near, x0, y0, x1, y1, z0, z1, band="stone"):
  """A box, in a band's texture at its own metres: a solid lintel, a coping, a stair."""
  near.box(x0, y0, x1, y1, z0, z1, band)
  near.quad([(x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1)], [uv(band, 0, 0), uv(band, min(x1 - x0, COLUMN), 0), uv(band, min(x1 - x0, COLUMN),
            min(y1 - y0, BANDS[band][2])), uv(band, 0, min(y1 - y0, BANDS[band][2]))], (0.0, 0.0, 1.0))


def corniced(near, x0, y0, x1, y1, z, out=0.5, band="cornice", high=2.0):
  """A cornice round a rectangle's top, out of its walls by `out`, in four projecting boxes."""
  for a, b, c, d in ((x0 - out, y0 - out, x1 + out, y0), (x0 - out, y1, x1 + out, y1 + out), (x0 - out, y0, x0, y1), (x1, y0, x1 + out, y1)):
    near.box(a, b, c, d, z - high + 0.6, z + 0.6, band)
    near.quad([(a, b, z + 0.6), (c, b, z + 0.6), (c, d, z + 0.6), (a, d, z + 0.6)], [uv(band, 0, 0), uv(band, min(c - a, COLUMN), 0),
              uv(band, min(c - a, COLUMN), min(d - b, high)), uv(band, 0, min(d - b, high))], (0.0, 0.0, 1.0))


def chimney(near, x, y, z, width=1.2, tall=4.0, band="plain"):
  near.box(x - width / 2, y - width / 2, x + width / 2, y + width / 2, z, z + tall, band)
  near.flat(x - width / 2 - 0.1, y - width / 2 - 0.1, x + width / 2 + 0.1, y + width / 2 + 0.1, z + tall)


def warehouse(tone=""):
  far, near = Mesh(), Mesh()
  L, D, H = 64.0, 16.0, 18.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, f"door{tone}")
  far.wall((x1, y1), (x0, y1), 0, H, f"arch{tone}")
  far.wall((x1, y0), (x1, y1), 0, H, f"plain{tone}")
  far.wall((x0, y1), (x0, y0), 0, H, f"plain{tone}")
  far.roof(x0, y0, x1, y1, H, 5.0)
  for x in range(-28, 29, 8):
    chimney(near, x, 0, H + 4.9, 1.2, 2.2)
  corniced(near, x0, y0, x1, y1, H, 0.35)
  for x in (-24, -8, 8, 24):
    near.box(x - 0.2, y0 - 1.6, x + 0.2, y0, H - 0.6, H + 1.2, f"plain{tone}")
    near.box(x - 0.2, y0 - 1.6, x + 0.2, y0 - 1.3, H - 0.3, H + 0.1, f"plain{tone}")
  return far, near, [(x0, y0, x1, y1)]


def warehouse_low(tone="_r"):
  far, near = Mesh(), Mesh()
  L, D, H = 48.0, 16.0, 10.8
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, f"door{tone}")
  far.wall((x1, y1), (x0, y1), 0, H, f"arch{tone}")
  far.wall((x1, y0), (x1, y1), 0, H, f"plain{tone}")
  far.wall((x0, y1), (x0, y0), 0, H, f"plain{tone}")
  for i in range(3):
    xa = x0 + i * 16.0

    def gable(m, xa=xa, i=i):
      m.roof(y0, xa, y1, xa + 16.0, H, 4.5, "tile", f"plain{tone}", 0.0, (True, True))
    add_swapped(far, gable)
  for i in range(3):
    chimney(near, x0 + 8 + i * 16, 0, H + 4.4, 1.2, 2.4, f"plain{tone}")
  corniced(near, x0, y0, x1, y1, H, 0.3)
  return far, near, [(x0, y0, x1, y1)]


def factory():
  far, near = Mesh(), Mesh()
  L, D, H = 48.0, 32.0, 6.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.box(x0, y0, x1, y1, 0, H, "plain_b")
  rise = 3.0
  for i in range(4):
    ya = y0 + i * 8.0
    for piece in range(int(math.ceil(L / COLUMN))):
      xa, xb = x0 + piece * COLUMN, min(x0 + (piece + 1) * COLUMN, x1)
      span = xb - xa
      slope = math.hypot(8.0, rise)
      far.quad([(xa, ya, H), (xb, ya, H), (xb, ya + 8.0, H + rise), (xa, ya + 8.0, H + rise)],
               [uv("slate", 0, 0), uv("slate", span, 0), uv("slate", span, slope), uv("slate", 0, slope)], (0.0, -rise / slope, 8.0 / slope))
      far.quad([(xa, ya + 8.0, H + rise), (xb, ya + 8.0, H + rise), (xb, ya + 8.0, H), (xa, ya + 8.0, H)],
               [uv("glass", 0, rise), uv("glass", span, rise), uv("glass", span, 0), uv("glass", 0, 0)], (0.0, 1.0, 0.0))
    for xa, sign in ((x0, -1.0), (x1, 1.0)):
      far.quad([(xa, ya, H), (xa, ya + 8.0, H), (xa, ya + 8.0, H + rise)], [uv("plain_b", 0, H), uv("plain_b", 8.0, H), uv("plain_b", 8.0, H + rise)], (sign, 0.0, 0.0))
  cylinder(near, x1 - 6, y1 - 4, 1.0, 0.8, H + 3.0, H + 26.0, 12, "plain_b", 0.0, 10.0)
  near.flat(x1 - 7.2, y1 - 5.2, x1 - 4.8, y1 - 2.8, H + 26.2)
  return far, near, [(x0, y0, x1, y1)]


def mill():
  far, near = Mesh(), Mesh()
  L, D, H = 32.0, 16.0, 16.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "mill")
  far.wall((x1, y1), (x0, y1), 0, H, "mill")
  far.wall((x1, y0), (x1, y1), 0, H, "plain_b")
  far.wall((x0, y1), (x0, y0), 0, H, "plain_b")
  far.roof(x0, y0, x1, y1, H, 4.0, "slate", "plain_b")
  corniced(near, x0, y0, x1, y1, H, 0.3)
  near.box(-1.6, -1.6, 1.6, 1.6, H + 3.9, H + 6.0, "plain_b")
  chimney(near, -10, 0, H + 3.8, 1.4, 3.0, "plain_b")
  chimney(near, 10, 0, H + 3.8, 1.4, 3.0, "plain_b")
  return far, near, [(x0, y0, x1, y1)]


def boiler_house():
  far, near = Mesh(), Mesh()
  L, D, H = 24.0, 16.0, 9.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.box(x0, y0, x1, y1, 0, H, "plain_r")
  far.roof(x0, y0, x1, y1, H, 3.0, "slate", "plain_r")
  cx, cy = x1 + 4.0, 0.0
  section = 15.625
  base, top = 2.4, 1.3
  for i in range(3):
    ra = base + (top - base) * i / 3
    rb = base + (top - base) * (i + 1) / 3
    cylinder(far, cx, cy, ra, rb, i * section, (i + 1) * section, 12, "plain_r", 0.0, 10.0)
  cylinder(near, cx, cy, 1.45, 1.55, 45.0, 46.0, 12, "stone", 0.0, 1.0)
  near.flat(cx - 1.2, cy - 1.2, cx + 1.2, cy + 1.2, 46.0)
  beam(near, cx - 3.0, cy - 3.0, cx + 3.0, cy + 3.0, 0, 3.0, "plain_r")
  return far, near, [(x0, y0, x1, y1), (cx - 3.0, cy - 3.0, cx + 3.0, cy + 3.0)]


def gasholder():
  """A drum of riveted iron standing in a lattice frame: sixteen guide columns stand clear of it, higher than its cap, and are tied by girders."""
  far, near = Mesh(), Mesh()
  n, side, H = 16, 8.0, 16.0
  r = side / (2 * math.sin(math.pi / n))
  drum = ring(0.0, 0.0, r * 0.84, n, math.pi / n)
  prism(far, drum, 0, H, "iron")
  cap(far, drum, H + 1.6, "iron")
  for i in range(n):
    p, q = drum[i], drum[(i + 1) % n]
    far.quad([(p[0], p[1], H), (q[0], q[1], H), (q[0] * 0.9, q[1] * 0.9, H + 1.6), (p[0] * 0.9, p[1] * 0.9, H + 1.6)],
             [uv("iron", 0, 0), uv("iron", 6.0, 0), uv("iron", 6.0, 1.6), uv("iron", 0, 1.6)],
             (math.cos(math.pi * (2 * i + 1) / n) * 0.3, math.sin(math.pi * (2 * i + 1) / n) * 0.3, 0.95))
  columns = ring(0.0, 0.0, r, n, math.pi / n)
  top = H + 7.0
  for p in columns:
    far.box(p[0] - 0.35, p[1] - 0.35, p[0] + 0.35, p[1] + 0.35, 0, top, "frame")
  for z in (top - 0.4, H * 0.5):
    for i in range(n):
      p, q = columns[i], columns[(i + 1) % n]
      near.box(min(p[0], q[0]) - 0.15, min(p[1], q[1]) - 0.15, max(p[0], q[0]) + 0.15, max(p[1], q[1]) + 0.15, z, z + 0.5, "frame")
  return far, near, [(-r - 0.4, -r - 0.4, r + 0.4, r + 0.4)]


def goods_shed():
  far, near = Mesh(), Mesh()
  L, D, H = 48.0, 16.0, 5.6
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.box(x0, y0, x1, y1, 0, H, "plain_b", sides="sewn")
  far.roof(x0, y0, x1, y1, H, 3.0, "tile", "plain_b")
  near.box(x0 - 0.2, y0 - 4.0, x1 + 0.2, y0, H - 0.8, H - 0.4, "plain_b")
  near.quad([(x0 - 0.2, y0 - 4.0, H - 0.4), (x1 + 0.2, y0 - 4.0, H - 0.4), (x1 + 0.2, y0, H - 0.4), (x0 - 0.2, y0, H - 0.4)], [uv("tile", 0, 0), uv("tile", COLUMN, 0),
            uv("tile", COLUMN, 4), uv("tile", 0, 4)], (0.0, 0.0, 1.0))
  for x in range(-22, 23, 8):
    near.box(x - 0.15, y0 - 3.8, x + 0.15, y0 - 3.5, 0, H - 0.8, "plain_b")
  return far, near, [(x0, y0 - 4.0, x1, y1)]


def barracks():
  far, near = Mesh(), Mesh()
  L, D, H = 64.0, 12.8, 11.4
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "barracks")
  far.wall((x1, y1), (x0, y1), 0, H, "barracks")
  far.wall((x1, y0), (x1, y1), 0, H, "barracks")
  far.wall((x0, y1), (x0, y0), 0, H, "barracks")
  far.roof(x0, y0, x1, y1, H, 4.5, "slate", "barracks")
  px0, px1 = -9.6, 9.6
  far.box(px0, y0 - 2.0, px1, y0, 0, H, "barracks", sides="senw")
  far.roof(px0, y0 - 2.0, px1, y0 + 1.0, H, 3.0, "slate", "barracks", closed=(True, True))
  for x in range(-28, 29, 8):
    chimney(near, x, 0, H + 4.4, 1.2, 2.2, "plain")
  corniced(near, x0, y0, x1, y1, H, 0.3)
  return far, near, [(x0, y0 - 2.0, x1, y1)]


def bank():
  far, near = Mesh(), Mesh()
  L, D, H = 32.0, 25.6, 16.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "bank")
  far.wall((x1, y1), (x0, y1), 0, H, "bank")
  far.wall((x1, y0), (x1, y1), 0, H, "bank")
  far.wall((x0, y1), (x0, y0), 0, H, "bank")
  far.flat(x0, y0, x1, y1, H)
  corniced(near, x0, y0, x1, y1, H, 0.7)
  # the portico: six columns on a platform, and a pediment over them
  zb = 0.9
  beam(near, -10.5, y0 - 5.4, 10.5, y0, 0, zb)
  for i in range(6):
    cylinder(near, -9.6 + i * 3.84, y0 - 3.4, 0.55, 0.5, zb, zb + 11.0, 12, "stone", 0.0, 10.0)
  beam(near, -10.2, y0 - 4.6, 10.2, y0, zb + 11.0, zb + 12.2)
  pediment(near, -10.2, 10.2, y0 - 4.6, zb + 12.2, 2.8, 4.6)
  return far, near, [(x0, y0 - 5.4, x1, y1)]


def government():
  far, near = Mesh(), Mesh()
  L, D, H = 51.2, 19.2, 16.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "bank")
  far.wall((x1, y1), (x0, y1), 0, H, "bank")
  far.wall((x1, y0), (x1, y1), 0, H, "bank")
  far.wall((x0, y1), (x0, y0), 0, H, "bank")
  far.roof(x0, y0, x1, y1, H, 3.5, "slate", "bank")
  px0, px1 = -6.4, 6.4
  far.box(px0, y0 - 2.4, px1, y0, 0, H, "bank", sides="sew")
  far.box(px0, y0 - 2.4, px1, y0, H, H + 3.0, "stone", sides="sew")
  corniced(near, x0, y0, x1, y1, H, 0.6)
  pediment(near, px0 - 0.6, px1 + 0.6, y0 - 2.4, H + 3.0, 3.2, 3.0)
  far.quad([(px0, y0 - 2.4, H + 3.0), (px1, y0 - 2.4, H + 3.0), (px1, y0, H + 3.0), (px0, y0, H + 3.0)], [uv("lead", 0, 0), uv("lead", 12.8, 0), uv("lead", 12.8, 2.4),
           uv("lead", 0, 2.4)], (0.0, 0.0, 1.0))
  for x in range(-22, 23, 11):
    chimney(near, x, 0, H + 3.5, 1.4, 2.4, "stone")
  return far, near, [(x0, y0 - 2.4, x1, y1)]


def museum():
  far, near = Mesh(), Mesh()
  L, D, H = 51.2, 19.2, 12.2
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "bank")
  far.wall((x1, y1), (x0, y1), 0, H, "bank")
  far.wall((x1, y0), (x1, y1), 0, H, "bank")
  far.wall((x0, y1), (x0, y0), 0, H, "bank")
  far.flat(x0, y0, x1, y1, H)
  drum = ring(0.0, 0.0, 6.4, 16)
  prism(far, drum, H, H + 5.0, "stone")
  dome(far, 0.0, 0.0, 6.4, H + 5.0, 16, 6, "slate")
  corniced(near, x0, y0, x1, y1, H, 0.6)
  zb = 0.9
  beam(near, -24.0, y0 - 4.6, 24.0, y0, 0, zb)
  for i in range(13):
    cylinder(near, -22.4 + i * 3.73, y0 - 2.8, 0.45, 0.4, zb, zb + 10.0, 12, "stone", 0.0, 10.0)
  beam(near, -23.4, y0 - 3.4, 23.4, y0, zb + 10.0, zb + 11.0)
  return far, near, [(x0, y0 - 4.6, x1, y1)]


def gothic_block():
  far, near = Mesh(), Mesh()
  L, D, H = 32.0, 16.0, 16.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "gothic")
  far.wall((x1, y1), (x0, y1), 0, H, "gothic")
  far.wall((x1, y0), (x1, y1), 0, H, "plain_r")
  far.wall((x0, y1), (x0, y0), 0, H, "plain_r")
  far.roof(x0, y0, x1, y1, H, 6.0, "slate", "plain_r")
  tx, ty = x0 - 6.4, y0
  far.box(tx, ty, tx + 6.4, ty + 6.4, 0, 16.0, "gothic", sides="sewn")
  far.box(tx, ty, tx + 6.4, ty + 6.4, 16.0, 26.0, "stone")
  far.box(tx, ty, tx + 6.4, ty + 6.4, 26.0, 30.0, "stone", skip=0.0)
  far.flat(tx - 0.3, ty - 0.3, tx + 6.7, ty + 6.7, 30.0, "stone")
  pyramid(far, tx + 3.2, ty + 3.2, 3.4, 30.0, 12.0)
  for c in ((tx, ty), (tx + 6.4, ty), (tx, ty + 6.4), (tx + 6.4, ty + 6.4)):
    near.box(c[0] - 0.5, c[1] - 0.5, c[0] + 0.5, c[1] + 0.5, 26.0, 32.0, "stone")
  corniced(near, x0, y0, x1, y1, H, 0.3, "cornice", 1.4)
  return far, near, [(tx, y0, x1, y1)]


def dormer(near, cx, y, z, sign):
  """A dormer window standing on a roof slope facing `sign` (-1 south, +1 north): a stone front with its window, a pitched roof of slate, cheeks of slate,
  its front at `y` and at height `z` where it meets the slope, which rises 7 m in 8."""
  back = -sign
  w, h, ridge = 0.95, 2.6, 3.4
  cut_eave, cut_ridge = h / 0.875, ridge / 0.875
  front = [(cx - w, y, z), (cx + w, y, z), (cx + w, y, z + h), (cx, y, z + ridge), (cx - w, y, z + h)]
  near.face(front, [uv("dormer", 0.65, 0), uv("dormer", 2.55, 0), uv("dormer", 2.55, h), uv("dormer", 1.6, ridge), uv("dormer", 0.65, h)], (0.0, sign, 0.0))
  for side in (-1, 1):
    x = cx + side * w
    near.face([(x, y, z), (x, y + back * cut_eave, z + h), (x, y, z + h)], [uv("slate", 2, 6)] * 3, (float(side), 0.0, 0.0))
    near.face([(x, y, z + h), (cx, y, z + ridge), (cx, y + back * cut_ridge, z + ridge), (x, y + back * cut_eave, z + h)],
              [uv("slate", 2, 5), uv("slate", 3, 5), uv("slate", 3, 8), uv("slate", 2, 8)], (side * 0.5, sign * 0.1, 0.85))


def hotel_de_ville():
  far, near = Mesh(), Mesh()
  L, D, H = 38.4, 16.0, 12.2
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "bank")
  far.wall((x1, y1), (x0, y1), 0, H, "bank")
  far.wall((x1, y0), (x1, y1), 0, H, "bank")
  far.wall((x0, y1), (x0, y0), 0, H, "bank")
  far.roof(x0, y0, x1, y1, H, 7.0, "mansard", "bank")
  tx, ty = -3.2, y0 + 3.2
  far.box(tx, ty, tx + 6.4, ty + 6.4, H, H + 10.0, "stone", sides="sewn")
  far.box(tx, ty, tx + 6.4, ty + 6.4, H + 10.0, H + 14.0, "clock")
  far.flat(tx - 0.3, ty - 0.3, tx + 6.7, ty + 6.7, H + 14.0, "stone")
  dome(far, tx + 3.2, ty + 3.2, 3.4, H + 14.0, 12, 5, "mansard")
  corniced(near, x0, y0, x1, y1, H, 0.6)
  pediment(near, -6.4, 6.4, y0 - 0.0, H, 2.6, 1.4)
  inset, rise = 8.0 / math.hypot(8.0, 7.0), 7.0 / math.hypot(8.0, 7.0)
  for i in range(12):
    cx = x0 + 1.6 + i * 3.2
    s = 2.4
    dormer(near, cx, y1 - s * inset, H + s * rise, 1)
    if abs(cx) > 4.8:
      dormer(near, cx, y0 + s * inset, H + s * rise, -1)
  return far, near, [(x0, y0, x1, y1)]


def cathedral():
  far, near = Mesh(), Mesh()
  tx0, tx1 = 6.4, 25.6
  wy0, wy1 = -22.4, 22.4
  L, D, H = 51.2, 19.2, 26.0
  x0, x1, y0, y1 = -L / 2, L / 2, -D / 2, D / 2
  far.wall((x0, y0), (x1, y0), 0, H, "cathedral")
  far.wall((x1, y1), (x0, y1), 0, H, "cathedral")
  far.wall((x1, y0), (x1, y1), 0, H, "cathedral")
  far.wall((x0, y1), (x0, y0), 0, H, "cathedral")
  far.roof(x0, y0, (tx0 + tx1) / 2, y1, H, 8.0, "slate", "gable", closed=(True, True), gable=True)
  far.wall((tx0, wy1), (tx0, y1), 0, H, "cathedral")
  far.wall((tx0, y0), (tx0, wy0), 0, H, "cathedral")
  def cross(m):
    m.roof(wy0, tx0, wy1, tx1, H, 8.0, "slate", "gable", gable=True)
  add_swapped(far, cross)
  far.wall((tx1, wy0), (tx1, y0), 0, H, "cathedral")
  far.wall((tx1, y1), (tx1, wy1), 0, H, "cathedral")
  far.wall((tx0, wy0), (tx1, wy0), 0, H, "cathedral")
  far.wall((tx1, wy1), (tx0, wy1), 0, H, "cathedral")
  for ty0 in (y0, y1 - 6.4):
    far.box(x0, ty0, x0 + 6.4, ty0 + 6.4, 0, H, "cathedral", sides="swn")
    far.box(x0, ty0, x0 + 6.4, ty0 + 6.4, H, H + 10.0, "stone")
    far.flat(x0 - 0.3, ty0 - 0.3, x0 + 6.7, ty0 + 6.7, H + 10.0, "stone")
    pyramid(far, x0 + 3.2, ty0 + 3.2, 3.4, H + 10.0, 16.0)
  for i in range(8):
    xb = x0 + 6.4 + i * 6.4
    near.box(xb - 0.35, y0 - 0.9, xb + 0.35, y0, 0, 20.0, "cathedral")
    near.box(xb - 0.35, y1, xb + 0.35, y1 + 0.9, 0, 20.0, "cathedral")
  return far, near, [(x0, y0, x1, y1), (tx0, wy0, tx1, wy1)]


BUILDINGS = {"warehouse": warehouse, "warehouse-red": lambda: warehouse("_r"), "warehouse-low": warehouse_low, "warehouse-low-y": lambda: warehouse_low(""), "factory": factory, "mill": mill, "boiler-house": boiler_house, "gasholder": gasholder,
             "goods-shed": goods_shed, "barracks": barracks, "bank": bank, "government": government, "museum": museum, "gothic-block": gothic_block,
             "hotel-de-ville": hotel_de_ville, "cathedral": cathedral}



INDUSTRIAL = ["warehouse", "warehouse-red", "warehouse-low", "warehouse-low-y", "factory", "mill", "boiler-house", "gasholder", "goods-shed"]
CIVIC = ["barracks", "bank", "government", "museum", "gothic-block", "hotel-de-ville", "cathedral"]
MATERIAL = f"{SHARED}/atlas"


def write_mat(directory):
  with open(os.path.join(directory, "atlas.mat"), "w") as f:
    f.write(f"{{\n\tdiffusemap {MATERIAL}\n\troughness 1.3\n\tspecularity {londonfu.SPECULARITY:g}\n}}\n")


def write_models(directory, seed=1916, only=None):
  """Writes the buildings' models and their atlas under `directory`, a game data's models/... directory. Returns the names and footprints."""
  os.makedirs(directory, exist_ok=True)
  out = {}
  for name, build in BUILDINGS.items():
    if only and name not in only:
      continue
    far, near, footprint = build()
    write_obj(os.path.join(directory, f"{name}_far.obj"), MATERIAL, far.faces)
    write_obj(os.path.join(directory, f"{name}_near.obj"), MATERIAL, near.faces)
    out[name] = (len(far.faces), len(near.faces), footprint)
  paint(os.path.join(directory, "atlas.jpg"), seed)
  write_mat(directory)
  return out


def write_showcase(directory, names=None, gap=14.0, stem="showcase"):
  """One model of all the buildings side by side along x, facing south, for the viewer: showcase.obj."""
  faces = []
  x = 0.0
  for name, build in BUILDINGS.items():
    if names and name not in names:
      continue
    far, near, footprint = build()
    x0 = min(f[0] for f in footprint)
    x1 = max(f[2] for f in footprint)
    shift = x - x0
    for mesh in (far, near):
      for corners, normal, uvs in mesh.faces:
        faces.append(([(cx + shift, cy, cz) for cx, cy, cz in corners], normal, uvs))
    x += (x1 - x0) + gap
  write_obj(os.path.join(directory, f"{stem}.obj"), MATERIAL, faces)


def main(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  p.add_argument("--models", required=True, metavar="DIR", help="a game data's models/... directory to write the buildings' models and atlas to")
  p.add_argument("--only", nargs="*", help="the buildings to write (default all)")
  p.add_argument("--showcase", metavar="DIR", help="also write the showcases, the buildings side by side, to this directory, which is not the game's: nothing uses them in the game")
  p.add_argument("--seed", type=int, default=1916)
  args = p.parse_args(argv)
  out = write_models(args.models, args.seed, args.only)
  for name, (far, near, footprint) in out.items():
    print(f"{name}: {far} far faces, {near} near faces")
  if args.showcase:
    os.makedirs(args.showcase, exist_ok=True)
    write_showcase(args.showcase, INDUSTRIAL, stem="showcase-industrial")
    write_showcase(args.showcase, CIVIC, stem="showcase-civic")
  return 0


if __name__ == "__main__":
  sys.exit(main())
