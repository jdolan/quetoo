import re
import shutil
import tempfile
import unittest
from pathlib import Path

import aces_lines as lines
import aces_traffic as traffic

VEHICLES = {
    'jinty': '{"length": 9.6, "speed": 12, "served": [1914, 1918]}',
    'closed-rail-car': '// a van\n{"length": 6.2, "speed": 8, "served": [1914, 1918]}',
    'liberty-truck': '{"length": 6.2, "speed": 6, "served": [1914, 1918]}',
    'german-lorry': '{"length": 5.8, "speed": 6, "served": [1914, 1918]}',
}


def corner(name, target, x, y, z=0, net='road'):
    return {'classname': 'path_corner', 'targetname': name, 'target': target, 'origin': f'{x} {y} {z}', 'net': net}


def chain(prefix, count, net='road', x0=0, y=0, step=100):
    return [corner(f'{prefix}{i}', f'{prefix}{i + 1}' if i < count else '', x0 + i * step, y, 0, net) for i in range(1, count + 1)]


def aerodrome(team, name, x, y, ground=True):
    a = {'classname': f'func_aerodrome_team{team}', 'targetname': name, 'name': name.title(), 'origin': f'{x} {y} 10'}
    if ground:
        a['mins'] = '-300 -100 0'
    return a


class Fixture(unittest.TestCase):

    def data(self, rails=None):
        """A game directory with the vehicle types and a map `m` that has `rails` for its `_rails.ent`, if given."""
        root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, root)
        for name, text in VEHICLES.items():
            (root / 'models' / 'vehicles' / name).mkdir(parents=True)
            (root / 'models' / 'vehicles' / name / 'vehicle.json').write_text(text)
        (root / 'scenarios' / 'm').mkdir(parents=True)
        if rails:
            (root / 'scenarios' / 'm' / '_rails.ent').write_text(rails)
        return root


HEADER = ('// m\'s railways\n//\n//   west         team 1    8.3 km   206 corners  worst grade 3.9%\n'
          '//   east         team 2    6.5 km   148 corners  worst grade 4.1%\n\n')


class RailLinesTest(Fixture):

    def test_the_rows_of_the_header_name_each_line_and_its_team(self):
        data = self.data(HEADER)
        self.assertEqual(traffic.rail_lines(data / 'scenarios' / 'm'), [('west', 1), ('east', 2)])

    def test_a_map_with_no_rails_has_no_lines(self):
        self.assertEqual(traffic.rail_lines(self.data() / 'scenarios' / 'm'), [])

    def test_a_line_runs_from_its_first_corner_to_its_last(self):
        net = lines.Net(chain('west', 12, net='rail') + chain('westx', 3, net='rail', y=900))
        self.assertEqual(traffic.line_ends(net, 'west'), ['west1', 'west12'])
        self.assertEqual(traffic.line_ends(net, 'nowhere'), [])


class TrainsTest(Fixture):

    def net(self):
        # the west line along y 0, 3 km long and a corner each 100 m, the east along y 2000
        return lines.Net(chain('west', 31, net='rail') + chain('east', 31, net='rail', y=2000))

    def test_a_train_starts_at_the_end_that_is_farther_from_the_enemys_fields_and_runs_for_them(self):
        data = self.data(HEADER)
        fields = [aerodrome(1, 'home', 100, 100), aerodrome(2, 'foe', 3100, 100)]
        notes = []
        out = traffic.trains(self.net(), fields, data / 'scenarios' / 'm', lines.consist_length(data, traffic.CONSIST), notes)

        # team 1's west line: its rear is the west end, which is farther from the enemy's field at its east
        self.assertEqual(notes, [])
        self.assertIn('"classname" "func_train_team1"', out[0])
        self.assertIn('"target" "west2"', out[0])
        self.assertIn('"consist" "jinty closed-rail-car closed-rail-car"', out[0])

        # it stands the train's length in from the end, on the first leg, facing east
        x = float(re.search(r'"origin" "(-?[\d.]+)', out[0]).group(1))
        self.assertAlmostEqual(x, 100.0 + lines.consist_length(data, traffic.CONSIST) + 1.0, places=1)
        self.assertIn('"angle" "0"', out[0])

        # the east line is team 2's: its enemy's field is at the west, so that it starts at its east end, and runs west
        self.assertIn('"classname" "func_train_team2"', out[1])
        self.assertIn('"target" "east30"', out[1])
        self.assertIn('"angle" "180"', out[1])

    def test_a_line_with_no_enemy_field_starts_at_its_first_end(self):
        data = self.data(HEADER)
        notes = []
        out = traffic.trains(self.net(), [aerodrome(1, 'home', 100, 100)], data / 'scenarios' / 'm', 18.8, notes)
        self.assertIn('"target" "west2"', out[0])

    def test_a_line_whose_first_leg_is_too_short_says_so_and_has_no_train(self):
        data = self.data(HEADER)
        net = lines.Net(chain('west', 31, net='rail', step=5) + chain('east', 31, net='rail', y=2000, step=5))
        notes = []
        out = traffic.trains(net, [], data / 'scenarios' / 'm', 18.8, notes)
        self.assertEqual(out, [])
        self.assertEqual(len(notes), 2)
        self.assertIn('no train on the west line', notes[0])


class ConvoysTest(Fixture):

    def test_each_team_has_two_convoys_from_the_fields_that_are_farthest_apart_each_of_its_own_lorries(self):
        # a road 6 km long along y 0, with a field of each team at each of its corners, 1, 3 and 5 km along: three of team 1's
        net = lines.Net(chain('r', 61, step=100))
        fields = [aerodrome(1, 'a', 100, 50), aerodrome(1, 'b', 3000, 50), aerodrome(1, 'c', 5900, 50),
                  aerodrome(2, 'd', 3100, 50), aerodrome(2, 'e', 3200, 50)]
        notes = []
        out = traffic.convoys(net, fields, notes)

        team1 = [c for c in out if 'func_vehicle_team1' in c]
        team2 = [c for c in out if 'func_vehicle_team2' in c]
        self.assertEqual(notes, [])
        self.assertEqual(len(team1), 2)
        self.assertEqual(len(team2), 2)

        # the first field and the one farthest from it, which is c and not b
        self.assertIn('the convoy from A', team1[0])
        self.assertIn('the convoy from C', team1[1])
        self.assertIn('the convoy from D', team2[0])
        self.assertIn('the convoy from E', team2[1])

        # three lorries of the team's type, in a line along the road, the first farthest on, in one group
        self.assertEqual(team1[0].count('"vehicle" "liberty-truck"'), traffic.LORRIES)
        self.assertEqual(team2[0].count('"vehicle" "german-lorry"'), traffic.LORRIES)
        self.assertEqual(len(set(re.findall(r'"group" "([^"]+)"', team1[0]))), 1)
        self.assertNotEqual(re.findall(r'"group" "([^"]+)"', team1[0])[0], re.findall(r'"group" "([^"]+)"', team1[1])[0])

        xs = [float(m) for m in re.findall(r'"origin" "(-?[\d.]+)', team1[0])]
        self.assertEqual(len(xs), traffic.LORRIES)
        self.assertAlmostEqual(xs[0] - xs[1], traffic.SPACING, places=1)
        self.assertAlmostEqual(xs[1] - xs[2], traffic.SPACING, places=1)

        # facing and driving on, the way that the head is ahead
        self.assertIn('"angle" "0"', team1[0])

    def test_a_field_with_no_road_near_is_said_so_and_an_air_start_is_not_one(self):
        net = lines.Net(chain('r', 11))
        notes = []
        out = traffic.convoys(net, [aerodrome(1, 'far', 9000, 9000), aerodrome(2, 'air', 50, 50, ground=False)], notes)
        self.assertEqual(out, [])
        self.assertEqual(len(notes), 1)
        self.assertIn('no convoy from Far', notes[0])

    def test_a_road_with_no_leg_long_enough_for_a_convoy_is_said_so(self):
        net = lines.Net(chain('r', 61, step=10))
        notes = []
        out = traffic.convoys(net, [aerodrome(1, 'a', 100, 50)], notes)
        self.assertEqual(out, [])
        self.assertIn('no leg of', notes[0])


class MatchesTest(Fixture):

    PART = ('// header\n// two lines\n\n'
            '// a train\n{\n\t"classname" "func_train_team1"\n\t"consist" "jinty closed-rail-car closed-rail-car"\n\t"target" "a2"\n}\n\n'
            '// a convoy\n{\n\t"classname" "func_vehicle_team1"\n\t"vehicle" "liberty-truck"\n\t"target" "a2"\n}\n'
            '{\n\t"classname" "func_vehicle_team2"\n\t"vehicle" "german-lorry"\n\t"target" "a2"\n}\n')

    def test_a_match_is_by_its_name_alone(self):
        self.assertTrue(traffic.is_match('multiplayer-summer-1915.ent'))
        self.assertTrue(traffic.is_match('my-own-match.ent'))
        for name in ('_traffic.ent', 'sortie-template.ent', 'campaign-britain-1916-07-01.ent', 'notes.txt'):
            self.assertFalse(traffic.is_match(name), name)

    def test_every_match_and_the_template_hold_the_same_block_whatever_its_year(self):
        data = self.data()
        folder = data / 'scenarios' / 'm'
        names = ('multiplayer-summer-1915.ent', 'multiplayer-winter-1916.ent', 'multiplayer-autumn-1917.ent', 'multiplayer-night-1918.ent',
                 'sortie-template.ent')
        for name in names:
            (folder / name).write_text('{\n\t"classname" "worldspawn"\n}\n')

        traffic.put(data, 'm', self.PART)

        blocks = {(folder / name).read_text().split(traffic.BEGIN, 1)[1] for name in names}
        self.assertEqual(len(blocks), 1)
        block = blocks.pop()
        self.assertIn('liberty-truck', block)
        self.assertIn('german-lorry', block)
        self.assertIn('consist', block)
        self.assertIn('a convoy\n{\n\t"classname" "func_vehicle_team1"', block)

    def test_the_part_goes_into_each_match_once_and_in_place_each_time_and_into_no_mission(self):
        data = self.data()
        folder = data / 'scenarios' / 'm'
        for name in ('multiplayer-summer-1915.ent', 'multiplayer-autumn-1917.ent', 'sortie-template.ent', 'campaign-britain-1916-07-01.ent',
                     '_roads.ent'):
            (folder / name).write_text('{\n\t"classname" "worldspawn"\n}\n')

        self.assertEqual(traffic.put(data, 'm', self.PART), 2)
        self.assertEqual(traffic.put(data, 'm', self.PART), 2)

        for name, count in (('multiplayer-summer-1915.ent', 3), ('multiplayer-autumn-1917.ent', 3), ('sortie-template.ent', 3)):
            text = (folder / name).read_text()
            self.assertEqual(text.count(traffic.BEGIN), 1, name)
            self.assertEqual(text.count(traffic.END), 1, name)
            self.assertEqual(text.count('"classname" "func_'), count, name)
            self.assertTrue(text.startswith('{\n\t"classname" "worldspawn"\n}\n'), name)

        for name in ('campaign-britain-1916-07-01.ent', '_roads.ent'):
            self.assertNotIn('func_', (folder / name).read_text(), name)

        self.assertTrue((folder / '_traffic.ent').read_text().startswith('// header'))

    def test_a_new_part_replaces_the_old_text_between_the_marks(self):
        data = self.data()
        folder = data / 'scenarios' / 'm'
        (folder / 'multiplayer-summer-1915.ent').write_text('{\n\t"classname" "worldspawn"\n}\n')

        traffic.put(data, 'm', self.PART)
        traffic.put(data, 'm', self.PART.replace('german-lorry', 'jinty'))
        text = (folder / 'multiplayer-summer-1915.ent').read_text()
        self.assertNotIn('german-lorry', text)
        self.assertEqual(text.count(traffic.BEGIN), 1)


    def test_a_part_that_is_taken_out_leaves_each_match_as_it_was_and_the_part_file_gone(self):
        data = self.data()
        folder = data / 'scenarios' / 'm'
        original = '{\n\t"classname" "worldspawn"\n}\n'
        for name in ('multiplayer-summer-1915.ent', 'sortie-template.ent'):
            (folder / name).write_text(original)
        traffic.put(data, 'm', self.PART)
        self.assertEqual(traffic.take_out(data, 'm'), 3)
        for name in ('multiplayer-summer-1915.ent', 'sortie-template.ent'):
            self.assertEqual((folder / name).read_text(), original)
        self.assertFalse((folder / '_traffic.ent').exists())
        self.assertEqual(traffic.take_out(data, 'm'), 0, "nothing left to take out")


class MakeTest(Fixture):

    def test_a_map_with_neither_rails_nor_roads_has_no_part(self):
        data = self.data()
        (data / 'scenarios' / 'm' / '_aerodromes.ent').write_text('')
        self.assertEqual(traffic.make(data, 'm', []), '')


if __name__ == '__main__':
    unittest.main()
