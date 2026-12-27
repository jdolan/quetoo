#!/usr/bin/env python3
"""aircraft-fu: view the aces aircraft as the game draws them, and edit their pilots' eyes and seats.

The aircraft are the roster, every `models/aircraft/<name>/aircraft.json` of the data, sorted by
name as the game orders them (aces-sources' `plans/aircraft-json.md` gives the format). Each is
drawn with its propellers, which its `aircraft.json` places, as `Cg_AddEntity_Aces` places them,
from its model's directory: its own, or the one its `model` names; and with its crew, as `Cg_AddCrew`
seats them: the pilot model, `players/pilot`'s head, upper and lower body, in its default skin, hung
on their tags at each of the `seats` of its own `aircraft.json`, the first of which is the pilot's,
left out of the cockpit view, seated or standing as the seat's `stance` has him, and at the ready if
he works a gun, which he holds at rest if his mount names a `weapon`, on the model's `tag_weapon`. The eye, the guns' muzzles and the lines along which the guns converge may be
shown, and the eye nudged and saved back into the model's `model.cfg`. N selects each seat in turn,
which the same keys then nudge instead of the eye, and Ctrl+S saves into the `seats` of the
`aircraft.json` they were read from and the `CREW` table of aces-data's `scripts/aces/pilots.py`.
Propellers are drawn at rest.

Its control surfaces are the `parts` of its model's `aircraft.json`, turned about their hinges as
`Cg_PartPose` turns them, by an elevator, aileron and rudder deflection that the keys work (K and I,
L and J, . and ,) or `--deflect elevator=1,aileron=-1,rudder=.5` sets, each from -1 to 1: an
elevator of 1 is the stick aft, an aileron of 1 the stick right, and a rudder of 1 the right pedal.
Its wheels and its structures, the wings and tail it breaks into, are parts too, drawn at rest.

Everything but the viewer itself is plain Python, so the tests need neither pygame nor OpenGL.
"""

import argparse
import ast
import fnmatch
import json
import math
import re
from dataclasses import dataclass, field
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
# The aces content, in aces-data beside this repository, over Quetoo's, which aces falls back on.
ACES_DATA = REPO.parent / "aces-data" / "target"
QUETOO_DATA = REPO.parent / "quetoo-data" / "target"

# The header that defines the flight model's constants, which the viewer follows.
FLIGHT_CONSTANTS = REPO / "src" / "game" / "aces" / "g_aces_flight.h"

# The distance ahead of its nose, in metres, at which an aircraft's guns converge, from g_aces_flight.h.
GUN_CONVERGENCE_FALLBACK = 100.0

FLOAT = r"-?(?:\d+\.?\d*|\.\d+)f?"


@dataclass
class Aircraft:
  name: str
  model: str = ""  # the directory of its model, models/aircraft/<model>/: its own name, or another's it shares
  title: str = ""
  propellers: list = field(default_factory=list)  # (model, hub, spin)
  guns: list = field(default_factory=list)  # the muzzles of the pilot's guns
  gun_directions: list = field(default_factory=list)  # each gun's own direction, for one mounted at an angle, or None
  hit_boxes: list = field(default_factory=list)  # (mins, maxs): its own, its parts', depth first, and its mounts'
  seats: list = field(default_factory=list)  # where the pilot model sits in each seat, the pilot's first
  stances: list = field(default_factory=list)  # each seat's crewman's stance, "seated" or "standing", as the seats
  mounts: list = field(default_factory=list)  # the muzzles of its flexible guns, each at a mount its gunner works
  held: list = field(default_factory=list)  # each mount's (weapon, post, bearings), its models' names, or None
  path: Path = None  # the aircraft.json it was read from


def float_value(token):
  return float(token.rstrip("f"))


# JSON as Objectively, and so the game, reads it: standard JSON, plus // and /* */ comments, and
# optional and trailing commas.

JSON_TOKEN = re.compile(r'''\s+|//[^\n]*|/\*.*?\*/|"(?:[^"\\\n]|\\.)*"|[{}\[\],:]|[^\s{}\[\],:"/]+''', re.S)


def plain_json(text):
  """The text as standard JSON: its comments blanked, a trailing comma dropped and an omitted one
  given. Its lines stay where they were, so that json's errors say where."""
  tokens, pos = [], 0
  while pos < len(text):
    match = JSON_TOKEN.match(text, pos)
    if not match:
      raise ValueError(f"line {text.count(chr(10), 0, pos) + 1}: {text[pos:pos + 20]!r} cannot be read")
    tokens.append(match.group())
    pos = match.end()
  blank = lambda t: t[0].isspace() or t.startswith("//") or t.startswith("/*")
  significant = [i for i, t in enumerate(tokens) if not blank(t)]
  following = dict(zip(significant, significant[1:]))
  out, previous = [], None
  for i, token in enumerate(tokens):
    if blank(token):
      out.append(re.sub(r"[^\n]", " ", token))
      continue
    after = tokens[following[i]] if i in following else None
    if token == "," and after in ("}", "]"):
      out.append(" ")
    else:
      ends = previous is not None and previous not in ("{", "[", ",", ":")
      if ends and token not in ("}", "]", ",", ":"):
        out.append(",")
      out.append(token)
    previous = token
  return "".join(out)


def read_json(path):
  """The value of a JSON file as the game reads it; raises ValueError, saying where, if it is not one."""
  try:
    return json.loads(plain_json(Path(path).read_text()))
  except (OSError, ValueError) as e:
    raise ValueError(f"{path}: {e}")


# The roster, from the data's aircraft.json files, as bg_aircraft.c reads them.

def required(obj, key, where):
  if not isinstance(obj, dict):
    raise ValueError(f"{where or 'the file'} must be an object")
  if key not in obj:
    raise ValueError(f"{where + '.' if where else ''}{key} is missing")
  return obj[key]


def number(value, where):
  if isinstance(value, bool) or not isinstance(value, (int, float)):
    raise ValueError(f"{where} must be a number")
  return float(value)


def vec3(value, where):
  if not isinstance(value, list) or len(value) != 3:
    raise ValueError(f"{where} must hold 3 numbers")
  return tuple(number(v, where) for v in value)


def boxes(obj, where):
  """The `hitBoxes` of an object, the aircraft, a part or a mount, each as (mins, maxs)."""
  out = []
  for i, box in enumerate(obj.get("hitBoxes") or []):
    place = f"{where + '.' if where else ''}hitBoxes[{i}]"
    out.append((vec3(required(box, "mins", place), place + ".mins"), vec3(required(box, "maxs", place), place + ".maxs")))
  return out


def parts_boxes(obj, where):
  """The hit boxes of an object's parts, depth first, each part's before those of the parts nested in it."""
  out = []
  for i, part in enumerate(obj.get("parts") or []):
    place = f"{where + '.' if where else ''}parts[{i}]"
    out += boxes(part, place) + parts_boxes(part, place)
  return out


# MAX_AIRCRAFT_SEATS of bg_flight.h.
MAX_SEATS = 4

# A seat's keys, and the stances of its crewman, as Pm_ReadSeats reads them: seated, the default, or standing.
SEAT_KEYS = ("origin", "stance")
STANCES = ("seated", "standing")


def parse_seats(data):
  """An aircraft.json's `seats`, as Pm_ReadSeats reads them: the origin of the pilot model seated in each,
  in the aircraft's space (x forward, y left, z up, in metres), the pilot's first, one at least and no
  more than its crew; raises ValueError, saying where, if they are not."""
  seats = required(data, "seats", "")
  if not isinstance(seats, list):
    raise ValueError("seats must be an array")
  if not seats:
    raise ValueError("seats must hold one at least, its pilot's")
  if len(seats) > MAX_SEATS:
    raise ValueError(f"seats holds {len(seats)}, but may hold {MAX_SEATS}")
  out = []
  for i, seat in enumerate(seats):
    where = f"seats[{i}]"
    if not isinstance(seat, dict):
      raise ValueError(f"{where} must be an object")
    for key in seat:
      if key not in SEAT_KEYS:
        raise ValueError(f"{where}.{key} is not a key of a seat")
    if seat.get("stance", STANCES[0]) not in STANCES:
      raise ValueError(f"{where}.stance must be one of " + ", ".join(STANCES))
    out.append(vec3(required(seat, "origin", where), where + ".origin"))
  crew = data.get("crew")
  if isinstance(crew, int) and not isinstance(crew, bool) and len(out) > crew:
    raise ValueError(f"seats must be no more than its crew of {crew}")
  return out


def parse_gun_direction(gun, where):
  """A gun's `direction`, as Pm_ReadGuns reads it with its `trigger`: a unit vector, for a gun mounted at
  an angle, or None for one converged on the nose's line; raises ValueError, saying where, if it is zero
  or its trigger is not 1 or 2."""
  trigger = gun.get("trigger", 1)
  if trigger not in (1, 2) or isinstance(trigger, bool):
    raise ValueError(f"{where}.trigger must be 1 or 2")
  if "direction" not in gun:
    return None
  d = vec3(gun["direction"], where + ".direction")
  length = math.sqrt(sum(c * c for c in d))
  if length < 0.001:
    raise ValueError(f"{where}.direction must not be zero")
  return tuple(c / length for c in d)


def parse_aircraft(data, name):
  """An aircraft, from its aircraft.json's value; raises ValueError, saying where, if it lacks what the
  viewer draws. Its hit boxes are its own, then its parts', then each mount's, as the game collects
  them; its parts' are those of its own file, as the game reads them, which the model's may not be.
  Its seats are its own file's too, as the game reads them."""
  if not isinstance(data, dict):
    raise ValueError("the file must hold an object")
  a = Aircraft(name, data.get("model") or name, data.get("title") or name)
  for i, p in enumerate(required(data, "propellers", "")):
    where = f"propellers[{i}]"
    model = required(p, "model", where)
    if not isinstance(model, str):
      raise ValueError(f"{where}.model must be a string")
    a.propellers.append((model, vec3(required(p, "hub", where), where + ".hub"), number(required(p, "spin", where), where + ".spin")))
  for i, g in enumerate(data.get("guns") or []):
    a.guns.append(vec3(required(g, "muzzle", f"guns[{i}]"), f"guns[{i}].muzzle"))
    a.gun_directions.append(parse_gun_direction(g, f"guns[{i}]"))
  a.hit_boxes = boxes(data, "") + parts_boxes(data, "")
  for i, mount in enumerate(data.get("mounts") or []):
    a.hit_boxes += boxes(mount, f"mounts[{i}]")
  a.seats = parse_seats(data)
  a.stances = [seat.get("stance", STANCES[0]) for seat in data["seats"]]
  a.mounts = [vec3(required(mount, "muzzle", f"mounts[{i}]"), f"mounts[{i}].muzzle") for i, mount in enumerate(data.get("mounts") or [])]
  a.held = [(mount.get("weapon"), mount.get("post"), tuple(mount.get("bearing", (0.0, 180.0))))
            for mount in data.get("mounts") or []]
  return a


def read_aircraft(path, name=None):
  """The aircraft of an aircraft.json, named for its directory unless `name` is given."""
  path = Path(path)
  try:
    a = parse_aircraft(read_json(path), name or path.parent.name)
  except ValueError as e:
    raise ValueError(str(e) if str(e).startswith(str(path)) else f"{path}: {e}")
  a.path = path
  return a


def read_roster(roots):
  """The roster: every models/aircraft/<name>/aircraft.json of the data roots, sorted by name, as the
  game orders it. A name that more than one root holds is the first's, as the search path finds it."""
  found = {}
  for root in roots:
    for path in sorted((Path(root) / "models" / "aircraft").glob("*/aircraft.json")):
      found.setdefault(path.parent.name, path)
  if not found:
    raise ValueError("no models/aircraft/*/aircraft.json in " + ", ".join(str(r) for r in roots))
  return [read_aircraft(found[name]) for name in sorted(found)]


def gun_convergence(header_path=FLIGHT_CONSTANTS):
  """PM_GUN_CONVERGENCE, read from g_aces_flight.h so that the markers follow the game."""
  try:
    match = re.search(r"#define\s+PM_GUN_CONVERGENCE\s+(" + FLOAT + ")", Path(header_path).read_text())
  except OSError:
    match = None
  if not match:
    raise ValueError(f"{header_path} does not define PM_GUN_CONVERGENCE")
  return float_value(match.group(1))


def gun_direction(gun, convergence, direction=None):
  """Pm_GunDirection, in the aircraft's own space (x forward, y left, z up): from the gun's muzzle
  toward the point `convergence` metres ahead along the nose, or along its own direction, for a gun
  mounted at an angle."""
  d = direction or (convergence - gun[0], -gun[1], -gun[2])
  length = math.sqrt(sum(c * c for c in d))
  return tuple(c / length for c in d)


def gun_target(gun, convergence, direction=None):
  """Where a gun's line ends: the point on the nose's line where they all converge, or, for a gun
  mounted at an angle, as far along its angle."""
  d = gun_direction(gun, convergence, direction)
  if direction:
    length = convergence
  else:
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


def select_aircraft(roster, patterns):
  if not patterns:
    return list(roster)
  selected = [a for a in roster if any(fnmatch.fnmatchcase(a.name, p) for p in patterns)]
  if not selected:
    raise SystemExit(f"no aircraft matches {' '.join(patterns)}; they are "
                     + ", ".join(a.name for a in roster))
  return selected


# The control surfaces, from the `parts` of each model's aircraft.json, as Cg_ReadParts and Cg_PartPose
# read and pose them.

DRIVERS = ("elevator", "aileron", "rudder")

# The wheels are a part too, which no control turns but the ground: they stand still here, as the propellers do.
WHEELS = "wheels"

# A structure, the wings of a side or the tail, which turns nothing but separates when the aircraft breaks up.
BREAKS = ("left", "right", "tail")

PART_KEYS = ("name", "model", "driver", "break", "pivot", "axis", "travel", "radius", "rest", "fixed", "parts", "hitBoxes")

# CG_MAX_PARTS, CG_MAX_PART_TABLE and CG_MAX_PART_DEPTH, and the radii a part may have, of cg_parts.c.
MAX_PARTS = 24
MAX_PART_TABLE = 8
MAX_PART_DEPTH = 8
WHEELS_RADIUS = (0.05, 2.0)
STRUCTURE_RADIUS_MAX = 50.0


@dataclass
class Part:
  name: str
  driver: str  # elevator, aileron, rudder or wheels; empty for a structure
  pivot: tuple
  axis: tuple
  table: list  # its travel, (deflection, degrees), rising; empty for the wheels and structures
  model: str = ""
  parent: int = -1
  fixed: bool = False  # stays on when its control is shot away, as a warping wing
  radius: float = 0.0  # of the wheels' tyres, or the reach of a structure from its pivot, in metres
  structure: str = ""  # left, right or tail: the wings of a side or the tail, which turns nothing
  rest: float = 0.0  # how high a structure's pivot lies above its lowest point, in metres


def parse_parts(parts):
  """Returns an aircraft.json's `parts`, flattened as Cg_ReadParts reads them, each before the parts
  nested in it, whose parent it is; raises ValueError, saying where, if they are not valid."""
  out = []

  def read(array, place, parent, depth):
    if not isinstance(array, list):
      raise ValueError(f"{place} must be an array")
    if len(array) > MAX_PARTS:
      raise ValueError(f"{place} holds {len(array)}, but may hold {MAX_PARTS}")
    if depth == MAX_PART_DEPTH:
      raise ValueError(f"{place}: parts nest more than {MAX_PART_DEPTH} deep")
    for i, element in enumerate(array):
      where = f"{place}[{i}]"
      if not isinstance(element, dict):
        raise ValueError(f"{where} must be an object")
      if len(out) == MAX_PARTS:
        raise ValueError(f"{where}: more than {MAX_PARTS} parts")
      out.append(part(element, where, parent))
      if "parts" in element:
        read(element["parts"], where + ".parts", len(out) - 1, depth + 1)

  def part(element, where, parent):
    name = element.get("name")
    label = name if isinstance(name, str) and name else "unnamed"

    def fail(what):
      raise ValueError(f"{where} ({label}): {what}")

    for key in element:
      if key not in PART_KEYS:
        fail(f"unknown key {key}")
    if not isinstance(name, str) or not name:
      fail("its name is missing")
    if any(p.name == name for p in out):
      fail("its name is given twice")

    def string(key, values=None):
      value = element.get(key, "")
      if not isinstance(value, str) or (key in element and values and value not in values):
        fail(f"{key} must be one of {', '.join(values)}" if values else f"{key} must be a string")
      return value

    def numbers(key, count):
      value = element[key]
      if not isinstance(value, list) or len(value) != count:
        fail(f"{key} must hold {count} numbers")
      return tuple(number(v, f"{where}.{key}") for v in value)

    model = string("model")
    driver = string("driver", DRIVERS + (WHEELS,))
    structure = string("break", BREAKS)
    if "pivot" not in element:
      fail("pivot is missing")
    pivot = numbers("pivot", 3)
    axis = (0.0, 0.0, 1.0)
    if "axis" in element:
      axis = numbers("axis", 3)
      length = math.sqrt(sum(x * x for x in axis))
      if length < 1e-6:
        fail("its axis is zero")
      axis = tuple(x / length for x in axis)
    table = []
    if "travel" in element:
      travel = element["travel"]
      if not isinstance(travel, list) or not travel:
        fail("its travel is empty")
      if len(travel) > MAX_PART_TABLE:
        fail(f"its travel holds {len(travel)}, but may hold {MAX_PART_TABLE}")
      for j, pair in enumerate(travel):
        if not isinstance(pair, list) or len(pair) != 2:
          fail(f"travel[{j}] must hold 2 numbers")
        table.append(tuple(number(v, f"{where}.travel[{j}]") for v in pair))
      if any(b[0] <= a[0] for a, b in zip(table, table[1:])):
        fail("its travel's deflections do not rise")
    radius = number(element["radius"], f"{where}.radius") if "radius" in element else 0.0
    if "radius" in element and not WHEELS_RADIUS[0] <= radius <= STRUCTURE_RADIUS_MAX:
      fail("its radius is not from .05 to 50 metres")
    rest = number(element["rest"], f"{where}.rest") if "rest" in element else 0.0
    if "rest" in element and not 0.0 <= rest <= STRUCTURE_RADIUS_MAX:
      fail("its rest is not from 0 to 50 metres")
    fixed = element.get("fixed", False)
    if not isinstance(fixed, bool):
      fail("fixed must be true or false")

    if structure:
      if ("radius" not in element or "rest" not in element or not model or driver or "axis" in element
          or "travel" in element or parent != -1):
        fail("a structure has a model, a pivot, a rest and a radius, no driver, axis or travel, and nests in no part")
      if any(p.structure == structure for p in out):
        fail("its structure is given twice")
      return Part(name, "", pivot, axis, [], model, parent, fixed, radius, structure, rest)
    if "rest" in element:
      fail("it has a rest, which only a structure has")
    wheels = driver == WHEELS
    if not driver or "axis" not in element or (not table and not wheels):
      fail("it lacks its driver, axis or travel")
    if wheels:
      if table:
        fail("the wheels have a radius and no travel")
      if "radius" not in element:
        fail("the wheels lack their radius")
      if axis[1] <= 0:
        fail("the wheels' axis must point toward the left wing")
      if radius > WHEELS_RADIUS[1]:
        fail("the wheels' radius is not a tyre's, from .05 to 2 metres")
    elif "radius" in element:
      fail("it has a radius, which only the wheels and structures have")
    return Part(name, driver, pivot, axis, table, model, parent, fixed, radius)

  read(parts, "parts", -1, 0)
  return out


def read_parts(path):
  """The parts of an aircraft.json, as parse_parts returns them, or none if it has none."""
  data = read_json(path)
  if not isinstance(data, dict):
    raise ValueError(f"{path}: the file must hold an object")
  try:
    return parse_parts(data.get("parts", []))
  except ValueError as e:
    raise ValueError(f"{path}: {e}")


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


# Seats. Each is where the pilot model sits, its origin at the seat, in the aircraft's space, the
# game's axes (x forward, y left, z up, in metres): the `seats` of its own aircraft.json, the pilot's
# first. aces-data's scripts/aces/pilots.py writes them from its CREW table, which places each seat in
# FlightGear's model frame (x aft, y right, z up): the seat nearest the eye first, and then the rest in
# CREW's order. A seat is nudged in the game's axes, and the same shift, in FlightGear's, is what its
# CREW entry takes.

def json_tokens(text):
  """The tokens of a JSON text as the game reads it, but its space and comments, as (token, start, end)."""
  pos = 0
  while pos < len(text):
    match = JSON_TOKEN.match(text, pos)
    if not match:
      raise ValueError(f"line {text.count(chr(10), 0, pos) + 1}: {text[pos:pos + 20]!r} cannot be read")
    token = match.group()
    if not (token[0].isspace() or token.startswith("//") or token.startswith("/*")):
      yield token, match.start(), match.end()
    pos = match.end()


def json_value_end(tokens, i):
  """The index of the token after the value that begins at token `i`."""
  depth = 0
  while i < len(tokens):
    token = tokens[i][0]
    depth += 1 if token in ("{", "[") else -1 if token in ("}", "]") else 0
    i += 1
    if depth <= 0:
      return i
  raise ValueError("a value is not closed")


def json_members(tokens, i):
  """The members of the object that begins at token `i`, as (key, the index of its value's first token).
  Commas may be omitted, as the game allows."""
  i += 1
  while i < len(tokens) and tokens[i][0] != "}":
    if tokens[i][0] == ",":
      i += 1
      continue
    if not tokens[i][0].startswith('"') or i + 2 >= len(tokens) or tokens[i + 1][0] != ":":
      raise ValueError(f"a key was expected, not {tokens[i][0]}")
    yield json.loads(tokens[i][0]), i + 2
    i = json_value_end(tokens, i + 2)


def json_elements(tokens, i):
  """The index of the first token of each element of the array that begins at token `i`."""
  i += 1
  while i < len(tokens) and tokens[i][0] != "]":
    if tokens[i][0] == ",":
      i += 1
      continue
    yield i
    i = json_value_end(tokens, i)


def seat_number(value):
  """A seat's coordinate as aircraft.json holds it: in metres, to five places, a hundredth of a millimetre,
  as pilots.py writes it."""
  text = f"{round(value, 5) + 0.0:.5f}".rstrip("0").rstrip(".")
  return "0" if text in ("", "-0") else text


def set_seat_origin(text, index, origin):
  """An aircraft.json's `text` with the origin of seat `index` replaced: only the numbers inside its brackets
  change, and every other byte, its comments among them, is kept."""
  tokens = list(json_tokens(text))
  if not tokens or tokens[0][0] != "{":
    raise ValueError("the file must hold an object")
  seats = next((v for key, v in json_members(tokens, 0) if key == "seats"), None)
  if seats is None or tokens[seats][0] != "[":
    raise ValueError("it has no seats")
  seat = next((e for k, e in enumerate(json_elements(tokens, seats)) if k == index), None)
  if seat is None or tokens[seat][0] != "{":
    raise ValueError(f"it has no seats[{index}]")
  value = next((v for key, v in json_members(tokens, seat) if key == "origin"), None)
  if value is None or tokens[value][0] != "[":
    raise ValueError(f"seats[{index}] has no origin")
  start, end = tokens[value][1], tokens[json_value_end(tokens, value) - 1][2]
  return text[:start] + "[" + ", ".join(seat_number(c) for c in origin) + "]" + text[end:]


def read_crew_table(text):
  """The `CREW = {...}` table of pilots.py: each aircraft's seats, in FlightGear's frame, as a list of (x, y, z)."""
  for node in ast.parse(text).body:
    if isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id == "CREW" for t in node.targets):
      return {name: [tuple(seat) for seat in seats] for name, seats in ast.literal_eval(node.value).items()}
  raise ValueError("no CREW table")


def seat_in_game_axes(seat):
  """A seat of CREW's, FlightGear's frame (x aft, y right, z up), as game axes (x forward, y left, z up)."""
  return (-seat[0], -seat[1], seat[2])


def match_seats(origins, seats):
  """The entry of CREW of each seat of aircraft.json, as indexes of `seats`, for `origins` in aircraft.json's order and
  `seats` in CREW's.

  Every seat of aircraft.json is its CREW entry, in the game's axes, plus one offset, the same for all of them, which
  the conversion's centring gives. Its first is the pilot's, and the rest follow CREW's order, so the seats lie on
  CREW's for one choice of pilot, and the right one is where the offsets agree most closely."""
  if len(origins) != len(seats):
    raise ValueError(f"aircraft.json has {len(origins)} seats but CREW {len(seats)}")
  game = [seat_in_game_axes(seat) for seat in seats]
  best = None
  for pilot in range(len(seats)):
    order = [pilot] + [i for i in range(len(seats)) if i != pilot]
    offsets = [tuple(c - g for c, g in zip(origins[k], game[i])) for k, i in enumerate(order)]
    mean = [sum(o[a] for o in offsets) / len(offsets) for a in range(3)]
    spread = sum((o[a] - mean[a]) ** 2 for o in offsets for a in range(3))
    if best is None or spread < best[0] - 1e-12:
      best = (spread, order)
  return best[1]


def update_crew_text(text, name, deltas):
  """pilots.py's `text` with the seats of `name`'s CREW entry moved: `deltas` maps a seat's index, of CREW's, to its
  shift in the game's axes. Nothing else changes."""
  entry = re.search(r"('%s'\s*:\s*\[)(.*?)(\])" % re.escape(name), text, re.S)
  if not entry:
    raise ValueError(f"CREW has no entry for {name}")
  seats = list(re.finditer(r"\(([^()]*)\)", entry.group(2)))

  def moved(match, k):
    delta = deltas.get(k)
    if delta is None:
      return match.group(0)
    seat = [float(c) for c in match.group(1).split(",")]
    # FlightGear's frame is the game's with x and y reversed
    values = [seat[0] - delta[0], seat[1] - delta[1], seat[2] + delta[2]]
    return "(" + ", ".join(str(round(v, 5) + 0.0) for v in values) + ")"

  body, end = "", 0
  for k, match in enumerate(seats):
    body += entry.group(2)[end:match.start()] + moved(match, k)
    end = match.end()
  body += entry.group(2)[end:]
  return text[:entry.start(2)] + body + text[entry.end(2):]


# The pilot model, a player model of the data's `players/`, as the client game seats it: its lower body at the seat,
# its upper body on the lower's `tag_torso`, and its head on the upper's `tag_head`, in its default skin, which every
# seat wears until a player chooses another. Each is an MD3, its frames the sequences of its `animation.cfg`, and the
# viewer draws the first frame of the sequences that Cg_AddCrew starts each crewman in: the legs sit (LEGS_IDLECR) or
# stand (LEGS_IDLE), as the seat's stance has them, and the torso is at ease (TORSO_STAND1), or, at a gun, at the
# ready (TORSO_STAND2). model.cfg scales the lower body, and the rest with it.
PILOT_MODEL = Path("players") / "pilot"
PILOT_PARTS = ("head", "upper", "lower")
PILOT_SKIN = "default"

# The sequences of a player model's animation.cfg, in its order, as EntityAnimation numbers them.
SEQUENCES = ("BOTH_DEATH1", "BOTH_DEAD1", "BOTH_DEATH2", "BOTH_DEAD2", "BOTH_DEATH3", "BOTH_DEAD3", "TORSO_GESTURE",
             "TORSO_ATTACK1", "TORSO_ATTACK2", "TORSO_DROP", "TORSO_RAISE", "TORSO_STAND1", "TORSO_STAND2",
             "LEGS_WALKCR", "LEGS_WALK", "LEGS_RUN", "LEGS_BACK", "LEGS_SWIM", "LEGS_JUMP1", "LEGS_LAND1", "LEGS_JUMP2",
             "LEGS_LAND2", "LEGS_IDLE", "LEGS_IDLECR", "LEGS_TURN")

IMAGE_EXTENSIONS = (".png", ".jpg", ".jpeg", ".tga")


def read_skin(text):
  """A player model's `.skin`, a line of `mesh,material` for each of its meshes, as Cg_LoadClientSkins reads it: the
  material of each mesh, by the mesh's name in lower case. A mesh that it does not name is not drawn."""
  skin = {}
  for line in text.splitlines():
    mesh, comma, material = line.strip().partition(",")
    if comma and mesh.strip() and material.strip():
      skin[mesh.strip().lower()] = material.strip()
  return skin


def model_material(material, roots):
  """What a model's material draws and how, from its `.mat` as the engine finds it: its `diffusemap`, or its own
  name, and whether it is drawn from both sides, as the engine draws alpha tested and blended faces."""
  for root in roots:
    mat = Path(root) / "models" / f"{material}.mat"
    if mat.is_file():
      text = mask_comments(mat.read_text())
      found = re.search(r"^\s*diffusemap\s+(\S+)", text, re.M)
      surfaces = " ".join(re.findall(r'^\s*surface\s+"([^"]*)"', text, re.M))
      return found.group(1) if found else material, "alpha_test" in surfaces or "blend_" in surfaces
  return material, False


def material_image(material, roots):
  """The image a material draws, as the engine finds it: its `.mat`'s `diffusemap`, or the material's own name, in the
  first root that holds it with one of IMAGE_EXTENSIONS; or None."""
  diffusemap = material
  for root in roots:
    mat = Path(root) / f"{material}.mat"
    if mat.is_file():
      found = re.search(r"^\s*diffusemap\s+(\S+)", mask_comments(mat.read_text()), re.M)
      if found:
        diffusemap = found.group(1)
      break
  for root in roots:
    for extension in IMAGE_EXTENSIONS:
      path = Path(root) / f"{diffusemap}{extension}"
      if path.is_file():
        return path
  return None


def pilot_root(roots):
  """The first data root that holds the pilot model, or None."""
  for root in roots:
    if all((Path(root) / PILOT_MODEL / f"{part}.md3").is_file() for part in PILOT_PARTS):
      return Path(root)
  return None


def read_animations(text):
  """A player model's animation.cfg, as R_LoadMd3Animations reads it: each sequence's first frame and its count, by
  name. The legs' frames are numbered after the torso's, in the upper body's numbering, and each part's own frames
  start at 0, so the legs' are moved back by the torso's (LEGS_WALKCR's first less TORSO_GESTURE's)."""
  rows = []
  for line in text.splitlines():
    fields = line.split("//")[0].split()
    if len(fields) >= 4 and all(f.lstrip("-").isdigit() for f in fields[:4]):
      rows.append((int(fields[0]), int(fields[1])))
  if len(rows) < len(SEQUENCES):
    raise ValueError(f"animation.cfg holds {len(rows)} sequences, but a player model has {len(SEQUENCES)}")
  sequences = dict(zip(SEQUENCES, rows))
  skip = sequences["LEGS_WALKCR"][0] - sequences["TORSO_GESTURE"][0]
  return {name: (first - skip if name.startswith("LEGS") else first, count) for name, (first, count) in sequences.items()}


def model_scale(text):
  """A model.cfg's world scale, which the root of a player model, its lower body, is drawn at; 1 if it sets none."""
  found = re.search(r'\{[^{}]*"type"\s+"world"[^{}]*\}', mask_comments(text))
  scale = re.search(r'"scale"\s+"(' + FLOAT + ')"', found.group(0)) if found else None
  return float_value(scale.group(1)) if scale else 1.0


def tag_point(tag, p):
  """A point of a part hung on the tag, in its parent's space: Mat4_FromVectors takes the tag's axes as columns."""
  origin, a0, a1, a2 = tag
  return tuple(origin[k] + p[0] * a0[k] + p[1] * a1[k] + p[2] * a2[k] for k in range(3))


# How far a gunner's seat may be from his gun's muzzle, in metres, as PM_GUNNER_REACH has it.
CREW_REACH = 1.0

# Where a standing gunner holds his gun's trigger, from his seat, as PM_GUNNER_GRIP has it.
GUNNER_GRIP = (0.15, 0.0, 0.58)


def gunner_seats(aircraft):
  """Each gunner's mount, by his seat, the first of his if he works two: that of a seat within CREW_REACH of a mount's muzzle, and nearer it than any
  other of the crew's, as Pm_SeatMount finds him."""
  gunners = {}
  for mount, gun in enumerate(aircraft.mounts):
    reach = [(sum((a - b) ** 2 for a, b in zip(aircraft.seats[i], gun)), i) for i in range(1, len(aircraft.seats))]
    reach = [r for r in reach if r[0] < CREW_REACH ** 2]
    if reach:
      gunners.setdefault(min(reach)[1], mount)
  return gunners


def gunner_rest(aircraft, seat, mount):
  """The bearing at which the gunner at the seat holds his gun at rest, in degrees left of the nose, as
  Pm_GunnerRest has it: aft if he sits behind the pilot, else ahead, as far as his arcs let him."""
  least, most = aircraft.held[mount][2]
  return min(max(180.0 if aircraft.seats[seat][0] < aircraft.seats[0][0] else 0.0, least), most)


def crew_poses(aircraft):
  """The sequences the viewer draws each seat's crewman in, as Cg_AddCrew starts him: (legs, torso). A gunner is at
  the ready."""
  gunners = gunner_seats(aircraft)
  stances = aircraft.stances or [STANCES[0]] * len(aircraft.seats)
  return [("LEGS_IDLE" if stance == "standing" else "LEGS_IDLECR", "TORSO_STAND2" if i in gunners else "TORSO_STAND1")
          for i, stance in enumerate(stances)]


# The viewer. objfu brings pygame and OpenGL, so it is imported only here.

def draw_mode(material, roots):
  """How the engine draws a model's material, by its `.mat`'s surface flags: `blend` through what lies behind it, as
  a windscreen's glass is, `test` cut to its picture's alpha, or `solid`."""
  for root in roots:
    mat = Path(root) / "models" / f"{material}.mat"
    if mat.is_file():
      surfaces = " ".join(re.findall(r'^\s*surface\s+"([^"]*)"', mask_comments(mat.read_text()), re.M))
      return "blend" if "blend_" in surfaces else "test" if "alpha_test" in surfaces else "solid"
  return "solid"


class Model:
  """An OBJ, its faces by material, and its textures. A player model's faces are its meshes, which `skin` dresses, by
  their names: one that it does not name is not drawn."""

  def __init__(self, path, roots, textures, skin=None):
    import objfu
    self.path = path
    self.verts, self.texcoords, self.faces = objfu.load_obj(path)
    if skin is not None:
      self.faces = {m: f for m, f in self.faces.items() if m.lower() in skin}
    self.textures = {}
    self.two_sided = set()
    self.modes = {}
    for material in self.faces:
      if skin is not None:
        found = material_image(skin[material.lower()], roots)
      else:
        diffusemap, two_sided = model_material(material, roots)
        if two_sided:
          self.two_sided.add(material)
          self.modes[material] = draw_mode(material, roots)
        found = objfu.resolve_quetoo_material(diffusemap, roots, path.parent)
      if found is None:
        self.textures[material] = None
      else:
        if found not in textures:
          textures[found] = objfu.load_texture(found)
        self.textures[material] = textures[found]

  def draw(self, faces=None):
    import objfu
    from OpenGL.GL import (GL_ALPHA_TEST, GL_BLEND, GL_GREATER, GL_ONE_MINUS_SRC_ALPHA, GL_SRC_ALPHA, glAlphaFunc,
                           glBlendFunc, glDepthMask, glDisable, glEnable)
    faces = self.faces if faces is None else faces
    # solid faces first, then those cut to their picture, then the glass, which hides nothing that is drawn after it
    for mode in ("solid", "test", "blend"):
      drawn = {m: f for m, f in faces.items() if self.modes.get(m, "solid") == mode}
      if not drawn:
        continue
      if mode == "test":
        glEnable(GL_ALPHA_TEST)
        glAlphaFunc(GL_GREATER, 0.5)
      elif mode == "blend":
        glEnable(GL_BLEND)
        glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA)
        glDepthMask(False)
      objfu.draw_mesh(self.verts, self.texcoords, drawn, self.textures, self.two_sided)
      if mode == "test":
        glDisable(GL_ALPHA_TEST)
      elif mode == "blend":
        glDepthMask(True)
        glDisable(GL_BLEND)


class Figure:
  """The pilot model, its parts' MD3s hung on their tags, in its default skin: a mesh, as Model's, of each pose it is
  drawn in, made once each, by (legs, torso) sequence. Its surfaces are those the skin names, by their names in
  lower case, each in the texture of its material, once `dress` has loaded them."""

  def __init__(self, directory, skin):
    import md3
    self.parts = {part: md3.read_md3(directory / f"{part}.md3") for part in PILOT_PARTS}
    self.animations = read_animations((directory / "animation.cfg").read_text())
    config = directory / "model.cfg"
    self.scale = model_scale(config.read_text()) if config.is_file() else 1.0
    self.materials = {s.name: skin[s.name.lower()] for p in self.parts.values() for s in p.surfaces if s.name.lower() in skin}
    self.textures = dict.fromkeys(self.materials)
    self.meshes = {}

  def dress(self, roots, textures):
    """Loads each surface's texture, the image of its material, into `textures`, which holds each image once."""
    import objfu
    for name, material in self.materials.items():
      found = material_image(material, roots)
      if found is not None and found not in textures:
        textures[found] = objfu.load_texture(found)
      self.textures[name] = textures[found] if found is not None else None

  def mesh(self, legs, torso):
    """The figure's verts, texcoords (an OBJ's, t up) and faces by surface, with its legs at the first frame of the
    sequence `legs` and its torso at the first of `torso`: the head's one frame on the torso's tag_head, and the torso
    on the legs' tag_torso, in the model's space, and scaled by model.cfg, so in metres from the seat."""
    key = (legs, torso)
    if key not in self.meshes:
      lf, uf = self.animations[legs][0], self.animations[torso][0]
      lower, upper, head = self.parts["lower"], self.parts["upper"], self.parts["head"]
      chains = ((lower, lf, ()), (upper, uf, (lower.tags[lf]["tag_torso"],)),
                (head, 0, (upper.tags[uf]["tag_head"], lower.tags[lf]["tag_torso"])))
      verts, texcoords, faces = [], [], {}
      for part, frame, tags in chains:
        for surface in part.surfaces:
          if surface.name not in self.materials:
            continue
          base = len(verts)
          for p, (s, t) in zip(surface.frames[frame], surface.texcoords):
            for tag in tags:
              p = tag_point(tag, p)
            verts.append(tuple(c * self.scale for c in p))
            texcoords.append((s, 1.0 - t))
          faces.setdefault(surface.name, []).extend([[(base + i, base + i) for i in tri] for tri in surface.triangles])
      self.meshes[key] = (verts, texcoords, faces)
    return self.meshes[key]

  def draw(self, legs, torso):
    import objfu
    verts, texcoords, faces = self.mesh(legs, torso)
    objfu.draw_mesh(verts, texcoords, faces, self.textures, set())

  def hang(self, legs, torso, points):
    """A gun's points, in the model's units, hung on the torso's tag_weapon in that pose, in metres from the seat,
    or None for a model without the tag."""
    lf, uf = self.animations[legs][0], self.animations[torso][0]
    lower, upper = self.parts["lower"], self.parts["upper"]
    if "tag_weapon" not in upper.tags[uf]:
      return None
    hung = []
    for p in points:
      p = tag_point(lower.tags[lf]["tag_torso"], tag_point(upper.tags[uf]["tag_weapon"], p))
      hung.append(tuple(c * self.scale for c in p))
    return hung


# The pilot model, once loaded, by the root that holds it and the textures it was loaded into.
pilots = {}


def load_pilot(roots, textures):
  """The pilot model, in its default skin, or None if no root holds it."""
  root = pilot_root(roots)
  if root is None:
    return None
  key = (str(root), id(textures))
  if key not in pilots:
    skin = {}
    for r in roots:
      path = Path(r) / PILOT_MODEL / f"{PILOT_SKIN}.skin"
      if path.is_file():
        skin = read_skin(path.read_text())
        break
    pilots[key] = Figure(root / PILOT_MODEL, skin)
    pilots[key].dress(roots, textures)
  return pilots[key]


class AircraftView:
  def __init__(self, aircraft, roots, textures):
    self.aircraft = aircraft
    # its model's directory: its own, or that of the aircraft whose model it shares
    directory = aircraft_dir(aircraft.model or aircraft.name, roots)
    self.directory = directory
    self.config_path = directory / "model.cfg"
    self.config = self.config_path.read_text() if self.config_path.is_file() else ""
    self.saved_eye = eye_origin(self.config)
    self.eye = self.saved_eye or (0.0, 0.0, 0.0)
    self.internal = internal_faces(self.config)
    self.airframe = Model(directory / f"{directory.name}.obj", roots, textures)
    # its crew: the pilot model, seated in each of its seats, as they were saved and as they are nudged
    self.pilot = load_pilot(roots, textures)
    self.saved_seats = list(aircraft.seats)
    self.seats = list(aircraft.seats)
    # the seat that the selection nudges: None is the eye
    self.selected = None
    # the guns its gunners hold, and their posts, by his seat: (bearing, weapon, post)
    self.held = {}
    for seat, mount in gunner_seats(aircraft).items():
      names = aircraft.held[mount][:2]
      if not any(names):
        continue
      models = []
      for name in names:
        if name and not (directory / name).is_file():
          raise SystemExit(f"aircraft {aircraft.name}: its gun's model {directory / name} is missing")
        models.append(Model(directory / name, roots, textures) if name else None)
      self.held[seat] = (gunner_rest(aircraft, seat, mount), *models)
    # its parts are its model's, as the client game reads them
    spec = directory / "aircraft.json"
    try:
      self.parts = read_parts(spec) if spec.is_file() else []
    except ValueError as e:
      raise SystemExit(str(e))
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
    from OpenGL.GL import (GL_CULL_FACE, GL_TEXTURE_2D, glDisable, glEnable, glMultMatrixf, glPopMatrix, glPushMatrix,
                           glTranslatef)
    glEnable(GL_TEXTURE_2D)
    self.airframe.draw(visible_faces(self.airframe.faces, self.internal, cockpit))
    # each surface is its own entity in the game, at the aircraft's pose and turned about its hinge
    for i, model in enumerate(self.part_models):
      if model:
        glPushMatrix()
        glMultMatrixf(gl_matrix(part_pose(self.parts, i, deflections or dict.fromkeys(DRIVERS, 0.0))))
        model.draw()
        glPopMatrix()
    # Cg_AddCrew seats the pilot model in each seat, at the aircraft's pose: the pilot's, the first, is left out of the
    # cockpit, and the rest of its crew, its observers and gunners, the pilot sees from it
    if self.pilot:
      for k, (seat, (legs, torso)) in enumerate(zip(self.seats, crew_poses(self.aircraft))):
        if k == 0 and cockpit:
          continue
        glPushMatrix()
        glTranslatef(*seat)
        if k in self.held:
          self.draw_held(*self.held[k], legs, torso)
        self.pilot.draw(legs, torso)
        glPopMatrix()
    if self.selected is not None:
      self.draw_selection()
    # Cg_AddEntity_Aces places each propeller's origin at its hub, in the aircraft's own space,
    # and spins it about the nose's axis; at rest, that is no turn at all
    for hub, blades, boss in self.propellers:
      glPushMatrix()
      glTranslatef(*hub)
      blades.draw()
      if boss:
        boss.draw()
      glPopMatrix()
    glDisable(GL_CULL_FACE)     # the markers and the text are drawn flat, facing as they fall

  def draw_held(self, bearing, weapon, post, legs, torso):
    """Turns a gunner, at his seat, to the bearing he rests at, and draws his gun in his hands, and its post."""
    import objfu
    from OpenGL.GL import glRotatef
    glRotatef(bearing, 0.0, 0.0, 1.0)
    if weapon:
      hung = self.pilot.hang(legs, torso, weapon.verts)
      if hung:
        objfu.draw_mesh(hung, weapon.texcoords, weapon.faces, weapon.textures, weapon.two_sided)
    if post:
      placed = [tuple(g + c * self.pilot.scale for g, c in zip(GUNNER_GRIP, v)) for v in post.verts]
      objfu.draw_mesh(placed, post.texcoords, post.faces, post.textures, post.two_sided)

  def pilot_bounds(self):
    """The pilot model's bounds, about its seat, or a seated figure's guess with none."""
    if not self.pilot:
      return (-0.45, -0.25, -0.05), (0.65, 0.25, 0.95)
    points = [v for part in self.pilot for v in part.verts]
    return tuple(min(c) for c in zip(*points)), tuple(max(c) for c in zip(*points))

  def draw_selection(self):
    """Boxes the pilot model in the selected seat, and marks the seat, through the airframe."""
    import objfu
    from OpenGL.GL import GL_DEPTH_TEST, GL_TEXTURE_2D, glDisable, glEnable
    seat = self.seats[self.selected]
    mins, maxs = self.pilot_bounds()
    glDisable(GL_TEXTURE_2D)
    glDisable(GL_DEPTH_TEST)
    low, high = (tuple(s + m for s, m in zip(seat, bound)) for bound in (mins, maxs))
    objfu.draw_box(low, high, color=(1.0, 0.3, 0.25))
    objfu.draw_crosshair(seat, 0.05)
    glEnable(GL_DEPTH_TEST)

  def select_next(self):
    """Selects the next seat, then the eye, then the first seat again. Returns what is now selected."""
    if not self.seats:
      return None
    self.selected = 0 if self.selected is None else (self.selected + 1 if self.selected + 1 < len(self.seats) else None)
    return self.selected

  def nudge(self, dx, dy, dz):
    """Moves the selected seat, or, with none, the eye, by (dx, dy, dz) in the game's axes."""
    if self.selected is None:
      self.eye = tuple(round(c + d, 3) for c, d in zip(self.eye, (dx, dy, dz)))
      return
    k = self.selected
    self.seats[k] = tuple(round(c + d, 5) + 0.0 for c, d in zip(self.seats[k], (dx, dy, dz)))

  def shift(self, k):
    """How far seat `k` has moved since it was loaded or saved, in the game's axes."""
    return tuple(round(c - s, 5) + 0.0 for c, s in zip(self.seats[k], self.saved_seats[k]))

  def reset(self):
    """Returns the selected seat, or the eye, to where it was saved."""
    if self.selected is None:
      self.eye = self.saved_eye or (0.0, 0.0, 0.0)
      return
    self.seats[self.selected] = self.saved_seats[self.selected]

  def crew_unsaved(self):
    return self.seats != self.saved_seats

  def pilots_path(self):
    """aces-data's scripts/aces/pilots.py: the model's directory is aces-data/target/aces/models/aircraft/<name>."""
    return self.directory.parents[4] / "scripts" / "aces" / "pilots.py"

  def save_crew(self):
    """Writes the nudged seats into the aircraft.json they were read from, and into their entries of pilots.py's CREW,
    so that a later run of it keeps them. An aircraft that CREW does not list, which pilots.py does not seat, has its
    aircraft.json alone written; one whose entry does not fit its seats has nothing written. Returns what it wrote, as
    a message."""
    moved = [k for k in range(len(self.seats)) if self.seats[k] != self.saved_seats[k]]
    if not moved:
      return ""
    name, path, table = self.aircraft.name, Path(self.aircraft.path), self.pilots_path()
    note, crew = f"(no {table}, so no CREW)", None
    try:
      if table.is_file():
        entry = read_crew_table(table.read_text()).get(name)
        if entry is None:
          note = f"(CREW has no entry for {name}, which pilots.py does not seat)"
        else:
          order = match_seats(self.saved_seats, entry)
          crew = update_crew_text(table.read_text(), name, {order[k]: self.shift(k) for k in moved})
      text = path.read_text()
      for k in moved:
        text = set_seat_origin(text, k, self.seats[k])
    except ValueError as e:
      return f"Did not save the seats: {e}"
    path.write_text(text)
    written = [f"{name}'s {path.name}"]
    if crew is not None:
      table.write_text(crew)
      written.append(f"{table.name}'s CREW")
    else:
      written.append(note)
    self.saved_seats = list(self.seats)
    self.aircraft.seats = list(self.seats)
    return "Saved " + ", ".join(written)

  def draw_markers(self, convergence, boxes):
    import objfu
    from OpenGL.GL import (GL_DEPTH_TEST, GL_LINES, GL_TEXTURE_2D, glBegin, glColor3f, glDisable, glEnable, glEnd,
                           glLineWidth, glVertex3f)
    glDisable(GL_TEXTURE_2D)
    glDisable(GL_DEPTH_TEST)
    objfu.draw_crosshair(self.eye, 0.08)
    for gun, direction in zip(self.aircraft.guns, self.aircraft.gun_directions):
      objfu.draw_crosshair(gun, 0.04)
      glLineWidth(1.5)
      glBegin(GL_LINES)
      glColor3f(1.0, 0.9, 0.2)
      glVertex3f(*gun)
      glVertex3f(*gun_target(gun, convergence, direction))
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
  if view.selected is not None:
    k = view.selected
    shift = [c - s for c, s in zip(view.seats[k], view.saved_seats[k])]
    dirty += f"  seat {k + 1}/{len(view.seats)} ({'pilot' if k == 0 else 'crew'}) " \
             f"{shift[0]:+.3f} {shift[1]:+.3f} {shift[2]:+.3f}"
  if view.crew_unsaved():
    dirty += "  *crew unsaved*"
  surfaces = ""
  if view.parts and deflections:
    surfaces = "  " + " ".join(f"{k[:3]} {deflections[k]:+.2f}" for k in DRIVERS)
  return (f"{view.aircraft.name}  [{'cockpit' if cockpit else 'external'}]  "
          f"eye {eye[0]:.3f} {eye[1]:.3f} {eye[2]:.3f}{dirty}{surfaces}")


HELP = ("Tab/PgUp/PgDn: aircraft  V: view  M: markers  B: hit boxes  WASD, right mouse, Shift: fly",
        "Arrows: eye x/y  R/F: eye z  Shift: coarse  0: reset eye  Ctrl+S: save eye",
        "N: select a seat, to nudge, reset and save it as the eye is, and then the eye again",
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

  roots = [Path(p).expanduser().resolve() for p in args.path] or [ACES_DATA / "aces", QUETOO_DATA / "default"]
  try:
    roster = read_roster(roots)
    convergence = gun_convergence()
  except ValueError as e:
    raise SystemExit(str(e))
  selected = select_aircraft(roster, args.aircraft)
  try:
    deflections = parse_deflections(args.deflect)
  except ValueError as e:
    raise SystemExit(f"--deflect {e}")

  import pygame
  import objfu
  from OpenGL.GL import GL_BACK, GL_CW, GL_DEPTH_TEST, GL_TEXTURE_2D, glClearColor, glCullFace, glEnable, glFrontFace
  from pygame.locals import DOUBLEBUF, KEYDOWN, OPENGL, QUIT, RESIZABLE, WINDOWSIZECHANGED

  pygame.init()
  size = (1280, 800)
  flags = DOUBLEBUF | OPENGL | (pygame.HIDDEN if args.screenshot else RESIZABLE)
  pygame.display.set_mode(size, flags)
  pygame.display.set_caption("aircraft-fu")
  fonts = (pygame.font.SysFont("menlo", 20, bold=True), pygame.font.SysFont("menlo", 16))
  glEnable(GL_DEPTH_TEST)
  glEnable(GL_TEXTURE_2D)
  # the faces the engine draws: it culls the back of every opaque one, so an inward one is missing here too
  glCullFace(GL_BACK)
  glFrontFace(GL_CW)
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
        if key == pygame.K_ESCAPE:
          running = False
        elif key == pygame.K_s and mods & (pygame.KMOD_CTRL | pygame.KMOD_META):
          view.save_eye()
          state["status"] = f"Saved {view.config_path}"
          crew = view.save_crew()
          if crew:
            state["status"] += "; " + crew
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
        elif key == pygame.K_n:
          chosen = view.select_next()
          state["status"] = "Nudging the eye" if chosen is None else f"Nudging seat {chosen + 1} of {len(view.seats)}"
        elif key == pygame.K_UP:
          view.nudge(step, 0, 0)
        elif key == pygame.K_DOWN:
          view.nudge(-step, 0, 0)
        elif key == pygame.K_LEFT:
          view.nudge(0, step, 0)
        elif key == pygame.K_RIGHT:
          view.nudge(0, -step, 0)
        elif key == pygame.K_r:
          view.nudge(0, 0, step)
        elif key == pygame.K_f:
          view.nudge(0, 0, -step)
        elif pygame.key.name(key) in SURFACE_KEYS:
          driver, direction = SURFACE_KEYS[pygame.key.name(key)]
          d = state["deflections"]
          d[driver] = max(-1.0, min(1.0, round(d[driver] + direction * DEFLECTION_STEP, 3)))
        elif key == pygame.K_c:
          state["deflections"] = dict.fromkeys(DRIVERS, 0.0)
        elif key == pygame.K_0:
          view.reset()
          state["status"] = "Reset to the saved one"
    state["camera"].update(seconds)
    render(view, state, size, fonts)
    pygame.display.flip()
  state["camera"].release()
  pygame.quit()


if __name__ == "__main__":
  main()
