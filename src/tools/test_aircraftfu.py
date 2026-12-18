import json
import math
import shutil
from types import SimpleNamespace
import tempfile
import unittest
from pathlib import Path

import aircraftfu
from aircraftfu import (ACES_DATA, QUETOO_DATA, DRIVERS, Aircraft, eye_origin, gl_matrix, glob_match, gun_convergence, gun_direction,
                        gun_target, internal_faces, is_internal_face, parse_aircraft, parse_deflections, parse_parts,
                        part_degrees, part_pose, plain_json, read_aircraft, read_json, read_parts, read_roster,
                        select_aircraft, set_eye_origin, visible_faces)
from aircraftfu import (AircraftView, crew_figures, figure_centroid, match_seats, read_crew_table, rewrite_obj_vertices,
                        seat_in_game_axes, shift_vertices, update_crew_text)

CONFIG = '''// the aircraft's own
{
"type" "eye"   // here
"origin" "1.5 0 0.808"
}

{
"type" "internal"
"face" "alt"
"face" "glass_*"
}
'''

# An aircraft.json as the game reads it: comments, a trailing comma and an omitted one, and hit boxes
# in a part, a part nested in it, and a mount.
AIRCRAFT = '''{
  // the aircraft's own, and a comment that holds "propellers": [] and a brace }
  "title": "One // not a comment",
  "propellers": [ { "model": "propeller", "hub": [2, 0, 0.1], "spin": -1, "radius": 1.2 } ],
  "guns": [ { "gun": "vickers", "muzzle": [2, -0.1, 0.4] }, { "gun": "vickers", "muzzle": [2, 0.1, 0.4] }, ],
  /* a block comment, over
     two lines */
  "mounts": [ { "gun": "lewis", "muzzle": [-1, 0, 1], "hitBoxes": [ { "mins": [-2, -1, 0], "maxs": [-1, 1, 1] } ] } ]
  "hitBoxes": [ { "zone": "airframe", "mins": [0, -1, -1], "maxs": [1, 1, 1] } ],
  "parts": [
    { "name": "tail", "model": "tail.obj", "break": "tail", "pivot": [-2, 0, 0], "rest": 0.5, "radius": 1,
      "hitBoxes": [ { "zone": "elevator", "mins": [-3, -1, 0], "maxs": [-2, 1, 0.2] } ],
      "parts": [
        { "name": "rudder", "model": "rudder.obj", "driver": "rudder", "pivot": [-2.4, 0, 0.6], "axis": [0, 0, 1],
          "travel": [[-1, -15], [1, 15]], "hitBoxes": [ { "zone": "rudder", "mins": [-3, -0.1, 0.2], "maxs": [-2.4, 0.1, 1] } ] }
      ] },
  ],
}
'''


def roster_roots():
  return [ACES_DATA / "aces", QUETOO_DATA / "default"]


def real_roster(test):
  if not list((ACES_DATA / "aces" / "models" / "aircraft").glob("*/aircraft.json")):
    test.skipTest("aces-data is not beside this repository")
  return read_roster(roster_roots())


class JsonTest(unittest.TestCase):
  def test_plain(self):
    text = plain_json(AIRCRAFT)
    self.assertEqual(len(text.splitlines()), len(AIRCRAFT.splitlines()))  # errors say the file's lines
    data = json.loads(text)
    self.assertEqual(data["title"], "One // not a comment")
    self.assertEqual(len(data["guns"]), 2)
    self.assertEqual(data["parts"][0]["parts"][0]["name"], "rudder")
    self.assertEqual(json.loads(plain_json('{ "a": [1 2 3] "b": "x" }')), {"a": [1, 2, 3], "b": "x"})
    self.assertEqual(json.loads(plain_json('[ "a\\"//", ]')), ['a"//'])

  def test_errors_say_where(self):
    with tempfile.TemporaryDirectory() as tmp:
      path = Path(tmp) / "aircraft.json"
      path.write_text('{\n  "a": 1,\n  "b": }\n')
      with self.assertRaisesRegex(ValueError, f"^{path}: .*line 3"):
        read_json(path)
      path.write_text('{ "a": 1 /* unclosed')
      with self.assertRaisesRegex(ValueError, "cannot be read"):
        read_json(path)


class RosterTest(unittest.TestCase):
  def test_fields(self):
    a = parse_aircraft(json.loads(plain_json(AIRCRAFT)), "one")
    self.assertEqual((a.name, a.model, a.title), ("one", "one", "One // not a comment"))
    self.assertEqual(a.propellers, [("propeller", (2.0, 0.0, 0.1), -1.0)])
    self.assertEqual(a.guns, [(2.0, -0.1, 0.4), (2.0, 0.1, 0.4)])
    # its own boxes, then its parts', depth first, then its mounts', as the game collects them
    self.assertEqual([box[0] for box in a.hit_boxes], [(0.0, -1.0, -1.0), (-3.0, -1.0, 0.0), (-3.0, -0.1, 0.2), (-2.0, -1.0, 0.0)])

  def test_model(self):
    data = json.loads(plain_json(AIRCRAFT))
    data["model"] = "other"
    self.assertEqual(parse_aircraft(data, "one").model, "other")

  def test_malformed(self):
    data = json.loads(plain_json(AIRCRAFT))
    for change, why in ((lambda d: d.pop("propellers"), "^propellers is missing"),
                        (lambda d: d["propellers"][0].update(hub=[1, 2]), r"^propellers\[0\]\.hub must hold 3 numbers"),
                        (lambda d: d["propellers"][0].update(spin="x"), r"^propellers\[0\]\.spin must be a number"),
                        (lambda d: d["guns"][1].pop("muzzle"), r"^guns\[1\]\.muzzle is missing"),
                        (lambda d: d["hitBoxes"][0].update(maxs=[1, 1]), r"^hitBoxes\[0\]\.maxs must hold 3 numbers"),
                        (lambda d: d["parts"][0]["parts"][0]["hitBoxes"][0].pop("mins"),
                         r"^parts\[0\]\.parts\[0\]\.hitBoxes\[0\]\.mins is missing")):
      with self.subTest(why=why):
        bad = json.loads(json.dumps(data))
        change(bad)
        with self.assertRaisesRegex(ValueError, why):
          parse_aircraft(bad, "one")
    with self.assertRaisesRegex(ValueError, "must hold an object"):
      parse_aircraft([], "one")

  def test_roster_is_sorted_and_searched(self):
    with tempfile.TemporaryDirectory() as tmp:
      first, second = Path(tmp) / "first", Path(tmp) / "second"
      for root, name, title in ((first, "zeta", "Z"), (first, "alpha", "A"), (second, "alpha", "shadowed"),
                                (second, "beta", "B")):
        (root / "models" / "aircraft" / name).mkdir(parents=True)
        (root / "models" / "aircraft" / name / "aircraft.json").write_text(AIRCRAFT.replace("One // not a comment", title))
      roster = read_roster([first, second])
      self.assertEqual([(a.name, a.title) for a in roster], [("alpha", "A"), ("beta", "B"), ("zeta", "Z")])
      path = first / "models" / "aircraft" / "zeta" / "aircraft.json"
      path.write_text('{ "title": "Z" }')
      with self.assertRaisesRegex(ValueError, f"^{path}: propellers is missing"):
        read_roster([first, second])
      with self.assertRaisesRegex(ValueError, "no models/aircraft"):
        read_roster([Path(tmp) / "none"])
      self.assertEqual(read_aircraft(second / "models" / "aircraft" / "beta" / "aircraft.json").name, "beta")

  def test_real_roster(self):
    roster = real_roster(self)
    self.assertGreaterEqual(len(roster), 15)
    self.assertEqual([a.name for a in roster], sorted(a.name for a in roster))
    for a in roster:
      with self.subTest(aircraft=a.name):
        self.assertTrue(a.propellers)
        self.assertTrue(a.hit_boxes)
        # its model's directory holds its airframe, as the viewer draws it
        # (CI fetches the aircraft's JSON alone, without their models)
        if any(ACES_DATA.glob("aces/models/aircraft/*/*.obj")):
          self.assertTrue((ACES_DATA / "aces" / "models" / "aircraft" / a.model / f"{a.model}.obj").is_file())
    models = {a.name: a.model for a in roster}
    if "fokker-d7f" in models:
      self.assertEqual(models["fokker-d7f"], "fokker-d7")

  def test_select(self):
    roster = [Aircraft("sopwith-camel"), Aircraft("sopwith-triplane"), Aircraft("spad-s7")]
    self.assertEqual([a.name for a in select_aircraft(roster, ["sopwith-c*"])], ["sopwith-camel"])
    self.assertEqual(select_aircraft(roster, []), roster)
    with self.assertRaisesRegex(SystemExit, "no aircraft matches"):
      select_aircraft(roster, ["nonesuch"])

  def test_guns_converge_on_the_nose(self):
    convergence = gun_convergence()
    self.assertEqual(convergence, 100.0)
    for a in real_roster(self):
      for gun in a.guns:
        target = gun_target(gun, convergence)
        self.assertAlmostEqual(target[0], convergence, places=6)
        self.assertAlmostEqual(target[1], 0.0, places=6)
        self.assertAlmostEqual(target[2], 0.0, places=6)
        self.assertAlmostEqual(sum(c * c for c in gun_direction(gun, convergence)), 1.0)

  def test_gun_above_and_left_aims_down_and_right(self):
    d = gun_direction((2.0, 0.5, 0.5), 100.0)
    self.assertLess(d[1], 0)
    self.assertLess(d[2], 0)


class GlobTest(unittest.TestCase):
  def test_rule(self):
    self.assertTrue(glob_match("glass_*", "glass_ffffff"))
    self.assertTrue(glob_match("GLASS_*", "glass_ffffff"))
    self.assertTrue(glob_match("asi?", "asi2"))
    self.assertFalse(glob_match("alt", "alt2"))
    self.assertFalse(glob_match("alt", "xalt"))
    self.assertTrue(glob_match("a[0-9]", "a7"))
    self.assertTrue(glob_match("a[!0-9]", "ab"))
    self.assertFalse(glob_match("a[!0-9]", "a7"))
    self.assertTrue(glob_match("a\\*", "a*"))
    self.assertFalse(glob_match("a\\*", "ab"))
    self.assertTrue(glob_match("a.b", "a.b"))
    self.assertFalse(glob_match("a.b", "axb"))

  def test_basename(self):
    self.assertTrue(is_internal_face(["panel"], "aircraft/albatros-b2/panel"))
    self.assertFalse(is_internal_face(["albatros-b2*"], "aircraft/albatros-b2/panel"))

  def test_visible_faces(self):
    faces = {"aircraft/x/panel": [1], "aircraft/x/skin": [2]}
    self.assertEqual(visible_faces(faces, ["panel"], cockpit=False), {"aircraft/x/skin": [2]})
    self.assertEqual(visible_faces(faces, ["panel"], cockpit=True), faces)


class ConfigTest(unittest.TestCase):
  def test_read(self):
    self.assertEqual(eye_origin(CONFIG), (1.5, 0.0, 0.808))
    self.assertEqual(internal_faces(CONFIG), ["alt", "glass_*"])
    self.assertIsNone(eye_origin('{\n"type" "internal"\n"face" "alt"\n}\n'))

  def test_malformed_eye(self):
    with self.assertRaisesRegex(ValueError, "three numbers"):
      eye_origin('{\n"type" "eye"\n"origin" "1 2"\n}\n')
    with self.assertRaisesRegex(ValueError, "no origin"):
      eye_origin('{\n"type" "eye"\n}\n')

  def test_write_preserves_everything_else(self):
    updated = set_eye_origin(CONFIG, (1.25, -0.1, 0.9))
    self.assertEqual(eye_origin(updated), (1.25, -0.1, 0.9))
    self.assertEqual(updated, CONFIG.replace("1.5 0 0.808", "1.25 -0.1 0.9"))
    self.assertEqual(internal_faces(updated), internal_faces(CONFIG))

  def test_write_without_an_eye_appends(self):
    text = '{\n"type" "internal"\n"face" "alt"\n}\n'
    updated = set_eye_origin(text, (1, 0, 0.5))
    self.assertTrue(updated.startswith(text))
    self.assertEqual(eye_origin(updated), (1.0, 0.0, 0.5))

  def test_origin_in_a_comment_is_not_the_eye(self):
    text = '{\n"type" "eye"\n// "origin" "9 9 9"\n"origin" "1 2 3"\n}\n'
    self.assertEqual(set_eye_origin(text, (4, 5, 6)), text.replace('"1 2 3"', '"4 5 6"'))

  def test_real_configs_round_trip_on_copies(self):
    configs = list((aircraftfu.ACES_DATA / "aces" / "models" / "aircraft").glob("*/model.cfg"))
    if not configs:
      self.skipTest("aces-data is not beside this repository")
    with tempfile.TemporaryDirectory() as tmp:
      for config in configs:
        copy = Path(tmp) / f"{config.parent.name}.cfg"
        shutil.copy(config, copy)
        original = copy.read_text()
        eye = eye_origin(original)
        if eye is None:
          continue
        self.assertEqual(eye_origin(set_eye_origin(original, eye)), eye)
        moved = set_eye_origin(original, (eye[0] + 0.1, eye[1], eye[2]))
        self.assertEqual(eye_origin(moved), tuple(round(c, 3) for c in (eye[0] + 0.1, eye[1], eye[2])))
        self.assertEqual(internal_faces(moved), internal_faces(original))
        back = set_eye_origin(moved, eye)
        self.assertEqual(eye_origin(back), eye)
        # one line differs between the original and the moved one
        a, b = original.splitlines(), moved.splitlines()
        self.assertEqual(len(a), len(b))
        self.assertEqual(sum(x != y for x, y in zip(a, b)), 1)


# The SPAD's surfaces, and a part nested in another, as acparts.py writes them into aircraft.json.
PARTS = json.loads(plain_json('''[
  { "name": "rudder", "model": "rudder.obj", "driver": "rudder", "pivot": [-2.4206, 0, 0.6311], "axis": [0, 0, 1],
    "travel": [[-1, -15], [1, 15]] },
  { "name": "elevator", "model": "elevator.obj", "driver": "elevator", "pivot": [-2.3156, 0, 0.5031],
    "axis": [0, 1, 0], "travel": [[-1, -15], [1, 15]] },
  { "name": "aileron-left", "model": "aileron-left.obj", "driver": "aileron", "pivot": [1.3044, 2.965, 0.9091],
    "axis": [0, 1, 0], "travel": [[-0.75, 15], [0, 0], [0.75, -15]] },
  { "name": "aileron-right", "model": "aileron-right.obj", "driver": "aileron", "pivot": [1.3044, -2.965, 0.9091],
    "axis": [0, 1, 0], "travel": [[-0.75, -15], [0, 0], [0.75, 15]] },
  // a part with no model, which only turns the part nested in it
  { "name": "warp", "driver": "aileron", "pivot": [0, 0, 0], "axis": [1, 0, 0], "travel": [[-1, -1], [1, 1]],
    "parts": [
      { "name": "warp-tip", "model": "warp-tip.obj", "driver": "aileron", "pivot": [0, 3, 0], "axis": [0, 0, 2],
        "travel": [[-1, -2], [1, 2]] }
    ] },
]'''))

ONE = {"name": "a", "driver": "rudder", "pivot": [0, 0, 0], "axis": [0, 0, 1], "travel": [[-1, -1], [1, 1]]}
WHEELS = {"name": "wheels", "model": "wheels.obj", "driver": "wheels", "pivot": [1.97, 0, -1.125], "axis": [0, 1, 0],
          "radius": 0.3544}
TAIL = {"name": "tail", "model": "tail.obj", "break": "tail", "pivot": [-2.04918, 0, 0.48426], "rest": 0.65391,
        "radius": 1.35472}


def but(part, **changes):
  """The part with keys changed, and those given None taken out."""
  out = dict(part, **changes)
  return {k: v for k, v in out.items() if v is not None}


NEUTRAL = dict.fromkeys(DRIVERS, 0.0)


def apply(pose, point):
  """Returns where the pose carries a point of the part's model."""
  axes, t = pose
  return tuple(sum(axes[j][k] * point[j] for j in range(3)) + t[k] for k in range(3))


def distance(a, b):
  return math.dist(a, b)


class PartsTest(unittest.TestCase):
  def test_parse(self):
    parts = parse_parts(PARTS)
    self.assertEqual([p.name for p in parts], ["rudder", "elevator", "aileron-left", "aileron-right", "warp", "warp-tip"])
    elevator = parts[1]
    self.assertEqual((elevator.model, elevator.driver, elevator.pivot, elevator.axis), ("elevator.obj", "elevator", (-2.3156, 0.0, 0.5031), (0.0, 1.0, 0.0)))
    self.assertEqual(elevator.table, [(-1.0, -15.0), (1.0, 15.0)])
    self.assertEqual(parts[2].table, [(-0.75, 15.0), (0.0, 0.0), (0.75, -15.0)])
    self.assertEqual(parts[4].model, "")
    self.assertEqual(parts[5].parent, 4)
    self.assertAlmostEqual(parts[5].axis[2], 1.0)  # normalized
    self.assertEqual(parse_parts([]), [])

  def test_depth_first(self):
    # each part before the parts nested in it, as Cg_ReadParts reads them
    nested = [but(TAIL, parts=[but(ONE, name="b", parts=[but(ONE, name="c")]), but(ONE, name="d")]), but(ONE, name="e")]
    parts = parse_parts(nested)
    self.assertEqual([(p.name, p.parent) for p in parts], [("tail", -1), ("b", 0), ("c", 1), ("d", 0), ("e", -1)])

  def test_parse_refuses(self):
    self.assertEqual(len(parse_parts([ONE])), 1)
    self.assertFalse(parse_parts([ONE])[0].fixed)
    self.assertTrue(parse_parts([but(ONE, fixed=True)])[0].fixed)
    deep = ONE
    for i in range(aircraftfu.MAX_PART_DEPTH):
      deep = but(ONE, name=f"n{i}", parts=[deep])
    for bad in ([but(ONE, driver="flaps")], [but(ONE, pivot=[0, 0])], [but(ONE, pivot=None)], [but(ONE, axis=[0, 0, 0])],
                [but(ONE, travel=[[-1, -1], [1]])], [but(ONE, travel=[[1, -1], [-1, 1]])], [but(ONE, travel=[])],
                [but(ONE, travel=[[i, i] for i in range(9)])], [but(ONE, travel=None)], [but(ONE, driver=None)],
                [but(ONE, axis=None)], [but(ONE, parent="b")], [but(ONE, color="red")], [but(ONE, fixed="yes")],
                [but(ONE, rest=0.5)], [but(ONE, name=None)], [but(ONE, name=7)], [ONE, ONE], [1], "part",
                [but(ONE, parts="b")], [deep], [but(ONE, name=f"p{i}") for i in range(aircraftfu.MAX_PARTS + 1)],
                [but(ONE, name=f"p{i}", parts=[but(ONE, name=f"q{i}")]) for i in range(13)]):
      with self.subTest(bad=bad):
        with self.assertRaisesRegex(ValueError, "^parts"):
          parse_parts(bad)

  def test_wheels(self):
    part = parse_parts([WHEELS])[0]
    self.assertEqual((part.driver, part.radius, part.table, part.model), ("wheels", 0.3544, [], "wheels.obj"))
    self.assertEqual(part.axis, (0.0, 1.0, 0.0))
    # they stand still, as the propellers do, whatever the controls are
    axes, t = part_pose(parse_parts([WHEELS]), 0, dict(elevator=1.0, aileron=-1.0, rudder=0.5))
    self.assertEqual(axes, [(1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)])
    self.assertEqual(t, (0.0, 0.0, 0.0))
    for bad in (but(WHEELS, travel=[[-1, -1], [1, 1]]), but(WHEELS, radius=None), but(WHEELS, radius=0),
                but(WHEELS, radius=30), but(WHEELS, radius="big"), but(WHEELS, axis=[0, -1, 0]), but(ONE, radius=0.3)):
      with self.subTest(bad=bad):
        with self.assertRaisesRegex(ValueError, "^parts"):
          parse_parts([bad])

  def test_structures(self):
    parts = parse_parts([but(TAIL, parts=[ONE]), but(TAIL, name="wing-left", model="wing-left.obj", **{"break": "left"})])
    tail = parts[0]
    self.assertEqual((tail.structure, tail.driver, tail.model, tail.rest, tail.radius), ("tail", "", "tail.obj", 0.65391, 1.35472))
    self.assertEqual(parts[1].parent, 0)
    # a structure turns nothing, whatever the controls are
    axes, t = part_pose(parts, 0, dict(elevator=1.0, aileron=-1.0, rudder=0.5))
    self.assertEqual(axes, [(1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)])
    for bad in ([but(TAIL, driver="rudder")], [but(TAIL, axis=[0, 0, 1])], [but(TAIL, travel=[[-1, -1], [1, 1]])],
                [but(TAIL, rest=None)], [but(TAIL, radius=None)], [but(TAIL, model=None)], [but(TAIL, radius=60)],
                [but(TAIL, rest=-1)], [but(TAIL, **{"break": "nose"})], [TAIL, but(TAIL, name="tail-2")],
                [but(ONE, parts=[TAIL])]):
      with self.subTest(bad=bad):
        with self.assertRaisesRegex(ValueError, "^parts"):
          parse_parts(bad)

  def test_read_parts(self):
    with tempfile.TemporaryDirectory() as tmp:
      path = Path(tmp) / "aircraft.json"
      path.write_text(AIRCRAFT)
      self.assertEqual([p.name for p in read_parts(path)], ["tail", "rudder"])
      path.write_text('{ "title": "no parts" }')
      self.assertEqual(read_parts(path), [])
      path.write_text('{ "parts": [ { "name": "a" } ] }')
      with self.assertRaisesRegex(ValueError, rf"^{path}: parts\[0\] \(a\): pivot is missing"):
        read_parts(path)

  def test_real_parts(self):
    # the data's, where this is run beside it: every model's parts read, and their models are there
    found = [p for p in (ACES_DATA / "aces" / "models" / "aircraft").glob("*/aircraft.json") if (p.parent / f"{p.parent.name}.obj").is_file()]
    if not found:
      self.skipTest("aces-data is not beside this repository")
    for path in found:
      with self.subTest(path=path.parent.name):
        parts = read_parts(path)
        self.assertTrue(parts)
        for part in parts:
          if part.model:
            self.assertTrue((path.parent / part.model).is_file(), part.model)

  def test_degrees(self):
    elevator, left, right = parse_parts(PARTS)[1:4]
    self.assertAlmostEqual(part_degrees(elevator, 0.0), 0.0)
    self.assertAlmostEqual(part_degrees(elevator, 0.5), 7.5)
    self.assertAlmostEqual(part_degrees(elevator, -1.0), -15.0)
    self.assertAlmostEqual(part_degrees(elevator, 3.0), 15.0)
    self.assertAlmostEqual(part_degrees(right, 0.375), 7.5)
    self.assertAlmostEqual(part_degrees(right, 1.0), 15.0)
    self.assertAlmostEqual(part_degrees(left, 1.0), -15.0)
    self.assertAlmostEqual(part_degrees(left, -0.375), 7.5)

  def test_deflections(self):
    self.assertEqual(parse_deflections(""), NEUTRAL)
    self.assertEqual(parse_deflections("elevator=1, aileron=-1,rudder=.5"), {"elevator": 1.0, "aileron": -1.0, "rudder": 0.5})
    self.assertEqual(parse_deflections("elevator=7")["elevator"], 1.0)
    for bad in ("flaps=1", "elevator=up", "1"):
      with self.assertRaises(ValueError):
        parse_deflections(bad)

  def test_surfaces_turn_the_right_way(self):
    parts = parse_parts(PARTS)
    aft = {0: (-2.4206 - 0.3, 0.0, 0.6311), 1: (-2.3156 - 0.3, 0.0, 0.5031),
           2: (1.3044 - 0.3, 2.965, 0.9091), 3: (1.3044 - 0.3, -2.965, 0.9091)}
    for i, trailing in aft.items():
      part = parts[i]
      full = dict(NEUTRAL, **{part.driver: 1.0})
      rest = apply(part_pose(parts, i, NEUTRAL), trailing)
      self.assertLess(distance(rest, trailing), 1e-9)
      moved = apply(part_pose(parts, i, full), trailing)
      # the hinge does not move, and the edge swings through the travel
      self.assertLess(distance(apply(part_pose(parts, i, full), part.pivot), part.pivot), 1e-9)
      self.assertAlmostEqual(distance(moved, rest), 2 * 0.3 * math.sin(math.radians(abs(part_degrees(part, 1.0))) / 2), 6)
      dx, dy, dz = (m - r for m, r in zip(moved, rest))
      if i == 0:
        self.assertLess(dy, -0.05)   # a right rudder takes its trailing edge to the right, which is -y
      elif i in (1, 3):
        self.assertGreater(dz, 0.05)  # stick aft raises the elevator's, stick right the right aileron's
      else:
        self.assertLess(dz, -0.05)   # and lowers the left's

  def test_nested(self):
    parts = parse_parts(PARTS)
    deflections = dict(NEUTRAL, aileron=1.0)
    point = (1.0, 4.0, 0.0)
    got = apply(part_pose(parts, 5, deflections), point)
    a, b = math.radians(2), math.radians(1)
    x, y, z = point[0], point[1] - 3, point[2]
    x, y = x * math.cos(a) - y * math.sin(a), x * math.sin(a) + y * math.cos(a)
    y += 3
    y, z = y * math.cos(b) - z * math.sin(b), y * math.sin(b) + z * math.cos(b)
    self.assertLess(distance(got, (x, y, z)), 1e-9)
    self.assertLess(distance(apply(part_pose(parts, 4, deflections), point), (1.0, 4 * math.cos(b), 4 * math.sin(b))), 1e-9)

  def test_gl_matrix(self):
    parts = parse_parts(PARTS)
    pose = part_pose(parts, 1, dict(NEUTRAL, elevator=1.0))
    m = gl_matrix(pose)
    self.assertEqual(len(m), 16)
    self.assertEqual(m[3], 0.0)
    self.assertEqual(m[15], 1.0)
    point = (-2.6, 0.2, 0.5)
    # column-major: the matrix times the point
    got = tuple(m[0 + k] * point[0] + m[4 + k] * point[1] + m[8 + k] * point[2] + m[12 + k] for k in range(3))
    self.assertLess(distance(got, apply(pose, point)), 1e-12)

  def test_label_shows_surfaces(self):
    class View:
      saved_eye, eye, parts, selected, figures = None, (0.0, 0.0, 0.0), [1], None, []
      crew_unsaved = staticmethod(lambda: False)
      class aircraft:
        name = "spad-s7"
    self.assertIn("ele +1.00", aircraftfu.label(View, False, dict(NEUTRAL, elevator=1.0)))
    View.parts = []
    self.assertNotIn("ele", aircraftfu.label(View, False, dict(NEUTRAL, elevator=1.0)))


PILOTS = """# seats, in FlightGear's frame
CREW = {
    'albatros-b2': [(-2.04, 0.0, 0.0), (-0.60, 0.0, 0.0)],
    'gotha-g5': [(-4.04435, -0.17981, -0.09947), (-5.42, 0.0, 0.25), (-1.65, 0.0, 0.25)],
    'sopwith-camel': [(0.276, 0.02, -0.20)],
}
"""

# a figure of three vertices, in the game's axes (x forward, y left, z up)
FIGURE = ((0.0, 0.0, 0.0), (0.2, 0.0, 0.0), (0.0, 0.1, 0.6))
OFFSET = (0.4, 0.0, 0.0)


def figure_at(seat):
  """A figure's vertices, in the game's axes, at a seat of CREW's."""
  origin = tuple(c + o for c, o in zip(seat_in_game_axes(seat), OFFSET))
  return [tuple(p + o for p, o in zip(point, origin)) for point in FIGURE]


def figure_obj(figures):
  """An OBJ of the figures, whose vertices are in the game's axes: the file's own have y and z swapped."""
  lines = ["# the figures"]
  for verts in figures:
    lines += ["v %.5f %.5f %.5f" % (x, z, y) for x, y, z in verts]
  return "\n".join(lines + ["usemtl aircraft/pilot/ww1_pilot_old", "f 1/1/1 2/1/1 3/1/1", ""])


class CrewTest(unittest.TestCase):
  def test_figures_are_the_pilots_mesh_repeated(self):
    self.assertEqual([(f.source, f.first, f.count) for f in crew_figures(3, 6)],
                     [("pilot.obj", 0, 3), ("crew.obj", 0, 3), ("crew.obj", 3, 3)])
    self.assertEqual([f.source for f in crew_figures(3, 0)], ["pilot.obj"])
    self.assertEqual(crew_figures(0, 0), [])
    with self.assertRaisesRegex(ValueError, "not whole figures"):
      crew_figures(3, 7)

  def test_shifting_moves_only_one_figure(self):
    verts = [(0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (5.0, 5.0, 5.0), (6.0, 5.0, 5.0)]
    shift_vertices(verts, 2, 2, (0.5, -1.0, 2.0))
    self.assertEqual(verts, [(0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (5.5, 4.0, 7.0), (6.5, 4.0, 7.0)])
    self.assertEqual(figure_centroid(verts, aircraftfu.Figure("crew.obj", 2, 2)), (6.0, 4.0, 7.0))

  def test_rewriting_changes_only_the_vertex_lines_of_the_blocks_moved(self):
    text = figure_obj([figure_at((0, 0, 0)), figure_at((1, 0, 0))])
    out = rewrite_obj_vertices(text, [(3, 3, (0.1, 0.2, 0.3))])  # the second figure: forward, left and up
    old, new = text.split("\n"), out.split("\n")
    self.assertEqual(old[:4], new[:4])
    self.assertEqual(old[7:], new[7:])
    x, y, z = (float(c) for c in old[4].split()[1:])  # the file's own axes: y is up, z is left
    self.assertEqual(new[4], "v %.5f %.5f %.5f" % (x + 0.1, y + 0.3, z + 0.2))

  def test_the_crew_table_is_read_and_a_seat_moved_in_it(self):
    self.assertEqual(read_crew_table(PILOTS)["gotha-g5"][1], (-5.42, 0.0, 0.25))
    with self.assertRaisesRegex(ValueError, "no CREW"):
      read_crew_table("X = {}")
    # forward is FlightGear's -x, left its -y, up its z
    updated = update_crew_text(PILOTS, "gotha-g5", {1: (0.1, 0.05, 0.02)})
    self.assertEqual(updated, PILOTS.replace("(-5.42, 0.0, 0.25)", "(-5.52, -0.05, 0.27)"))
    with self.assertRaisesRegex(ValueError, "no entry"):
      update_crew_text(PILOTS, "nonesuch", {0: (0, 0, 0)})

  def test_figures_find_their_seats(self):
    seats = read_crew_table(PILOTS)["gotha-g5"]
    for pilot in range(3):
      order = [pilot] + [i for i in range(3) if i != pilot]
      centroids = [tuple(c + o for c, o in zip(seat_in_game_axes(seats[i]), (0.31, -0.07, 1.2))) for i in order]
      self.assertEqual(match_seats(centroids, seats), order)
    with self.assertRaisesRegex(ValueError, "2 figures but 3 seats"):
      match_seats([(0, 0, 0), (1, 0, 0)], seats)


class CrewViewTest(unittest.TestCase):
  """Nudging and saving in the viewer, without a window: an AircraftView made without its models."""

  def make(self, root):
    seats = read_crew_table(PILOTS)["gotha-g5"]
    directory = root / "target" / "aces" / "models" / "aircraft" / "gotha-g5"
    directory.mkdir(parents=True)
    (root / "scripts" / "aces").mkdir(parents=True)
    (root / "scripts" / "aces" / "pilots.py").write_text(PILOTS)
    # seat 1 is the pilot's: pilot.obj holds the figure there, and crew.obj the others, in seat order
    pilot, crew = figure_at(seats[1]), figure_at(seats[0]) + figure_at(seats[2])
    (directory / "pilot.obj").write_text(figure_obj([pilot]))
    (directory / "crew.obj").write_text(figure_obj([crew[:3], crew[3:]]))
    view = AircraftView.__new__(AircraftView)
    view.directory, view.eye, view.saved_eye, view.selected = directory, (1.0, 0.0, 0.5), (1.0, 0.0, 0.5), None
    view.pilot, view.crew = SimpleNamespace(verts=pilot), SimpleNamespace(verts=crew)
    view.figures = crew_figures(3, 6)
    return view, directory

  def test_nudging_selects_figures_then_the_eye(self):
    with tempfile.TemporaryDirectory() as tmp:
      view, _ = self.make(Path(tmp))
      view.nudge(0.1, 0, 0)
      self.assertEqual(view.eye, (1.1, 0.0, 0.5))
      self.assertEqual([view.select_next() for _ in range(4)], [0, 1, 2, None])
      view.selected = 1
      before = list(view.crew.verts)
      view.nudge(0.0, 0.0, 0.1)
      self.assertEqual(view.eye, (1.1, 0.0, 0.5))
      self.assertEqual(view.figures[1].shift, (0.0, 0.0, 0.1))
      self.assertTrue(view.crew_unsaved())
      self.assertEqual([i for i, (a, b) in enumerate(zip(before, view.crew.verts)) if a != b], [0, 1, 2])
      view.reset()
      self.assertEqual(view.crew.verts, before)
      self.assertFalse(view.crew_unsaved())

  def test_saving_rewrites_the_figure_and_its_seat(self):
    with tempfile.TemporaryDirectory() as tmp:
      view, directory = self.make(Path(tmp))
      pilot_before = (directory / "pilot.obj").read_text()
      view.selected = 2  # crew.obj's second figure, which is seat 2
      view.nudge(0.1, 0.0, 0.0)
      view.nudge(0.0, 0.0, -0.05)
      self.assertIn("CREW", view.save_crew())
      self.assertFalse(view.crew_unsaved())
      self.assertEqual((directory / "pilot.obj").read_text(), pilot_before)
      # the figure in the file is where the viewer has it
      lines = [l for l in (directory / "crew.obj").read_text().split("\n") if l.startswith("v ")]
      x, y, z = (float(c) for c in lines[3].split()[1:])
      self.assertAlmostEqual(x, view.crew.verts[3][0], places=4)
      self.assertAlmostEqual(z, view.crew.verts[3][1], places=4)  # the file's z is the game's y
      self.assertAlmostEqual(y, view.crew.verts[3][2], places=4)
      # seat 2 moved 0.1 forward and 0.05 down; the others stayed
      table = read_crew_table((Path(tmp) / "scripts" / "aces" / "pilots.py").read_text())["gotha-g5"]
      original = read_crew_table(PILOTS)["gotha-g5"]
      self.assertEqual(table[:2], original[:2])
      self.assertEqual(table[2], (-1.75, 0.0, 0.2))
      # nothing is left to save
      self.assertEqual(view.save_crew(), "")


if __name__ == "__main__":
  unittest.main()
