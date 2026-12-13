import shutil
import tempfile
import unittest
from pathlib import Path

import aircraftfu
from aircraftfu import (BG_FLIGHT, eye_origin, glob_match, gun_convergence, gun_direction, gun_target, internal_faces,
                        is_internal_face, parse_aircraft_table, select_aircraft, set_eye_origin, visible_faces)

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
    self.assertEqual([a.name for a in select_aircraft(table, ["cam*"])], ["camel"])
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
    self.assertTrue(is_internal_face(["panel"], "aircraft/albatros/panel"))
    self.assertFalse(is_internal_face(["albatros*"], "aircraft/albatros/panel"))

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


if __name__ == "__main__":
  unittest.main()
