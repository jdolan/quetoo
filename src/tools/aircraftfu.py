#!/usr/bin/env python3
"""aircraft-fu: view the aces aircraft as the game draws them, and edit their pilots' eyes.

Each aircraft is drawn with its pilot and its propellers, which come from the `aircraft[]` table
in `src/game/aces/bg_flight.c`, as `Cg_AddEntity_Aces` places them. The eye, the guns' muzzles and
the lines along which the guns converge may be shown, and the eye nudged and saved back into the
aircraft's `model.cfg`. Propellers are drawn at rest.

Its control surfaces are the parts of its `parts.cfg`, turned about their hinges as `Cg_PartPose`
turns them, by an elevator, aileron and rudder deflection that the keys work (K and I, L and J,
. and ,) or `--deflect elevator=1,aileron=-1,rudder=.5` sets, each from -1 to 1: an elevator of 1
is the stick aft, an aileron of 1 the stick right, and a rudder of 1 the right pedal. Its wheels, a
part of the same file, are drawn at rest.

Everything but the viewer itself is plain Python, so the tests need neither pygame nor OpenGL.
"""

import argparse
import fnmatch
import math
import re
from dataclasses import dataclass, field
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
BG_FLIGHT = REPO / "src" / "game" / "aces" / "bg_flight.c"
BG_FLIGHT_HEADER = REPO / "src" / "game" / "aces" / "bg_flight.h"
DATA = REPO.parent / "quetoo-data" / "target"

# The distance ahead of its nose, in metres, at which an aircraft's guns converge, from bg_flight.h.
GUN_CONVERGENCE_FALLBACK = 100.0

FLOAT = r"-?(?:\d+\.?\d*|\.\d+)f?"
VEC3 = r"\{\s*\{\s*(" + FLOAT + r")\s*,\s*(" + FLOAT + r")\s*,\s*(" + FLOAT + r")\s*\}\s*\}"
# A propeller's model, hub and spin; its radius, which follows, is the flight model's alone.
PROPELLER = r'\{\s*"([^"]+)"\s*,\s*' + VEC3 + r"\s*,\s*(" + FLOAT + r")(?:\s*,\s*" + FLOAT + r")?\s*\}"


@dataclass
class Aircraft:
  name: str
  propellers: list = field(default_factory=list)  # (model, hub, spin)
  guns: list = field(default_factory=list)
  hit_boxes: list = field(default_factory=list)  # (mins, maxs)


def float_value(token):
  return float(token.rstrip("f"))


def brace_block(text, open_index):
  """The text between the brace at `open_index` and its match."""
  depth = 0
  for i in range(open_index, len(text)):
    if text[i] == "{":
      depth += 1
    elif text[i] == "}":
      depth -= 1
      if depth == 0:
        return text[open_index + 1:i]
  raise ValueError("unbalanced braces in the aircraft table")


def field_block(entry, name):
  match = re.search(r"\." + name + r"\s*=\s*\{", entry)
  return brace_block(entry, match.end() - 1) if match else ""


def field_count(entry, name, aircraft):
  match = re.search(r"\." + name + r"\s*=\s*(\d+)", entry)
  if not match:
    raise ValueError(f"aircraft {aircraft} has no .{name}")
  return int(match.group(1))


def parse_aircraft_table(source):
  """Parses `static PMoveAircraft aircraft[] = {...}` from bg_flight.c, failing on any disagreement
  between a part's count and the parts that were found."""
  start = source.find("static PMoveAircraft aircraft[] = {")
  if start < 0:
    raise ValueError("bg_flight.c has no `static PMoveAircraft aircraft[] = {` table")
  table = brace_block(source, source.index("{", start))
  names = list(re.finditer(r'\.name\s*=\s*"([^"]+)"', table))
  if not names:
    raise ValueError("the aircraft table has no aircraft")

  aircraft = []
  for i, match in enumerate(names):
    entry = table[match.end():names[i + 1].start() if i + 1 < len(names) else len(table)]
    a = Aircraft(match.group(1))

    for model, x, y, z, spin in re.findall(PROPELLER, field_block(entry, "propellers")):
      a.propellers.append((model, tuple(map(float_value, (x, y, z))), float_value(spin)))
    a.guns = [tuple(map(float_value, v)) for v in re.findall(VEC3, field_block(entry, "guns"))]
    vecs = [tuple(map(float_value, v)) for v in re.findall(VEC3, field_block(entry, "hitBoxes"))]
    a.hit_boxes = list(zip(vecs[0::2], vecs[1::2]))

    for what, found, declared in (("propellers", len(a.propellers), "numPropellers"),
                                  ("guns", len(a.guns), "numGuns"),
                                  ("hit boxes", len(a.hit_boxes), "numHitBoxes")):
      count = field_count(entry, declared, a.name)
      if found != count:
        raise ValueError(f"aircraft {a.name}: {found} {what} parsed but .{declared} = {count}")
    aircraft.append(a)
  return aircraft


def gun_convergence(header_path=BG_FLIGHT_HEADER):
  """PM_GUN_CONVERGENCE, read from bg_flight.h so that the markers follow the game."""
  try:
    match = re.search(r"#define\s+PM_GUN_CONVERGENCE\s+(" + FLOAT + ")", header_path.read_text())
  except OSError:
    match = None
  if not match:
    raise ValueError(f"{header_path} does not define PM_GUN_CONVERGENCE")
  return float_value(match.group(1))


def gun_direction(gun, convergence):
  """Pm_GunDirection, in the aircraft's own space (x forward, y left, z up): from the gun's muzzle
  toward the point `convergence` metres ahead along the nose."""
  d = (convergence - gun[0], -gun[1], -gun[2])
  length = math.sqrt(sum(c * c for c in d))
  return tuple(c / length for c in d)


def gun_target(gun, convergence):
  """Where a gun's line ends: the point on the nose's line where they all converge."""
  d = gun_direction(gun, convergence)
  length = math.sqrt((convergence - gun[0]) ** 2 + gun[1] ** 2 + gun[2] ** 2)
  return tuple(g + c * length for g, c in zip(gun, d))


# Config text. The game parses these with its own Parser, which drops comments; they are masked
# here, by length, so that an edit's offsets are those of the file.

def mask_comments(text):
  return re.sub(r"//[^\n]*|/\*.*?\*/|#[^\n]*", lambda m: " " * len(m.group(0)), text, flags=re.S)


def config_blocks(text):
  """The `{ ... }` blocks of a model.cfg, each as (start, end, [(key, value), ...])."""
  masked = mask_comments(text)
  blocks = []
  for match in re.finditer(r"\{([^{}]*)\}", masked):
    pairs = re.findall(r'"([^"]*)"\s+"([^"]*)"', match.group(1))
    blocks.append((match.start(), match.end(), pairs))
  return blocks


def block_type(pairs):
  return next((v for k, v in pairs if k == "type"), None)


def parse_vec3(value, what):
  parts = value.split()
  if len(parts) != 3:
    raise ValueError(f"{what} must be three numbers, not {value!r}")
  return tuple(float(p) for p in parts)


def eye_origin(text):
  """The aircraft's eye, or None if its model.cfg names none (the game then uses its middle)."""
  for _, _, pairs in config_blocks(text):
    if block_type(pairs) == "eye":
      origin = next((v for k, v in pairs if k == "origin"), None)
      if origin is None:
        raise ValueError("the eye block has no origin")
      return parse_vec3(origin, "the eye's origin")
  return None


def format_origin(origin):
  return " ".join(f"{round(c, 3) + 0.0:g}" for c in origin)


def set_eye_origin(text, origin):
  """`text` with its eye block's origin replaced, and nothing else touched. A model.cfg with no eye
  block gains one at its end."""
  for start, end, pairs in config_blocks(text):
    if block_type(pairs) != "eye":
      continue
    masked = mask_comments(text)
    match = re.search(r'("origin"\s+")[^"]*(")', masked[start:end])
    if not match:
      raise ValueError("the eye block has no origin")
    value_start, value_end = start + match.end(1), start + match.start(2)
    return text[:value_start] + format_origin(origin) + text[value_end:]
  block = f'{{\n"type" "eye"\n"origin" "{format_origin(origin)}"\n}}\n'
  return text.rstrip("\n") + ("\n" if text.strip() else "") + block


def internal_faces(text):
  """The `face` globs of the model.cfg's `internal` block."""
  faces = []
  for _, _, pairs in config_blocks(text):
    if block_type(pairs) == "internal":
      faces += [v for k, v in pairs if k == "face"]
  return faces


def glob_match(pattern, text):
  """GlobMatch(pattern, text, GLOB_CASE_INSENSITIVE) of src/shared/shared.c: `*`, `?`, `[set]`,
  `[!set]` or `[^set]`, ranges, and `\\` to quote, matched against all of the text."""
  regex = ""
  i = 0
  while i < len(pattern):
    c = pattern[i]
    i += 1
    if c == "*":
      regex += ".*"
    elif c == "?":
      regex += "."
    elif c == "\\":
      regex += re.escape(pattern[i:i + 1])
      i += 1
    elif c == "[":
      invert = pattern[i:i + 1] in ("!", "^")
      i += invert
      members = ""
      while i < len(pattern) and (pattern[i] != "]" or not members):
        if pattern[i] == "\\":
          i += 1
        members += re.escape(pattern[i]) if pattern[i] != "-" else "-"
        i += 1
      i += 1
      regex += "[" + ("^" if invert else "") + members + "]"
    else:
      regex += re.escape(c)
  return re.fullmatch(regex, text, re.I | re.S) is not None


def is_internal_face(patterns, material):
  """R_LoadMeshConfigInternal: a face is internal when a pattern matches its material's base name,
  the part after the last `/`."""
  base = material.rsplit("/", 1)[-1]
  return any(glob_match(p, base) for p in patterns)


def visible_faces(faces_by_material, patterns, cockpit):
  """R_MeshEntityFaceMaterial: internal faces are drawn only for the view's own aircraft."""
  if cockpit:
    return faces_by_material
  return {m: f for m, f in faces_by_material.items() if not is_internal_face(patterns, m)}


def aircraft_dir(name, roots):
  for root in roots:
    directory = root / "models" / "aircraft" / name
    if (directory / f"{name}.obj").is_file():
      return directory
  raise SystemExit(f"aircraft {name}: models/aircraft/{name}/{name}.obj is in none of "
                   + ", ".join(str(r) for r in roots))


def select_aircraft(table, patterns):
  if not patterns:
    return list(table)
  selected = [a for a in table if any(fnmatch.fnmatchcase(a.name, p) for p in patterns)]
  if not selected:
    raise SystemExit(f"no aircraft matches {' '.join(patterns)}; they are "
                     + ", ".join(a.name for a in table))
  return selected


# The control surfaces, from each aircraft's parts.cfg, as Cg_ParseParts and Cg_PartPose read and pose them.

DRIVERS = ("elevator", "aileron", "rudder")

# The wheels are a part too, which no control turns but the ground: they stand still here, as the propellers do.
WHEELS = "wheels"


@dataclass
class Part:
  name: str
  driver: str
  pivot: tuple
  axis: tuple
  table: list  # (deflection, degrees), rising; empty for the wheels
  model: str = ""
  parent: int = -1
  fixed: bool = False  # stays on when its control is shot away, as a warping wing
  radius: float = 0.0  # of the wheels' tyres, or the reach of a structure from its pivot, in metres
  structure: str = ""  # left, right or tail: the wings of a side or the tail, which turns nothing
  rest: float = 0.0  # how high a structure's pivot lies above its lowest point, in metres


def parse_parts(text):
  """Returns the parts of a parts.cfg, in order, as Cg_ParseParts does; raises ValueError, saying where,
  if it is not valid."""
  tokens = []
  for number, line in enumerate(mask_comments(text).splitlines(), 1):
    for token in re.findall(r'"[^"]*"|[{}]|[^\s{}"]+', line):
      tokens.append((number, token.strip('"') if token.startswith('"') else token))
  parts, i = [], 0

  def fail(number, why):
    raise ValueError(f"line {number}: {why}")

  def numbers(number, value, count, what):
    try:
      values = [float(x) for x in value.split()]
    except ValueError:
      fail(number, f"{what} is not numbers: {value}")
    if count and len(values) != count:
      fail(number, f"{what} is not {count} numbers: {value}")
    return values

  while i < len(tokens):
    number, token = tokens[i]
    if token != "{":
      fail(number, f"expected {{, read {token}")
    i += 1
    fields, closed = {}, False
    while i < len(tokens):
      number, key = tokens[i]
      i += 1
      if key == "}":
        closed = True
        break
      if i >= len(tokens):
        fail(number, f"{key} has no value")
      number, value = tokens[i]
      i += 1
      if key not in ("part", "model", "driver", "pivot", "axis", "table", "parent", "fixed", "radius", "break", "rest"):
        fail(number, f"unknown key {key}")
      fields[key] = (number, value)
    if not closed:
      fail(tokens[-1][0], "a block that is not closed")
    # a structure, the wings of a side or the tail, turns nothing: it has a model and a pivot, about
    # which it tumbles when it separates, its reach and the height it rests at, and no driver
    if "break" in fields:
      name = fields.get("part", (0, "?"))[1]
      if fields["break"][1] not in ("left", "right", "tail"):
        fail(fields["break"][0], f"break is not left, right or tail: {fields['break'][1]}")
      missing = [k for k in ("part", "model", "pivot") if k not in fields]
      if missing:
        fail(number, f"part {name} lacks its {', '.join(missing)}")
      if any(k in fields for k in ("driver", "axis", "table")):
        fail(number, f"part {name} is a structure, which has no driver, axis or table")
      if any(p.name == name for p in parts):
        fail(fields["part"][0], f"part {name} is given twice")
      parts.append(Part(name, "", tuple(numbers(*fields["pivot"], 3, "pivot")), (0.0, 0.0, 1.0), [],
                        fields["model"][1], -1, False, numbers(*fields.get("radius", (0, "0")), 1, "radius")[0],
                        fields["break"][1], numbers(*fields.get("rest", (0, "0")), 1, "rest")[0]))
      continue
    wheels = fields.get("driver", (0, ""))[1] == WHEELS
    missing = [k for k in ("part", "driver", "pivot", "axis") + (() if wheels else ("table",)) if k not in fields]
    if missing:
      fail(number, f"part {fields.get('part', (0, '?'))[1]} lacks its {', '.join(missing)}")
    name = fields["part"][1]
    if any(p.name == name for p in parts):
      fail(fields["part"][0], f"part {name} is given twice")
    driver = fields["driver"][1]
    if driver not in DRIVERS and not wheels:
      fail(fields["driver"][0], f"unknown driver {driver}")
    axis = numbers(*fields["axis"], 3, "axis")
    length = math.sqrt(sum(x * x for x in axis))
    if length < 1e-6:
      fail(fields["axis"][0], f"axis is all zero: {fields['axis'][1]}")
    table, radius = [], 0.0
    if wheels:
      if "table" in fields:
        fail(fields["table"][0], f"part {name} is the wheels, which have a radius and no table")
      if "radius" not in fields:
        fail(fields["part"][0], f"part {name} is the wheels, and lacks its radius")
      if axis[1] <= 0:
        fail(fields["axis"][0], f"part {name} is the wheels, whose axis must point toward the left wing")
    else:
      flat = numbers(*fields["table"], 0, "table")
      if len(flat) < 2 or len(flat) % 2:
        fail(fields["table"][0], f"table is not pairs of deflection and degrees: {fields['table'][1]}")
      table = list(zip(flat[::2], flat[1::2]))
      if any(b[0] <= a[0] for a, b in zip(table, table[1:])):
        fail(fields["table"][0], f"table's deflections do not rise: {fields['table'][1]}")
    if "radius" in fields:
      if not wheels:
        fail(fields["radius"][0], f"part {name} has a radius, which only the wheels have")
      radius = numbers(*fields["radius"], 1, "radius")[0]
      if not 0.05 <= radius <= 2.0:
        fail(fields["radius"][0], f"radius is not a number of metres, from .05 to 2: {fields['radius'][1]}")
    parent = -1
    if "parent" in fields:
      parent = next((k for k, p in enumerate(parts) if p.name == fields["parent"][1]), -1)
      if parent < 0:
        fail(fields["parent"][0], f"parent {fields['parent'][1]} is not a part given before it")
    fixed = fields.get("fixed", (0, "0"))
    if fixed[1] not in ("0", "1"):
      fail(fixed[0], f"fixed is not 0 or 1: {fixed[1]}")
    parts.append(Part(name, driver, tuple(numbers(*fields["pivot"], 3, "pivot")), tuple(x / length for x in axis),
                      table, fields.get("model", (0, ""))[1], parent, fixed[1] == "1", radius))
  return parts


def parse_deflections(text):
  """Returns the elevator, aileron and rudder deflections of 'elevator=1,aileron=-1,rudder=.5', each
  from -1 to 1 and none given being 0."""
  deflections = dict.fromkeys(DRIVERS, 0.0)
  for item in filter(None, (t.strip() for t in text.split(","))):
    key, _, value = item.partition("=")
    if key.strip() not in deflections:
      raise ValueError(f"{key.strip() or item}: not one of {', '.join(DRIVERS)}")
    try:
      deflections[key.strip()] = max(-1.0, min(1.0, float(value)))
    except ValueError:
      raise ValueError(f"{item}: the deflection is not a number")
  return deflections


def part_degrees(part, deflection):
  """Returns the degrees the part turns by at the deflection: its table's, linear and held beyond."""
  table = part.table
  if deflection <= table[0][0]:
    return table[0][1]
  for (x0, y0), (x1, y1) in zip(table, table[1:]):
    if deflection <= x1:
      return y0 + (y1 - y0) * (deflection - x0) / (x1 - x0)
  return table[-1][1]


def turn(v, axis, radians):
  """Returns v turned about the unit axis, by the right-hand rule."""
  s, c = math.sin(radians), math.cos(radians)
  cross = (axis[1] * v[2] - axis[2] * v[1], axis[2] * v[0] - axis[0] * v[2], axis[0] * v[1] - axis[1] * v[0])
  dot = sum(a * b for a, b in zip(axis, v))
  return tuple(v[k] * c + cross[k] * s + axis[k] * dot * (1 - c) for k in range(3))


def part_pose(parts, index, deflections):
  """Returns how the part's model is turned, in the airframe's own coordinates, as (axes, translation):
  where its x, y and z axes go, and its origin, once it is turned about its own pivot and then about
  that of each part it is nested in."""
  axes = [(1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)]
  translation = (0.0, 0.0, 0.0)
  while index >= 0:
    part = parts[index]
    radians = 0.0 if part.driver == WHEELS or part.structure else math.radians(part_degrees(part, deflections[part.driver]))
    axes = [turn(a, part.axis, radians) for a in axes]
    moved = turn(tuple(t - p for t, p in zip(translation, part.pivot)), part.axis, radians)
    translation = tuple(p + m for p, m in zip(part.pivot, moved))
    index = part.parent
  return axes, translation


def gl_matrix(pose):
  """Returns the pose as the 16 floats of an OpenGL matrix, which are its columns."""
  axes, t = pose
  return [*axes[0], 0.0, *axes[1], 0.0, *axes[2], 0.0, *t, 1.0]


DEFLECTION_STEP = 0.25


# The viewer. objfu brings pygame and OpenGL, so it is imported only here.

class Model:
  """An OBJ, its faces by material, and its textures."""

  def __init__(self, path, roots, textures):
    import objfu
    self.path = path
    self.verts, self.texcoords, self.faces = objfu.load_obj(path)
    self.textures = {}
    for material in self.faces:
      found = objfu.resolve_quetoo_material(material, roots, path.parent)
      if found is None:
        self.textures[material] = None
      else:
        if found not in textures:
          textures[found] = objfu.load_texture(found)
        self.textures[material] = textures[found]

  def draw(self, faces=None):
    import objfu
    objfu.draw_mesh(self.verts, self.texcoords, self.faces if faces is None else faces, self.textures)


class AircraftView:
  def __init__(self, aircraft, roots, textures):
    self.aircraft = aircraft
    directory = aircraft_dir(aircraft.name, roots)
    self.directory = directory
    self.config_path = directory / "model.cfg"
    self.config = self.config_path.read_text() if self.config_path.is_file() else ""
    self.saved_eye = eye_origin(self.config)
    self.eye = self.saved_eye or (0.0, 0.0, 0.0)
    self.internal = internal_faces(self.config)
    self.airframe = Model(directory / f"{aircraft.name}.obj", roots, textures)
    pilot = directory / "pilot.obj"
    self.pilot = Model(pilot, roots, textures) if pilot.is_file() else None
    # the rest of a multi-seater's crew, its observers and gunners, whom the pilot sees from the cockpit
    crew = directory / "crew.obj"
    self.crew = Model(crew, roots, textures) if crew.is_file() else None
    parts_path = directory / "parts.cfg"
    try:
      self.parts = parse_parts(parts_path.read_text()) if parts_path.is_file() else []
    except ValueError as e:
      raise SystemExit(f"{parts_path}: {e}")
    self.part_models = []
    for part in self.parts:
      model = directory / part.model if part.model else None
      if model and not model.is_file():
        raise SystemExit(f"aircraft {aircraft.name}: part {part.name}'s model {model} is missing")
      self.part_models.append(Model(model, roots, textures) if model else None)
    self.propellers = []
    for name, hub, spin in aircraft.propellers:
      blades = directory / f"{name}.obj"
      if not blades.is_file():
        raise SystemExit(f"aircraft {aircraft.name}: propeller {blades} is missing")
      hub_path = directory / f"{name}-hub.obj"
      self.propellers.append((hub, Model(blades, roots, textures),
                              Model(hub_path, roots, textures) if hub_path.is_file() else None))
    xs = [v for v in self.airframe.verts]
    self.extent = max(max(c) - min(c) for c in zip(*xs)) or 1.0
    self.center = tuple((max(c) + min(c)) / 2 for c in zip(*xs))

  def draw(self, cockpit, deflections=None):
    from OpenGL.GL import glEnable, glMultMatrixf, glPopMatrix, glPushMatrix, glTranslatef, GL_TEXTURE_2D
    glEnable(GL_TEXTURE_2D)
    self.airframe.draw(visible_faces(self.airframe.faces, self.internal, cockpit))
    # each surface is its own entity in the game, at the aircraft's pose and turned about its hinge
    for i, model in enumerate(self.part_models):
      if model:
        glPushMatrix()
        glMultMatrixf(gl_matrix(part_pose(self.parts, i, deflections or dict.fromkeys(DRIVERS, 0.0))))
        model.draw()
        glPopMatrix()
    if self.pilot and not cockpit:
      self.pilot.draw()
    if self.crew:
      self.crew.draw()
    # Cg_AddEntity_Aces places each propeller's origin at its hub, in the aircraft's own space,
    # and spins it about the nose's axis; at rest, that is no turn at all
    for hub, blades, boss in self.propellers:
      glPushMatrix()
      glTranslatef(*hub)
      blades.draw()
      if boss:
        boss.draw()
      glPopMatrix()

  def draw_markers(self, convergence, boxes):
    import objfu
    from OpenGL.GL import (GL_DEPTH_TEST, GL_LINES, GL_TEXTURE_2D, glBegin, glColor3f, glDisable, glEnable, glEnd,
                           glLineWidth, glVertex3f)
    glDisable(GL_TEXTURE_2D)
    glDisable(GL_DEPTH_TEST)
    objfu.draw_crosshair(self.eye, 0.08)
    for gun in self.aircraft.guns:
      objfu.draw_crosshair(gun, 0.04)
      glLineWidth(1.5)
      glBegin(GL_LINES)
      glColor3f(1.0, 0.9, 0.2)
      glVertex3f(*gun)
      glVertex3f(*gun_target(gun, convergence))
      glEnd()
    objfu.draw_crosshair((convergence, 0.0, 0.0), 0.3)
    if boxes:
      for mins, maxs in self.aircraft.hit_boxes:
        objfu.draw_box(mins, maxs)
    glEnable(GL_DEPTH_TEST)

  def save_eye(self):
    updated = set_eye_origin(self.config, self.eye)
    self.config_path.write_text(updated)
    self.config = updated
    self.saved_eye = eye_origin(updated)


EYE_FINE, EYE_COARSE = 0.01, 0.1

# pygame key names to the surface each works and which way: K pulls the stick aft, L pushes it right
SURFACE_KEYS = {
  "k": ("elevator", 1), "i": ("elevator", -1),
  "l": ("aileron", 1), "j": ("aileron", -1),
  "period": ("rudder", 1), "comma": ("rudder", -1),
}


def label(view, cockpit, deflections=None):
  eye = view.eye
  dirty = "" if (view.saved_eye or (0.0, 0.0, 0.0)) == eye else "  *unsaved*"
  surfaces = ""
  if view.parts and deflections:
    surfaces = "  " + " ".join(f"{k[:3]} {deflections[k]:+.2f}" for k in DRIVERS)
  return (f"{view.aircraft.name}  [{'cockpit' if cockpit else 'external'}]  "
          f"eye {eye[0]:.3f} {eye[1]:.3f} {eye[2]:.3f}{dirty}{surfaces}")


HELP = ("Tab/PgUp/PgDn: aircraft  V: view  M: markers  B: hit boxes  WASD, right mouse, Shift: fly",
        "Arrows: eye x/y  R/F: eye z  Shift: coarse  0: reset eye  Ctrl+S: save eye",
        "K/I: elevator aft/forward  L/J: aileron right/left  ./,: rudder right/left  C: centre surfaces")


def render(view, state, size, fonts):
  import objfu
  from OpenGL.GL import (GL_COLOR_BUFFER_BIT, GL_DEPTH_BUFFER_BIT, GL_MODELVIEW, GL_PROJECTION, glClear, glLoadIdentity,
                         glMatrixMode, glViewport)
  from OpenGL.GLU import gluLookAt, gluPerspective
  w, h = size
  glViewport(0, 0, w, h)
  glMatrixMode(GL_PROJECTION)
  glLoadIdentity()
  cockpit = state["cockpit"]
  # the cockpit's field of view and near plane are the game's: cg_fov 110 at 16:9 and CG_COCKPIT_NEAR,
  # in metres; the game's head tracking and view bob are not drawn
  fov = objfu.view_vertical_fov(110, w / h) if cockpit else 50.0
  gluPerspective(fov, w / h, 0.05, 1000.0)
  glMatrixMode(GL_MODELVIEW)
  glLoadIdentity()
  glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT)
  if cockpit:
    eye = view.eye
    gluLookAt(*eye, eye[0] + 1, eye[1], eye[2], 0, 0, 1)
  else:
    state["camera"].apply()
  view.draw(cockpit, state["deflections"])
  if state["markers"]:
    view.draw_markers(state["convergence"], state["boxes"])
  objfu.draw_axes(view.extent)
  big, small = fonts
  objfu.draw_text(big, label(view, cockpit, state["deflections"]), 12, 10, w, h)
  for i, line in enumerate(HELP):
    objfu.draw_text(small, line, 12, h - 14 - (len(HELP) - i) * 22, w, h, color=(170, 170, 170))
  if state["status"]:
    objfu.draw_text(small, state["status"], 12, 42, w, h, color=(100, 255, 130))


def new_camera(view, yaw=35.0, pitch=20.0):
  import objfu
  camera = objfu.FlyCamera(view.center, yaw, pitch, view.extent * 1.3)
  camera.speed = view.extent
  return camera


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument("-p", "--path", action="append", default=[], help="Quetoo data root search path")
  parser.add_argument("--table", type=Path, default=BG_FLIGHT, help="bg_flight.c (default: this repository's)")
  parser.add_argument("--screenshot", type=Path, metavar="PATH",
                      help="render one frame of the first aircraft into a hidden window, save it and exit")
  parser.add_argument("--yaw", type=float, default=35.0, help="the external camera's starting yaw, in degrees")
  parser.add_argument("--pitch", type=float, default=20.0, help="the external camera's starting pitch, in degrees")
  parser.add_argument("--cockpit", action="store_true", help="start in the cockpit view")
  parser.add_argument("--markers", action="store_true", help="start with the markers shown")
  parser.add_argument("--deflect", default="", metavar="SURFACE=N,..",
                      help="the control surfaces' deflections, each from -1 to 1: elevator (1 is stick aft), "
                           "aileron (1 is stick right) and rudder (1 is right pedal), as 'elevator=1,aileron=-1'")
  parser.add_argument("aircraft", nargs="*", help="aircraft names or globs (default: all)")
  args = parser.parse_args()

  try:
    table = parse_aircraft_table(args.table.read_text())
    convergence = gun_convergence(args.table.with_suffix(".h"))
  except (OSError, ValueError) as e:
    raise SystemExit(f"{args.table}: {e}")
  selected = select_aircraft(table, args.aircraft)
  try:
    deflections = parse_deflections(args.deflect)
  except ValueError as e:
    raise SystemExit(f"--deflect {e}")
  roots = [Path(p).expanduser().resolve() for p in args.path] or [DATA / "aces", DATA / "default"]

  import pygame
  import objfu
  from OpenGL.GL import GL_DEPTH_TEST, GL_TEXTURE_2D, glClearColor, glEnable
  from pygame.locals import DOUBLEBUF, KEYDOWN, OPENGL, QUIT, RESIZABLE, WINDOWSIZECHANGED

  pygame.init()
  size = (1280, 800)
  flags = DOUBLEBUF | OPENGL | (pygame.HIDDEN if args.screenshot else RESIZABLE)
  pygame.display.set_mode(size, flags)
  pygame.display.set_caption("aircraft-fu")
  fonts = (pygame.font.SysFont("menlo", 20, bold=True), pygame.font.SysFont("menlo", 16))
  glEnable(GL_DEPTH_TEST)
  glEnable(GL_TEXTURE_2D)
  glClearColor(0.10, 0.11, 0.13, 1.0)

  textures = {}
  views = {}

  def view_at(i):
    if i not in views:
      views[i] = AircraftView(selected[i], roots, textures)
    return views[i]

  index = 0
  view = view_at(0)
  state = {"cockpit": args.cockpit, "markers": args.markers, "boxes": False, "convergence": convergence,
           "camera": new_camera(view, args.yaw, args.pitch), "status": "", "deflections": deflections}

  if args.screenshot:
    from OpenGL.GL import GL_RGB, GL_UNSIGNED_BYTE, glReadPixels
    render(view, state, size, fonts)
    data = glReadPixels(0, 0, size[0], size[1], GL_RGB, GL_UNSIGNED_BYTE)
    image = pygame.image.frombytes(bytes(data), size, "RGB", True)
    pygame.image.save(image, str(args.screenshot))
    pygame.quit()
    return

  clock = pygame.time.Clock()
  running = True
  while running:
    seconds = min(clock.tick(60) / 1000.0, 0.1)
    for event in pygame.event.get():
      state["camera"].event(event)
      if event.type == QUIT:
        running = False
      elif event.type == WINDOWSIZECHANGED:
        size = (max(1, event.x), max(1, event.y))
      elif event.type == KEYDOWN:
        mods = pygame.key.get_mods()
        step = EYE_COARSE if mods & pygame.KMOD_SHIFT else EYE_FINE
        key = event.key
        nudge = lambda dx, dy, dz: tuple(round(c + d, 3) for c, d in zip(view.eye, (dx, dy, dz)))
        if key == pygame.K_ESCAPE:
          running = False
        elif key == pygame.K_s and mods & (pygame.KMOD_CTRL | pygame.KMOD_META):
          view.save_eye()
          state["status"] = f"Saved {view.config_path}"
          print(state["status"])
        elif key in (pygame.K_TAB, pygame.K_PAGEDOWN, pygame.K_PAGEUP):
          back = key == pygame.K_PAGEUP or (key == pygame.K_TAB and mods & pygame.KMOD_SHIFT)
          index = (index + (-1 if back else 1)) % len(selected)
          view = view_at(index)
          state["camera"] = new_camera(view, args.yaw, args.pitch)
          state["status"] = ""
        elif key == pygame.K_v:
          state["cockpit"] = not state["cockpit"]
        elif key == pygame.K_m:
          state["markers"] = not state["markers"]
        elif key == pygame.K_b:
          state["boxes"] = not state["boxes"]
        elif key == pygame.K_UP:
          view.eye = nudge(step, 0, 0)
        elif key == pygame.K_DOWN:
          view.eye = nudge(-step, 0, 0)
        elif key == pygame.K_LEFT:
          view.eye = nudge(0, step, 0)
        elif key == pygame.K_RIGHT:
          view.eye = nudge(0, -step, 0)
        elif key == pygame.K_r:
          view.eye = nudge(0, 0, step)
        elif key == pygame.K_f:
          view.eye = nudge(0, 0, -step)
        elif pygame.key.name(key) in SURFACE_KEYS:
          driver, direction = SURFACE_KEYS[pygame.key.name(key)]
          d = state["deflections"]
          d[driver] = max(-1.0, min(1.0, round(d[driver] + direction * DEFLECTION_STEP, 3)))
        elif key == pygame.K_c:
          state["deflections"] = dict.fromkeys(DRIVERS, 0.0)
        elif key == pygame.K_0:
          view.eye = view.saved_eye or (0.0, 0.0, 0.0)
          state["status"] = "Eye reset to the saved one"
    state["camera"].update(seconds)
    render(view, state, size, fonts)
    pygame.display.flip()
  state["camera"].release()
  pygame.quit()


if __name__ == "__main__":
  main()
