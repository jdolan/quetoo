import math
import shutil
import tempfile
import unittest
from pathlib import Path

import aircraftfu
from aircraftfu import (BG_FLIGHT, DATA, DRIVERS, eye_origin, gl_matrix, glob_match, gun_convergence, gun_direction,
                        gun_target, internal_faces, is_internal_face, parse_aircraft_table, parse_deflections,
                        parse_parts, part_degrees, part_pose, select_aircraft, set_eye_origin, visible_faces)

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

TABLE = '''static PMoveAircraft aircraft[] = {
  {
    .name = "one",
    .propellers = { { "propeller", { { 2.f, 0.f, .1f } }, -1.f } },
    .numPropellers = 1,
    .guns = { { { 2.f, -.1f, .4f } }, { { 2.f, .1f, .4f } } },
    .numGuns = %d,
    .hitBoxes = { { { { 0.f, -1.f, -1.f } }, { { 1.f, 1.f, 1.f } } } },
    .numHitBoxes = 1,
  },
};
'''


class TableTest(unittest.TestCase):
  def test_real_table(self):
    table = parse_aircraft_table(BG_FLIGHT.read_text())
    self.assertGreaterEqual(len(table), 15)
    for a in table:
      self.assertTrue(a.propellers, a.name)
      self.assertTrue(a.hit_boxes, a.name)

  def test_fields(self):
    (a,) = parse_aircraft_table(TABLE % 2)
    self.assertEqual(a.propellers, [("propeller", (2.0, 0.0, 0.1), -1.0)])
    self.assertEqual(a.guns, [(2.0, -0.1, 0.4), (2.0, 0.1, 0.4)])
    self.assertEqual(a.hit_boxes, [((0.0, -1.0, -1.0), (1.0, 1.0, 1.0))])

  def test_count_disagreement(self):
    with self.assertRaisesRegex(ValueError, r"one: 2 guns parsed but \.numGuns = 3"):
      parse_aircraft_table(TABLE % 3)

  def test_malformed(self):
    with self.assertRaisesRegex(ValueError, "no `static PMoveAircraft"):
      parse_aircraft_table("int x;")
    with self.assertRaisesRegex(ValueError, "no aircraft"):
      parse_aircraft_table("static PMoveAircraft aircraft[] = { };")
    with self.assertRaisesRegex(ValueError, "no .numGuns"):
      parse_aircraft_table((TABLE % 2).replace(".numGuns = 2,", ""))
    with self.assertRaisesRegex(ValueError, "unbalanced"):
      parse_aircraft_table("static PMoveAircraft aircraft[] = { {")
    with self.assertRaisesRegex(ValueError, "0 guns parsed"):
      parse_aircraft_table((TABLE % 2).replace("{ { 2.f, -.1f, .4f } }", "{ { 2.f, -.1f, ZED } }")
                           .replace("{ { 2.f, .1f, .4f } }", "{ { 2.f, .1f, ZED } }"))

  def test_select(self):
    table = parse_aircraft_table(BG_FLIGHT.read_text())
    self.assertEqual([a.name for a in select_aircraft(table, ["sopwith-c*"])], ["sopwith-camel"])
    with self.assertRaisesRegex(SystemExit, "no aircraft matches"):
      select_aircraft(table, ["nonesuch"])

  def test_guns_converge_on_the_nose(self):
    convergence = gun_convergence()
    self.assertEqual(convergence, 100.0)
    for a in parse_aircraft_table(BG_FLIGHT.read_text()):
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
    configs = list((aircraftfu.DATA / "aces" / "models" / "aircraft").glob("*/model.cfg"))
    if not configs:
      self.skipTest("quetoo-data is not beside this repository")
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


PARTS = '''// the SPAD's surfaces, and a part nested in another, as acparts.py writes them
{
"part" "rudder"
"model" "rudder.obj"
"driver" "rudder"
"pivot" "-2.4206 0 0.6311"
"axis" "0 0 1"
"table" "-1 -15 1 15"
}
{
"part" "elevator"
"model" "elevator.obj"
"driver" "elevator"
"pivot" "-2.3156 0 0.5031"
"axis" "0 1 0"
"table" "-1 -15 1 15"
}
{
"part" "aileron-left"
"model" "aileron-left.obj"
"driver" "aileron"
"pivot" "1.3044 2.965 0.9091"
"axis" "0 1 0"
"table" "-0.75 15 0 0 0.75 -15"
}
{
"part" "aileron-right"
"model" "aileron-right.obj"
"driver" "aileron"
"pivot" "1.3044 -2.965 0.9091"
"axis" "0 1 0"
"table" "-0.75 -15 0 0 0.75 15"
}
{
"part" "warp"
"driver" "aileron"
"pivot" "0 0 0"
"axis" "1 0 0"
"table" "-1 -1 1 1"
}
{
"part" "warp-tip"
"model" "warp-tip.obj"
"driver" "aileron"
"pivot" "0 3 0"
"axis" "0 0 2"
"table" "-1 -2 1 2"
"parent" "warp"
}
'''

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
    self.assertEqual(parse_parts(""), [])

  def test_parse_refuses(self):
    one = '{ "part" "a" "driver" "rudder" "pivot" "0 0 0" "axis" "0 0 1" "table" "-1 -1 1 1" %s }'
    self.assertEqual(len(parse_parts(one % "")), 1)
    self.assertFalse(parse_parts(one % "")[0].fixed)
    self.assertTrue(parse_parts(one % '"fixed" "1"')[0].fixed)
    for bad in ('{ "part" "a" "driver" "flaps" "pivot" "0 0 0" "axis" "0 0 1" "table" "-1 -1 1 1" }',
                one % '"pivot" "0 0"', one % '"axis" "0 0 0"', one % '"table" "-1 -1 1"', one % '"table" "1 -1 -1 1"',
                one % '"parent" "b"', one % '"color" "red"', one % '"fixed" "yes"', one[:-2],
                '{ "part" "a" "driver" "rudder" "pivot" "0 0 0" "axis" "0 0 1" }',
                (one % "") + (one % ""),  # a name twice
                "part"):
      with self.subTest(bad=bad):
        with self.assertRaisesRegex(ValueError, "^line "):
          parse_parts(bad)

  def test_wheels(self):
    wheels = '{ "part" "wheels" "model" "wheels.obj" "driver" "wheels" "pivot" "1.97 0 -1.125" "axis" "0 1 0" "radius" "0.3544" %s }'
    part = parse_parts(wheels % "")[0]
    self.assertEqual((part.driver, part.radius, part.table, part.model), ("wheels", 0.3544, [], "wheels.obj"))
    self.assertEqual(part.axis, (0.0, 1.0, 0.0))
    # they stand still, as the propellers do, whatever the controls are
    axes, t = part_pose(parse_parts(wheels % ""), 0, dict(elevator=1.0, aileron=-1.0, rudder=0.5))
    self.assertEqual(axes, [(1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)])
    self.assertEqual(t, (0.0, 0.0, 0.0))
    for bad in (wheels % '"table" "-1 -1 1 1"', wheels.replace('"radius" "0.3544"', ""), wheels % '"radius" "0"',
                wheels % '"radius" "30"', wheels % '"radius" "big"', wheels.replace('"0 1 0"', '"0 -1 0"'),
                '{ "part" "a" "driver" "rudder" "pivot" "0 0 0" "axis" "0 0 1" "table" "-1 -1 1 1" "radius" ".3" }'):
      with self.subTest(bad=bad):
        with self.assertRaisesRegex(ValueError, "^line "):
          parse_parts(bad)

  def test_real_parts_configs(self):
    # the data's, where this is run beside it
    found = list((DATA / "aces" / "models" / "aircraft").glob("*/parts.cfg"))
    for path in found:
      with self.subTest(path=path.parent.name):
        for part in parse_parts(path.read_text()):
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
      saved_eye, eye, parts = None, (0.0, 0.0, 0.0), [1]
      class aircraft:
        name = "spad-s7"
    self.assertIn("ele +1.00", aircraftfu.label(View, False, dict(NEUTRAL, elevator=1.0)))
    View.parts = []
    self.assertNotIn("ele", aircraftfu.label(View, False, dict(NEUTRAL, elevator=1.0)))


if __name__ == "__main__":
  unittest.main()
