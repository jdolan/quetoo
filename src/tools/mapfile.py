"""Read and write Quake .map files in the Valve 220 format, for brushfu, terrainfu and sceneryfu.

A map is a list of entities, each an ordered dictionary of keys and a list of brushes. A brush is kept
as its lines, verbatim, so that a map passes through these tools unchanged but for what each one adds.
The brushes that the tools make have integer points wherever they can, so that neighbours meet exactly.
"""

import math
import os
import re
import sys
import tempfile
from dataclasses import dataclass, field
from itertools import combinations

from toolcommon import is_16bit, open_image

HEADER = "// Game: Quetoo\n// Format: Quake3 (Valve)\n"
CAULK = "common/caulk"
CLIP = "common/clip"
# a building's hull: its game's material makes it solid, detail and undrawn, so that it stops aircraft,
# bullets, bombs and sight alike, and splits no vis
HULL = "common/hull"
SKY = "common/sky"
SCALE = 0.25
PLACES = 5  # the decimals of what a tool computes, a face's points and axes, which need not be whole

# quemap halves any node larger than the block size, and MAX_BSP_BLOCKS is 0x400
BLOCK_SIZES = (512, 1024, 2048, 4096, 8192, 16384)
MAX_BLOCKS = 512


class MapError(ValueError):
  pass


def cross3(a, b):
  return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def sub3(a, b):
  return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def dot3(a, b):
  return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


@dataclass
class Face:
  """A brush face: its outward normal and distance, the points on it, and the three that define it."""
  normal: tuple
  dist: int
  points: list
  triple: tuple


@dataclass
class Brush:
  """A brush that a tool made: its face lines, its corners and its faces."""
  lines: list
  points: list
  faces: list


def axial_axes(n):
  ax, ay, az = abs(n[0]), abs(n[1]), abs(n[2])
  if az >= ax and az >= ay:
    return "1 0 0", "0 -1 0"
  if ax >= ay:
    return "0 1 0", "0 0 -1"
  return "1 0 0", "0 0 -1"


def face_line(face: Face, texture: str = CAULK, scale: float = SCALE) -> str:
  """A face with neutral, axial texture alignment."""
  pts = " ".join(f"( {p[0]} {p[1]} {p[2]} )" for p in face.triple)
  u, v = axial_axes(face.normal)
  return f"{pts} {texture} [ {u} 0 ] [ {v} 0 ] 0 {scale} {scale}"


def fmt(v: float, places: int = 6) -> str:
  """A number as a .map spells it: to `places` decimals, its trailing zeros dropped, and never -0."""
  text = ("%.*f" % (places, v)).rstrip("0").rstrip(".")
  return "0" if text == "-0" else text


def plane_axes(normal):
  """Two unit vectors that run in a plane that faces `normal`, the first of them level. It needs numpy."""
  import numpy as np
  s = np.cross(normal, np.array([0.0, 0.0, 1.0]))
  s = np.array([1.0, 0.0, 0.0]) if np.linalg.norm(s) < 1e-6 else s / np.linalg.norm(s)
  return s, np.cross(normal, s)


def plane_points(normal, through) -> str:
  """Three points of the plane through `through` that faces `normal`, as a face spells them."""
  s, t = plane_axes(normal)
  points = (through + 64 * s, through, through + 64 * t)
  return " ".join("( %s )" % " ".join(fmt(c, PLACES) for c in p) for p in points)


def textured_face(normal, through, texture: str, u, v, su, sv, scale: float) -> str:
  """The line of a face that faces `normal` through `through`, numpy arrays, its texture laid along the axes `u` and
  `v`, shifted by `su` and `sv` texels, `scale` units to a texel."""
  axes = " ".join("[ %s ]" % " ".join(fmt(c, PLACES) for c in (*axis, shift)) for axis, shift in ((u, su), (v, sv)))
  return f"{plane_points(normal, through)} {texture} {axes} 0 {fmt(scale, PLACES)} {fmt(scale, PLACES)}"


def caulked(normal, through) -> str:
  """The line of a face of the plane through `through` that faces `normal`, which is never drawn."""
  s, t = plane_axes(normal)
  return textured_face(normal, through, CAULK, s, t, 0, 0, SCALE)


def box_brush(mins, maxs, textures, scale: float) -> list:
  """The lines of an axial box. `textures` gives each face its texture, in the order -x -y -z +z +y +x."""
  (x1, y1, z1), (x2, y2, z2) = mins, maxs

  def line(p0, p1, p2, texture, u, v):
    points = " ".join("( %s )" % " ".join(fmt(c) for c in p) for p in (p0, p1, p2))
    axes = "[ %s 0 ] [ %s 0 ]" % (" ".join(fmt(c) for c in u), " ".join(fmt(c) for c in v))
    return "%s %s %s 0 %s %s 0 0 0" % (points, texture, axes, fmt(scale), fmt(scale))

  return [
    line((x1, y1, z1), (x1, y1 + 1, z1), (x1, y1, z1 + 1), textures[0], (0, 1, 0), (0, 0, -1)),
    line((x1, y1, z1), (x1, y1, z1 + 1), (x1 + 1, y1, z1), textures[1], (1, 0, 0), (0, 0, -1)),
    line((x1, y1, z1), (x1 + 1, y1, z1), (x1, y1 + 1, z1), textures[2], (1, 0, 0), (0, -1, 0)),
    line((x2, y2, z2), (x2, y2 + 1, z2), (x2 + 1, y2, z2), textures[3], (1, 0, 0), (0, -1, 0)),
    line((x2, y2, z2), (x2 + 1, y2, z2), (x2, y2, z2 + 1), textures[4], (1, 0, 0), (0, 0, -1)),
    line((x2, y2, z2), (x2, y2, z2 + 1), (x2, y2 + 1, z2), textures[5], (0, 1, 0), (0, 0, -1)),
  ]


def prism_brush(outline, bottom, top, texture: str, scale: float = SCALE) -> list:
  """The lines of an upright prism over a convex outline, its corners counterclockwise from above, from
  `bottom` to `top`. Every face takes `texture`, with neutral, axial alignment."""
  over = [(x, y, top) for x, y in outline]
  under = [(x, y, bottom) for x, y in outline]
  faces = [((0, 0, 1), (over[0], over[2], over[1])), ((0, 0, -1), tuple(under[:3]))]
  for k, (p, q) in enumerate(zip(outline, outline[1:] + outline[:1])):
    faces.append(((q[1] - p[1], p[0] - q[0], 0), (over[k], over[(k + 1) % len(outline)], under[k])))
  lines = []
  for normal, triple in faces:
    points = " ".join("( %s )" % " ".join(fmt(c) for c in p) for p in triple)
    u, v = axial_axes(normal)
    lines.append(f"{points} {texture} [ {u} 0 ] [ {v} 0 ] 0 {fmt(scale)} {fmt(scale)}")
  return lines


def block_size(mins, maxs) -> int:
  """The smallest `block_size` for which quemap splits a map of these bounds into few enough blocks.

  quemap grows the root volume by a unit on each side, then halves each axis until it fits.
  """
  def count(size):
    total = 1
    for extent in (maxs[k] - mins[k] + 2 for k in range(3)):
      total *= 2 ** max(0, math.ceil(math.log2(extent / size)))
    return total

  for size in BLOCK_SIZES:
    if count(size) <= MAX_BLOCKS:
      return size
  raise MapError("the map is too large for any block_size")


@dataclass
class Entity:
  """An entity's keys, in order, and its brushes, each a list of lines."""
  keys: dict = field(default_factory=dict)
  brushes: list = field(default_factory=list)

  @property
  def classname(self) -> str:
    return self.keys.get("classname", "")


KEY = re.compile(r'^"((?:[^"\\]|\\.)*)"\s+"((?:[^"\\]|\\.)*)"$')
OPEN = re.compile(r'^"(?:[^"\\]|\\.)*"\s+"(?:[^"\\]|\\.)*$')  # a key and a value whose quote is yet to close


def parse_map(text: str) -> list:
  """Parses a .map, or a scenario's .ent, into entities. Comments are dropped; each brush keeps its lines verbatim; a
  value may run over lines, as the engine reads it."""
  entities, entity, brush, depth, unclosed = [], None, None, 0, None
  for number, raw in enumerate(text.splitlines(), 1):
    line = raw.strip()
    if unclosed is not None:
      unclosed += "\n" + raw.rstrip()
      match = KEY.match(unclosed)
      if match:
        entity.keys[match.group(1)] = match.group(2)
        unclosed = None
      continue
    if brush is not None:
      if line == "{":
        depth += 1
      elif line == "}":
        depth -= 1
        if depth == 1:
          entity.brushes.append(brush)
          brush = None
          continue
      brush.append(raw.rstrip())
      continue
    if not line or line.startswith("//"):
      continue
    if entity is None:
      if line != "{":
        raise MapError(f"line {number}: expected an entity, found {line!r}")
      entity, depth = Entity(), 1
    elif line == "{":
      brush, depth = [], 2
    elif line == "}":
      entities.append(entity)
      entity, depth = None, 0
    elif match := KEY.match(line):
      entity.keys[match.group(1)] = match.group(2)
    elif OPEN.match(line):
      unclosed = line
    else:
      raise MapError(f"line {number}: expected a key and value, found {line!r}")
  if entity is not None or brush is not None:
    raise MapError("the map ends inside an entity")
  return entities


def format_map(entities) -> str:
  """Writes entities as TrenchBroom does, numbering the entities and each entity's brushes."""
  out = [HEADER]
  for n, entity in enumerate(entities):
    out.append(f"// entity {n}\n{{\n")
    out.extend(f'"{key}" "{value}"\n' for key, value in entity.keys.items())
    for b, brush in enumerate(entity.brushes):
      out.append(f"// brush {b}\n{{\n" + "".join(line + "\n" for line in brush) + "}\n")
    out.append("}\n")
  return "".join(out)


def read_map(path: str = None) -> list:
  """Reads a .map from `path`, or from standard input if it is None or '-'."""
  if path in (None, "-"):
    return parse_map(sys.stdin.read())
  with open(path) as f:
    return parse_map(f.read())


def add_pipe_arguments(p):
  """Adds `-i` and `-o`, the .map that a tool reads and writes, to the parser `p`; each is a pipe's end if omitted."""
  p.add_argument("-i", "--input", help="input .map file; standard input if omitted")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")


def read_piped_map(path, error) -> list:
  """The entities of the .map at `path`, or on standard input if it is None; raises `error` if there are none."""
  entities = read_map(path)
  if not entities:
    raise error(f"{path or 'the input'} holds no map")
  return entities


def aerodromes(path: str) -> list:
  """The aerodromes of the scenario at `path`: its `func_aerodrome` entities, of either team or none."""
  return [e for e in read_map(path) if e.classname.startswith("func_aerodrome")]


def write_atomic(path: str, text: str) -> None:
  directory = os.path.dirname(os.path.abspath(path))
  fd, temp = tempfile.mkstemp(dir=directory, suffix=".tmp")
  try:
    with os.fdopen(fd, "w") as f:
      f.write(text)
    os.replace(temp, path)
  except BaseException:
    if os.path.exists(temp):
      os.unlink(temp)
    raise


# models that the client's trees keep clear of are every `misc_model`'s but these, which stand on the ground in the streets and along the rails
BOUNDS_SKIP = ("models/mapobjects/streets/", "models/mapobjects/rails/")
_model_bounds = {}


def obj_bounds(path: str):
  """The box of an .obj's vertices, `v x y z` (and a grey after them, as Blender writes one), in the map's axes as the renderer reads them (r_mesh_model_obj.c: the
  .obj's x, z, y), before scale and angles: (mins, maxs) as two (x, y, z), or None where the file is not there or holds no vertex. Each file is read once."""
  if path not in _model_bounds:
    low, high, found = [math.inf] * 3, [-math.inf] * 3, False
    try:
      with open(path) as f:
        for line in f:
          if line.startswith("v "):
            v = line.split()
            x, y, z = float(v[1]), float(v[3]), float(v[2])
            for i, value in enumerate((x, y, z)):
              low[i] = min(low[i], value)
              high[i] = max(high[i], value)
            found = True
    except OSError:
      pass
    _model_bounds[path] = (tuple(low), tuple(high)) if found else None
  return _model_bounds[path]


def add_model_bounds(entities, root: str = None) -> None:
  """Gives every `misc_model` of a model in an .obj under `root` (the game's folder, or $MAP_MODEL_ROOT) its model's box, as `mins` and `maxs`, "x y z" each: what the
  server keeps trees clear of, without reading a model. The streets' and the rails' have none. A box that is there is left as it is; with no `root`, nothing is done."""
  root = root or os.environ.get("MAP_MODEL_ROOT")
  if not root:
    return
  for e in entities:
    model = e.keys.get("model", "")
    if e.classname != "misc_model" or not model.endswith(".obj") or model.startswith(BOUNDS_SKIP) or "mins" in e.keys:
      continue
    box = obj_bounds(os.path.join(root, model))
    if box:
      e.keys["mins"] = " ".join(fmt(v) for v in box[0])
      e.keys["maxs"] = " ".join(fmt(v) for v in box[1])


def write_map(entities, path: str = None) -> None:
  """Writes entities to `path`, or to standard output if it is None or '-'. Where the models' folder is known, each `misc_model` carries its model's bounds."""
  add_model_bounds(entities)
  text = format_map(entities)
  if path in (None, "-"):
    sys.stdout.write(text)
  else:
    write_atomic(path, text)


NUMBER = r"\s*([-+.\deE]+)"
FACE_LINE = re.compile(r"^\s*" + r"\s*".join([r"\(" + NUMBER * 3 + r"\s*\)"] * 3) + r"\s*(\S+)")


@dataclass
class Plane:
  """A brush face's plane: its unit outward normal, its distance, and its texture."""
  normal: tuple
  dist: float
  texture: str


_PLANES = {}


def brush_planes(lines) -> list:
  """The planes of a brush's face lines; a patch, which has none, gives an empty list.

  The stages of one run read the same brushes again and again: the planes are kept by the lines, and shared (a Plane is not changed), in a list of the caller's own."""
  key = tuple(lines)
  planes = _PLANES.get(key)
  if planes is None:
    planes = _PLANES[key] = _brush_planes(lines)
  return list(planes)


def _brush_planes(lines) -> list:
  planes = []
  for line in lines:
    match = FACE_LINE.match(line)
    if not match:
      continue
    v = [float(g) for g in match.groups()[:9]]
    a, b, c = tuple(v[0:3]), tuple(v[3:6]), tuple(v[6:9])
    # Quake plane points run (a, b, c) with the outward normal along (c - a) x (b - a)
    n = cross3(sub3(c, a), sub3(b, a))
    length = math.sqrt(dot3(n, n))
    if length == 0:
      raise MapError(f"a face's three points are collinear: {line.strip()!r}")
    n = (n[0] / length, n[1] / length, n[2] / length)
    planes.append(Plane(n, dot3(n, a), match.group(10)))
  return planes


def brush_vertices(planes, epsilon: float = 1e-3) -> list:
  """The corners of a convex brush, where three of its planes meet inside all of the others."""
  corners = []
  normals = [(p.normal, p.dist) for p in planes]
  for (pn, pd), (qn, qd), (rn, rd) in combinations(normals, 3):
    # the three cross products are those of the planes' own order, each made once
    qr, rp, pq = cross3(qn, rn), cross3(rn, pn), cross3(pn, qn)
    det = pn[0] * qr[0] + pn[1] * qr[1] + pn[2] * qr[2]
    if abs(det) < 1e-9:
      continue
    v = tuple((pd * qr[k] + qd * rp[k] + rd * pq[k]) / det for k in range(3))
    x, y, z = v
    limit = epsilon
    for sn, sd in normals:
      if sn[0] * x + sn[1] * y + sn[2] * z > sd + limit:
        break
    else:
      corners.append(v)
  return corners


def load_image(path: str, channel: str = None):
  """Reads an image, and returns a function that samples it bilinearly at (fx, fy) in [0, 1].

  Without a channel, the image is read as gray, in 16 bits or 8; with one, R, G or B, as that channel
  of the image in 8 bits. Values run from 0 to 1. The centers of the corner pixels lie on the corners of
  the area the image covers, with its top row at the north (fy = 1).
  """
  image = open_image(path, MapError)

  if channel:
    if channel not in ("R", "G", "B"):
      raise MapError(f"channel must be R, G or B, not {channel}")
    image = image.convert("RGB").getchannel(channel)
    peak = 255.0
  elif is_16bit(image):
    peak = 65535.0
  else:
    if image.mode != "L":
      image = image.convert("L")
    peak = 255.0
  pixels = image.load()
  w, h = image.size

  def sample(fx: float, fy: float) -> float:
    px, py = fx * (w - 1), (1.0 - fy) * (h - 1)
    x0, y0 = min(int(px), w - 1), min(int(py), h - 1)
    x1, y1 = min(x0 + 1, w - 1), min(y0 + 1, h - 1)
    tx, ty = px - x0, py - y0
    top = pixels[x0, y0] * (1 - tx) + pixels[x1, y0] * tx
    bottom = pixels[x0, y1] * (1 - tx) + pixels[x1, y1] * tx
    return (top * (1 - ty) + bottom * ty) / peak

  # the image itself, for a caller that samples it all at once, as `terrainfu brushes --tolerance` does
  sample.image, sample.peak = image, peak
  return sample
