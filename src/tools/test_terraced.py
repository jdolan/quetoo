import unittest

import terracefu
import terraced


class DesignTest(unittest.TestCase):

  def test_numbers_round_trip(self):
    seen = set()
    for houses in range(terraced.HOUSES[0], terraced.HOUSES[1] + 1):
      for storeys in terraced.STOREYS:
        for roof in terraced.ROOFS:
          for variant in range(terraced.VARIANTS):
            number = terraced.design(houses, storeys, roof, variant)
            self.assertEqual(terraced.parts(number), (houses, storeys, roof, variant))
            seen.add(number)
    self.assertEqual(seen, set(range(terraced.COUNT)))

  def test_shell_stands_on_its_plinth(self):
    faces = terraced.shell(terraced.design(3, 2, "tile", 0))
    low = min(p[2] for corners, _, _ in faces for p in corners)
    self.assertAlmostEqual(low, -terracefu.SKIRT)


if __name__ == "__main__":
  unittest.main()
