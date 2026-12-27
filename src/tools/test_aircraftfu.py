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
from aircraftfu import (PILOT_MODEL, PILOT_SKIN, Figure, crew_poses, gunner_rest, gunner_seats, model_scale,
                        read_animations, tag_point)
from aircraftfu import (AircraftView, match_seats, material_image, parse_seats, read_crew_table, read_skin, seat_number,
                        seat_in_game_axes, set_seat_origin, update_crew_text)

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
  "crew": 2,
  "seats": [
    // the pilot, and a "seats": [] in a comment
    { "origin": [0.5, 0, -0.1] },
    { "origin": [-1, 0, 0.2] }
  ],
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
    # its seats, the pilot's first
    self.assertEqual(a.seats, [(0.5, 0.0, -0.1), (-1.0, 0.0, 0.2)])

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
                        (lambda d: d["guns"][1].update(trigger=3), r"^guns\[1\]\.trigger must be 1 or 2"),
                        (lambda d: d["guns"][1].update(direction=[0, 0, 0]), r"^guns\[1\]\.direction must not be zero"),
                        (lambda d: d["guns"][1].update(direction=[1, 0]), r"^guns\[1\]\.direction must hold 3 numbers"),
                        (lambda d: d["hitBoxes"][0].update(maxs=[1, 1]), r"^hitBoxes\[0\]\.maxs must hold 3 numbers"),
                        (lambda d: d["parts"][0]["parts"][0]["hitBoxes"][0].pop("mins"),
                         r"^parts\[0\]\.parts\[0\]\.hitBoxes\[0\]\.mins is missing"),
                        (lambda d: d.pop("seats"), "^seats is missing"),
                        (lambda d: d.update(seats=[]), "^seats must hold one at least"),
                        (lambda d: d.update(seats={}), "^seats must be an array"),
                        (lambda d: d.update(seats=[{"origin": [i, 0, 0]} for i in range(5)]), "^seats holds 5, but may hold 4"),
                        (lambda d: d["seats"].append({"origin": [2, 0, 0]}), "^seats must be no more than its crew of 2"),
                        (lambda d: d["seats"].__setitem__(1, [1, 0, 0]), r"^seats\[1\] must be an object"),
                        (lambda d: d["seats"][1].update(facing=180), r"^seats\[1\]\.facing is not a key of a seat"),
                        (lambda d: d["seats"][1].update(stance="kneeling"), r"^seats\[1\]\.stance must be one of seated, standing"),
                        (lambda d: d["mounts"][0].pop("muzzle"), r"^mounts\[0\]\.muzzle is missing"),
                        (lambda d: d["seats"][0].pop("origin"), r"^seats\[0\]\.origin is missing"),
                        (lambda d: d["seats"][0].update(origin=[1, 0]), r"^seats\[0\]\.origin must hold 3 numbers")):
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
      beta = second / "models" / "aircraft" / "beta" / "aircraft.json"
      self.assertEqual(read_aircraft(beta).name, "beta")
      self.assertEqual(read_aircraft(beta).path, beta)

  def test_real_roster(self):
    roster = real_roster(self)
    self.assertGreaterEqual(len(roster), 15)
    self.assertEqual([a.name for a in roster], sorted(a.name for a in roster))
    for a in roster:
      with self.subTest(aircraft=a.name):
        self.assertTrue(a.propellers)
        self.assertTrue(a.hit_boxes)
        self.assertTrue(a.seats)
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
      for gun, direction in zip(a.guns, a.gun_directions):
        if direction:
          continue
        target = gun_target(gun, convergence)
        self.assertAlmostEqual(target[0], convergence, places=6)
        self.assertAlmostEqual(target[1], 0.0, places=6)
        self.assertAlmostEqual(target[2], 0.0, places=6)
        self.assertAlmostEqual(sum(c * c for c in gun_direction(gun, convergence)), 1.0)

  def test_angled_gun_fires_along_its_direction(self):
    data = json.loads(plain_json(AIRCRAFT))
    data["guns"][1].update(trigger=2, direction=[2, 1, 0])
    a = parse_aircraft(data, "one")
    self.assertIsNone(a.gun_directions[0])
    self.assertAlmostEqual(math.degrees(math.atan2(a.gun_directions[1][1], a.gun_directions[1][0])), 26.565, places=3)
    target = gun_target(a.guns[1], 100.0, a.gun_directions[1])
    self.assertAlmostEqual(math.dist(a.guns[1], target), 100.0, places=6)
    self.assertGreater(target[1], 40.0)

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


class MaterialTest(unittest.TestCase):
  def test_model_material(self):
    with tempfile.TemporaryDirectory() as root:
      directory = Path(root) / "models" / "aircraft" / "x"
      directory.mkdir(parents=True)
      (directory / "boards.mat").write_text("{\n\tdiffusemap woods/pine\n}\n")
      (directory / "glass.mat").write_text('{\n\tdiffusemap aircraft/x/glass\n\tsurface "blend_100"\n}\n')
      self.assertEqual(aircraftfu.model_material("aircraft/x/boards", [root]), ("woods/pine", False))
      self.assertEqual(aircraftfu.model_material("aircraft/x/glass", [root]), ("aircraft/x/glass", True))
      self.assertEqual(aircraftfu.model_material("aircraft/x/skin", [root]), ("aircraft/x/skin", False))
      self.assertEqual(aircraftfu.draw_mode("aircraft/x/glass", [root]), "blend")
      self.assertEqual(aircraftfu.draw_mode("aircraft/x/boards", [root]), "solid")
      self.assertEqual(aircraftfu.draw_mode("aircraft/x/skin", [root]), "solid")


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
      saved_eye, eye, parts, selected, seats, saved_seats = None, (0.0, 0.0, 0.0), [1], None, [], []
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

# where the conversion's centring puts CREW's seats, in the game's axes, as pilots.py writes them into aircraft.json
OFFSET = (0.4, 0.0, -0.05)


def origin_of(seat):
  """The origin of a seat of CREW's, in aircraft.json."""
  return tuple(round(c + o, 5) + 0.0 for c, o in zip(seat_in_game_axes(seat), OFFSET))


def seats_json(origins):
  """An aircraft.json of seats, written by hand: comments, a trailing comma, and other keys about them."""
  lines = ["{", '  "title": "Gotha G.V",  // a "seats" in a comment', '  "seats": [']
  for k, origin in enumerate(origins):
    lines += [f"    // seat {k}, [9, 9, 9]", '    { "origin": [%s, %s, %s] },' % tuple(seat_number(c) for c in origin)]
  return "\n".join(lines + ["  ],", '  "hitBoxes": [ { "zone": "pilot", "mins": [0, 0, 0], "maxs": [1, 1, 1] } ]', "}", ""])


class SeatTest(unittest.TestCase):
  def test_numbers_are_to_a_hundredth_of_a_millimetre(self):
    self.assertEqual(seat_number(1.234567), "1.23457")
    self.assertEqual(seat_number(2.0), "2")
    self.assertEqual(seat_number(-0.1), "-0.1")
    self.assertEqual(seat_number(-0.000001), "0")
    self.assertEqual(seat_number(0.00001), "0.00001")

  def test_seats_are_parsed(self):
    self.assertEqual(parse_seats(json.loads(plain_json(seats_json([(1, 0, 0.5), (2, 0.25, 0)])))),
                     [(1.0, 0.0, 0.5), (2.0, 0.25, 0.0)])

  def test_rewriting_changes_only_the_seats_numbers(self):
    text = seats_json([(1, 0, 0.5), (2, 0.25, 0), (-1.5, 0, 0.3)])
    out = set_seat_origin(text, 1, (2.1000001, -0.3, 0.0))
    self.assertEqual(out, text.replace('{ "origin": [2, 0.25, 0] }', '{ "origin": [2.1, -0.3, 0] }'))
    self.assertEqual(parse_seats(json.loads(plain_json(out))), [(1.0, 0.0, 0.5), (2.1, -0.3, 0.0), (-1.5, 0.0, 0.3)])
    # omitted commas and an origin written across lines, as the game reads them
    text = '{ "seats": [ { "origin": [ 1,\n 0, 0 ] } { "origin": [2 0 0] /* the gunner */ } ] "crew": 2 }'
    self.assertEqual(set_seat_origin(text, 1, (2.5, 0, 0)),
                     '{ "seats": [ { "origin": [ 1,\n 0, 0 ] } { "origin": [2.5, 0, 0] /* the gunner */ } ] "crew": 2 }')
    self.assertEqual(set_seat_origin(text, 0, (1, 0, 0.1)), text.replace("[ 1,\n 0, 0 ]", "[1, 0, 0.1]"))

  def test_rewriting_says_what_is_missing(self):
    for text, index, why in (('{ "title": "a" }', 0, "no seats"), ('{ "seats": [ { "origin": [1, 0, 0] } ] }', 1, r"no seats\[1\]"),
                             ('{ "seats": [ { "facing": 0 } ] }', 0, r"seats\[0\] has no origin"), ("[]", 0, "an object")):
      with self.subTest(why=why), self.assertRaisesRegex(ValueError, why):
        set_seat_origin(text, index, (0, 0, 0))

  def test_the_crew_table_is_read_and_a_seat_moved_in_it(self):
    self.assertEqual(read_crew_table(PILOTS)["gotha-g5"][1], (-5.42, 0.0, 0.25))
    with self.assertRaisesRegex(ValueError, "no CREW"):
      read_crew_table("X = {}")
    # forward is FlightGear's -x, left its -y, up its z
    updated = update_crew_text(PILOTS, "gotha-g5", {1: (0.1, 0.05, 0.02)})
    self.assertEqual(updated, PILOTS.replace("(-5.42, 0.0, 0.25)", "(-5.52, -0.05, 0.27)"))
    with self.assertRaisesRegex(ValueError, "no entry"):
      update_crew_text(PILOTS, "nonesuch", {0: (0, 0, 0)})

  def test_seats_find_their_crew_entries(self):
    seats = read_crew_table(PILOTS)["gotha-g5"]
    for pilot in range(3):
      order = [pilot] + [i for i in range(3) if i != pilot]
      self.assertEqual(match_seats([origin_of(seats[i]) for i in order], seats), order)
    with self.assertRaisesRegex(ValueError, "2 seats but CREW 3"):
      match_seats([(0, 0, 0), (1, 0, 0)], seats)

  def test_the_pilot_is_dressed_by_their_skin(self):
    self.assertEqual(read_skin("h_head,players/pilot/default\n U_Body , players/pilot/default \n\nl_legs,\nbad\n"),
                     {"h_head": "players/pilot/default", "u_body": "players/pilot/default"})
    with tempfile.TemporaryDirectory() as tmp:
      first, second = Path(tmp) / "first", Path(tmp) / "second"
      (first / "players" / "pilot").mkdir(parents=True)
      (second / "players" / "pilot").mkdir(parents=True)
      (first / "players" / "pilot" / "default.mat").write_text("{\n\t// its texture\n\tdiffusemap players/pilot/coat\n}\n")
      (second / "players" / "pilot" / "coat.jpg").write_bytes(b"")
      (second / "players" / "pilot" / "plain.png").write_bytes(b"")
      self.assertEqual(material_image("players/pilot/default", [first, second]), second / "players" / "pilot" / "coat.jpg")
      self.assertEqual(material_image("players/pilot/plain", [first, second]), second / "players" / "pilot" / "plain.png")
      self.assertIsNone(material_image("players/pilot/none", [first, second]))

  def test_a_crewman_sits_or_stands_and_works_the_nearest_gun(self):
    a = Aircraft("one", seats=[(1, 0, 0), (-1, 0, 0.2), (3, 0, 0)], stances=["seated", "standing", "seated"],
                 mounts=[(-1.2, 0, 1)])
    self.assertEqual(crew_poses(a), [("LEGS_IDLECR", "TORSO_STAND1"), ("LEGS_IDLE", "TORSO_STAND2"),
                                     ("LEGS_IDLECR", "TORSO_STAND1")])
    # the pilot works no mount, however near, and a crewman out of reach of one, none
    a = Aircraft("two", seats=[(-1, 0, 0), (-0.5, 0, 0)], stances=["seated", "seated"], mounts=[(-1, 0, 0)])
    self.assertEqual(crew_poses(a), [("LEGS_IDLECR", "TORSO_STAND1"), ("LEGS_IDLECR", "TORSO_STAND2")])
    a = Aircraft("three", seats=[(-1, 0, 0), (2, 0, 0)], stances=["seated", "seated"], mounts=[(-1, 0, 0)])
    self.assertEqual(crew_poses(a), [("LEGS_IDLECR", "TORSO_STAND1"), ("LEGS_IDLECR", "TORSO_STAND1")])

  def test_a_held_gun_rests_where_it_is_stowed(self):
    a = Aircraft("one", seats=[(1, 0, 0), (-1, 0, 0), (3, 0, 0)], mounts=[(-1, 0, 0.8), (3, 0, 0.8)],
                 held=[("gun.obj", None, (100.0, 180.0)), ("gun.obj", None, (0.0, 120.0))])
    self.assertEqual(gunner_seats(a), {1: 0, 2: 1})
    # aft, behind the pilot, else ahead
    self.assertEqual(gunner_rest(a, 1, 0), 180.0)
    self.assertEqual(gunner_rest(a, 2, 1), 0.0)
    a.held[1] = ("gun.obj", None, (30.0, 120.0))
    self.assertEqual(gunner_rest(a, 2, 1), 30.0)

  def test_the_pilot_hangs_on_its_tags(self):
    cfg = "// a comment\n0 10 0 10 // BOTH_DEATH1\n" + "".join(f"{10 + i} 1 0 10\n" for i in range(12)) + \
          "".join(f"{30 + i} 2 1 5\n" for i in range(12))
    animations = read_animations(cfg)
    self.assertEqual(animations["BOTH_DEATH1"], (0, 10))
    self.assertEqual(animations["TORSO_STAND2"], (21, 1))
    # the legs' are numbered after the torso's, from LEGS_WALKCR at 30, where TORSO_GESTURE is at 15
    self.assertEqual(animations["LEGS_WALKCR"], (15, 2))
    self.assertEqual(animations["LEGS_TURN"], (26, 2))
    with self.assertRaisesRegex(ValueError, "holds 3 sequences"):
      read_animations("0 1 0 10\n1 1 0 10\n2 1 0 10\n")
    self.assertEqual(model_scale('{\n  "type" "world" "scale" "0.015625" // the MD3s are 64 times\n}\n'), 0.015625)
    self.assertEqual(model_scale('{ "type" "link" "scale" "2" }'), 1.0)
    # a tag's axes are its columns: x along the first, and so on, from its origin
    tag = ((1, 2, 3), (0, 1, 0), (-1, 0, 0), (0, 0, 1))
    self.assertEqual(tag_point(tag, (1, 0, 0)), (1, 3, 3))
    self.assertEqual(tag_point(tag, (0, 1, 1)), (0, 2, 4))

  def test_real_pilot(self):
    directory = ACES_DATA / "aces" / PILOT_MODEL
    if not (directory / "upper.md3").is_file():
      self.skipTest("aces-data's pilot is not an MD3 here")
    figure = Figure(directory, read_skin((directory / f"{PILOT_SKIN}.skin").read_text()))
    self.assertTrue(figure.materials)
    for legs, torso in (("LEGS_IDLECR", "TORSO_STAND1"), ("LEGS_IDLE", "TORSO_STAND2")):
      with self.subTest(legs=legs, torso=torso):
        verts, texcoords, faces = figure.mesh(legs, torso)
        self.assertEqual(set(faces), set(figure.materials))
        self.assertTrue(all(0 <= i < len(verts) for tris in faces.values() for tri in tris for i, _ in tri))
    # in metres from the seat: he sits with his eyes some 0.8 m above it; standing, his soles are on a
    # floor 0.5 m below it, and he is the figure's own height, 1.6 m in his boots and helmet
    seated = max(v[2] for v in figure.mesh("LEGS_IDLECR", "TORSO_STAND1")[0])
    heights = [v[2] for v in figure.mesh("LEGS_IDLE", "TORSO_STAND2")[0]]
    floor, standing = min(heights), max(heights)
    self.assertGreater(seated, 0.7)
    self.assertLess(seated, 1.1)
    self.assertAlmostEqual(floor, -0.5, delta=0.05)
    self.assertGreater(standing - floor, 1.5)
    self.assertLess(standing - floor, 1.7)
    self.assertGreater(standing, seated + 0.15)

  def test_real_seats(self):
    roster = real_roster(self)
    for a in roster:
      with self.subTest(aircraft=a.name):
        self.assertGreaterEqual(len(a.seats), 1)
    seats = {a.name: a.seats for a in roster}
    if "fokker-d7f" in seats:
      self.assertEqual(seats["fokker-d7f"], seats["fokker-d7"])


class CrewViewTest(unittest.TestCase):
  """Nudging and saving in the viewer, without a window: an AircraftView made without its models."""

  def make(self, root, name="gotha-g5"):
    seats = read_crew_table(PILOTS)["gotha-g5"]
    directory = root / "target" / "aces" / "models" / "aircraft" / name
    directory.mkdir(parents=True)
    (root / "scripts" / "aces").mkdir(parents=True)
    (root / "scripts" / "aces" / "pilots.py").write_text(PILOTS)
    # CREW's seat 1 is the pilot's: it is first in aircraft.json, and the others follow in CREW's order
    origins = [origin_of(seats[1]), origin_of(seats[0]), origin_of(seats[2])]
    (directory / "aircraft.json").write_text(seats_json(origins))
    view = AircraftView.__new__(AircraftView)
    view.directory, view.eye, view.saved_eye, view.selected = directory, (1.0, 0.0, 0.5), (1.0, 0.0, 0.5), None
    view.aircraft = Aircraft(name, seats=list(origins), path=directory / "aircraft.json")
    view.seats, view.saved_seats, view.pilot, view.parts = list(origins), list(origins), None, []
    return view, directory

  def test_nudging_selects_seats_then_the_eye(self):
    with tempfile.TemporaryDirectory() as tmp:
      view, _ = self.make(Path(tmp))
      view.nudge(0.1, 0, 0)
      self.assertEqual(view.eye, (1.1, 0.0, 0.5))
      self.assertEqual([view.select_next() for _ in range(4)], [0, 1, 2, None])
      view.selected = 1
      before = list(view.seats)
      view.nudge(0.0, 0.0, 0.1)
      self.assertEqual(view.eye, (1.1, 0.0, 0.5))
      self.assertEqual(view.shift(1), (0.0, 0.0, 0.1))
      self.assertTrue(view.crew_unsaved())
      self.assertEqual([k for k, (a, b) in enumerate(zip(before, view.seats)) if a != b], [1])
      self.assertIn("seat 2/3 (crew) +0.000 +0.000 +0.100", aircraftfu.label(view, False))
      view.reset()
      self.assertEqual(view.seats, before)
      self.assertFalse(view.crew_unsaved())

  def test_saving_rewrites_the_seat_and_its_crew_entry(self):
    with tempfile.TemporaryDirectory() as tmp:
      view, directory = self.make(Path(tmp))
      before = (directory / "aircraft.json").read_text()
      view.selected = 2  # aircraft.json's third seat, which is CREW's seat 2
      view.nudge(0.1, 0.0, 0.0)
      view.nudge(0.0, 0.0, -0.05)
      self.assertIn("CREW", view.save_crew())
      self.assertFalse(view.crew_unsaved())
      # aircraft.json's seat is where the viewer has it, and nothing else of the file changed
      after = (directory / "aircraft.json").read_text()
      self.assertEqual(parse_seats(read_json(directory / "aircraft.json")), view.seats)
      self.assertEqual(after, set_seat_origin(before, 2, view.seats[2]))
      self.assertEqual(view.aircraft.seats, view.seats)
      # CREW's seat 2 moved 0.1 forward and 0.05 down; the others stayed
      table = read_crew_table((Path(tmp) / "scripts" / "aces" / "pilots.py").read_text())["gotha-g5"]
      original = read_crew_table(PILOTS)["gotha-g5"]
      self.assertEqual(table[:2], original[:2])
      self.assertEqual(table[2], (-1.75, 0.0, 0.2))
      # nothing is left to save
      self.assertEqual(view.save_crew(), "")

  def test_saving_the_pilot_moves_crews_pilot(self):
    with tempfile.TemporaryDirectory() as tmp:
      view, directory = self.make(Path(tmp))
      view.selected = 0  # the pilot's, CREW's seat 1
      view.nudge(0.0, 0.01, 0.0)
      self.assertIn("CREW", view.save_crew())
      table = read_crew_table((Path(tmp) / "scripts" / "aces" / "pilots.py").read_text())["gotha-g5"]
      self.assertEqual(table[1], (-5.42, -0.01, 0.25))

  def test_saving_a_seat_that_pilots_py_does_not_place(self):
    with tempfile.TemporaryDirectory() as tmp:
      view, directory = self.make(Path(tmp), "fokker-d7")
      view.selected = 0
      view.nudge(0.01, 0.0, 0.0)
      self.assertIn("no entry for fokker-d7", view.save_crew())
      self.assertEqual(parse_seats(read_json(directory / "aircraft.json")), view.seats)
      self.assertEqual((Path(tmp) / "scripts" / "aces" / "pilots.py").read_text(), PILOTS)

  def test_saving_nothing_where_crew_does_not_fit(self):
    with tempfile.TemporaryDirectory() as tmp:
      view, directory = self.make(Path(tmp), "albatros-b2")  # two seats in CREW, three here
      before = (directory / "aircraft.json").read_text()
      view.selected = 1
      view.nudge(0.01, 0.0, 0.0)
      self.assertIn("Did not save", view.save_crew())
      self.assertEqual((directory / "aircraft.json").read_text(), before)
      self.assertTrue(view.crew_unsaved())


if __name__ == "__main__":
  unittest.main()
