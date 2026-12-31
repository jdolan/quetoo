import math
import shutil
import tempfile
import unittest
from pathlib import Path

import aces_lines as lines


def corner(name, target, x, y, z=0, net='road'):
    return {'classname': 'path_corner', 'targetname': name, 'target': target, 'origin': f'{x} {y} {z}', 'net': net}


def chain(prefix, count, net='road', x0=0, y=0, step=100):
    return [corner(f'{prefix}{i}', f'{prefix}{i + 1}' if i < count else '', x0 + i * step, y, 0, net) for i in range(1, count + 1)]


def sample(t, n, state='drive', a='r2', b='r3', kind='lorry', head=-1, pos=(0, 0, 0), speed=6.0, dz=0.0, rz=0.0):
    return dict(t=t, n=n, type=kind, head=head, pos=pos, speed=speed, state=state, a=a, b=b, dz=dz, rz=rz)


class NetTest(unittest.TestCase):

    def test_corners_of_one_name_are_one_place_and_links_run_both_ways(self):
        net = lines.Net(chain('r', 4) + [corner('r2', 'x1', 100, 0), corner('x1', '', 100, 100)])
        self.assertEqual(net.degree('r1'), 1)
        self.assertEqual(net.degree('r2'), 3)
        self.assertEqual(net.at['r2'], (200.0, 0.0, 0.0))
        self.assertIn('r1', net.links['r2'])

    def test_the_road_between_two_corners_is_the_shortest_within_the_limit(self):
        net = lines.Net(chain('r', 6, step=10))
        self.assertEqual(sorted(net.between('r1', 'r4', 40)), [('r1', 'r2'), ('r2', 'r3'), ('r3', 'r4')])
        self.assertEqual(net.between('r1', 'r4', 25), [])
        self.assertEqual(net.between('r2', 'r2', 25), [])

    def test_pieces_are_of_one_kind_of_net(self):
        net = lines.Net(chain('r', 4) + chain('t', 3, net='rail', y=500))
        self.assertEqual(sorted(len(p) for p in net.pieces('road')), [4])
        self.assertEqual(sorted(len(p) for p in net.pieces('rail')), [3])

    def test_a_gap_makes_two_pieces(self):
        corners = [c for c in chain('r', 6) if c['targetname'] != 'r3']
        self.assertEqual(len(lines.Net(corners).pieces('road')), 2)


class TurnTest(unittest.TestCase):

    def net(self, *points):
        """A road through the points, as (x, y), named p1, p2 and on, and linked in order."""
        return lines.Net([corner(f'p{i + 1}', f'p{i + 2}' if i + 1 < len(points) else '', x, y, 0) for i, (x, y) in enumerate(points)])

    def test_a_straight_road_and_a_right_angle_are_no_fault(self):
        self.assertEqual(self.net((0, 0), (100, 0), (200, 0)).turns(), [])
        self.assertEqual(self.net((0, 0), (100, 0), (100, 100)).turns(), [])

    def test_a_road_that_goes_back_the_way_it_came_is_a_fault_with_its_short_leg(self):
        found = self.net((0, 0), (100, 0), (91, 3)).turns()
        self.assertEqual([f[0] for f in found], ['p2'])
        name, turn, legs = found[0]
        self.assertGreater(turn, 160)
        self.assertEqual([(round(length), n) for length, n in legs], [(9, 'p3'), (100, 'p1')])

    def test_a_turn_is_a_fault_over_110_degrees_and_not_at_or_under(self):
        # 100 degrees of turn, then 120
        self.assertEqual(self.net((0, 0), (100, 0), (100 + 100 * math.cos(math.radians(100)), 100 * math.sin(math.radians(100)))).turns(), [])
        self.assertEqual(len(self.net((0, 0), (100, 0), (100 + 100 * math.cos(math.radians(120)), 100 * math.sin(math.radians(120)))).turns()), 1)

    def test_a_junction_is_not_checked_and_nor_is_a_dead_end(self):
        junction = lines.Net([corner('a', 'b', 0, 0, 0), corner('b', '', 100, 0, 0), corner('c', 'b', 95, 5, 0), corner('d', 'b', 100, 100, 0)])
        self.assertEqual(junction.turns(), [])

    def test_a_copy_of_a_corner_at_the_same_place_is_not_a_neighbour(self):
        net = lines.Net([corner('a', 'b', 0, 0, 0), corner('b', 'c', 100, 0, 0), corner('c', 'd', 100, 0.05, 0), corner('d', '', 200, 0, 0)])
        self.assertEqual(net.turns(), [])

    def test_the_report_names_it_with_no_game_log(self):
        net = self.net((0, 0), (100, 0), (91, 3))
        text, problems = lines.report(net, [], 'test', [])
        self.assertEqual([p[1] for p in problems if p[1] == 'doubleback'], ['doubleback'])
        self.assertIn('p2 turns the road back', text)
        self.assertIn('the short leg is 9 m', text)


class MinutesTest(unittest.TestCase):

    def line(self, metres):
        """A rail line of two corners, `metres` long."""
        return lines.Net([{'targetname': 'a', 'target': 'b', 'net': 'rail', 'origin': '0 0 0'},
                          {'targetname': 'b', 'net': 'rail', 'origin': f'{metres} 0 0'}])

    def test_a_short_line_runs_the_least(self):
        self.assertEqual(lines.game_minutes(self.line(5000)), lines.MIN_MINUTES)
        self.assertEqual(lines.game_minutes(lines.Net([])), lines.MIN_MINUTES)

    def test_a_long_line_runs_for_the_train_to_drive_it_with_some_to_spare(self):
        metres = 21600
        minutes = lines.game_minutes(self.line(metres))
        self.assertGreater(minutes, metres / lines.TRAIN_PACE / 60)
        self.assertGreaterEqual(minutes / (metres / lines.TRAIN_PACE / 60), 1.2)
        self.assertEqual(minutes, 57)

    def test_the_longest_line_sets_it(self):
        net = lines.Net([{'targetname': 'a', 'target': 'b', 'net': 'rail', 'origin': '0 0 0'},
                         {'targetname': 'b', 'net': 'rail', 'origin': '5000 0 0'},
                         {'targetname': 'c', 'target': 'd', 'net': 'rail', 'origin': '0 900 0'},
                         {'targetname': 'd', 'net': 'rail', 'origin': '30000 900 0'}])
        self.assertEqual(lines.game_minutes(net), 79)


class TrainStartTest(unittest.TestCase):

    def data(self, vehicles):
        """A game directory with the vehicle.json of each of `vehicles`, a name and what its file holds."""
        root = Path(tempfile.mkdtemp())
        for name, text in vehicles.items():
            (root / 'models' / 'vehicles' / name).mkdir(parents=True)
            (root / 'models' / 'vehicles' / name / 'vehicle.json').write_text(text)
        self.addCleanup(shutil.rmtree, root)
        return root

    def line(self, *lengths, y=0.0):
        """A rail line along x of legs of the lengths, named a0, a1 ..."""
        corners, x = [], 0.0
        for i, length in enumerate(lengths + (0,)):
            c = {'targetname': f'a{i}', 'net': 'rail', 'origin': f'{x} {y} 0'}
            if i < len(lengths):
                c['target'] = f'a{i + 1}'
            corners.append(c)
            x += length
        return corners

    def test_the_cars_reach_behind_the_first_is_half_its_length_and_the_length_and_gap_of_each_after_it(self):
        data = self.data({'jinty': '{"length": 9.6, "speed": 12}', 'closed-rail-car': '// a van\n{"length": 6.2, "speed": 8}'})
        self.assertAlmostEqual(lines.consist_length(data), 9.6 / 2 + 2 * (6.2 + lines.RAIL_GAP))
        self.assertAlmostEqual(lines.consist_length(data, ('closed-rail-car',)), 3.1)

    def test_a_gap_that_the_file_names_is_its_own(self):
        data = self.data({'tug': '{"length": 10, "gap": 2}', 'van': '{"length": 6, "gap": 3}'})
        self.assertAlmostEqual(lines.consist_length(data, ('tug', 'van', 'van')), 5 + 2 * 9)

    def test_a_train_starts_on_the_first_leg_that_is_as_long_as_it(self):
        net = lines.Net(self.line(10, 50, 100))
        point, behind, there = lines.train_start(net, 'a0', 18.8)
        self.assertEqual((behind, there), ('a1', 'a2'))
        self.assertAlmostEqual(point[0], 10 + 19.8)
        # its cars end a metre inside the leg, behind it
        self.assertAlmostEqual(point[0] - 18.8, 10 + 1.0)

    def test_a_first_leg_that_is_long_enough_starts_a_train_there(self):
        net = lines.Net(self.line(60, 60))
        point, behind, there = lines.train_start(net, 'a0', 18.8)
        self.assertEqual((behind, there), ('a0', 'a1'))
        self.assertAlmostEqual(point[0], 19.8)

    def test_a_line_that_has_no_leg_so_long_before_its_first_junction_has_no_start(self):
        corners = self.line(10, 10, 100) + [{'targetname': 'b', 'net': 'rail', 'origin': '10 30 0', 'target': 'a1'}]
        self.assertIsNone(lines.train_start(lines.Net(corners), 'a0', 18.8))
        self.assertIsNone(lines.train_start(lines.Net(self.line(10, 10)), 'a0', 18.8))

    def test_the_train_of_a_plan_stands_in_from_the_end_on_its_leg_and_faces_along_it(self):
        net = lines.Net(self.line(10, 80))
        text, stands = lines.plan(net, [], 0, 1000, 12, 18.8)
        self.assertEqual(len(text), 2)
        self.assertEqual([s[0] for s in stands], ['train', 'train'])
        # the train from a0 stands 19.8 m along the second leg, toward a2; the train from a2 on the same leg, 19.8 m from a2, toward a1
        self.assertIn('"origin" "29.8 0.0 0.0"', text[0])
        self.assertIn('"target" "a2"', text[0])
        self.assertIn('"origin" "70.2 0.0 0.0"', text[1])
        self.assertIn('"target" "a1"', text[1])
        self.assertIn('"angle" "180"', text[1])

    def test_a_plan_with_no_start_puts_the_train_at_the_end_and_says_so(self):
        net = lines.Net(self.line(10, 10))
        text, stands = lines.plan(net, [], 0, 1000, 12, 18.8)
        self.assertEqual(len(text), 2)
        self.assertEqual(sorted(s[0] for s in stands), ['train', 'train', 'train at the end', 'train at the end'])
        self.assertIn('"origin" "0.0 0.0 0.0"', text[0])


class PlanTest(unittest.TestCase):

    def test_a_train_stands_at_each_end_of_a_rail_line_and_lorries_at_each_aerodrome(self):
        net = lines.Net(chain('r', 30) + chain('t', 5, net='rail', y=500))
        aerodromes = [{'classname': 'func_aerodrome_team1', 'targetname': 'field', 'origin': '10 40 0'}]
        text, stands = lines.plan(net, aerodromes, 2, 1000, 12)
        trains = [s for s in stands if s[0] == 'train']
        lorries = [s for s in stands if s[0] == 'lorry']
        self.assertEqual(sorted(s[1] for s in trains), ['t1', 't5'])
        self.assertEqual(len(lorries), 2)
        self.assertEqual(len(text), 4)
        self.assertTrue(all('"target"' in t for t in text))
        self.assertIn('consist', text[0])

    def test_an_aerodrome_that_no_road_reaches_is_said_so(self):
        net = lines.Net(chain('r', 4))
        aerodromes = [{'classname': 'func_aerodrome_team1', 'targetname': 'lost', 'origin': '5000 5000 0'}]
        text, stands = lines.plan(net, aerodromes, 2, 1000, 12)
        self.assertEqual(text, [])
        self.assertEqual(stands[0][:2], ('no road', 'lost'))

    def test_an_air_start_has_no_road_to_want(self):
        net = lines.Net(chain('r', 4))
        aerodromes = [{'classname': 'func_aerodrome_team2', 'targetname': 'g1', 'origin': '5000 5000 3500'}]
        text, stands = lines.plan(net, aerodromes, 2, 1000, 12)
        self.assertEqual(text, [])
        self.assertEqual(stands[0][:2], ('air', 'g1'))

    def test_a_road_with_fewer_corners_than_lorries_gets_a_lorry_at_each_corner_and_no_error(self):
        net = lines.Net(chain('r', 3))
        aerodromes = [{'classname': 'func_aerodrome_team1', 'targetname': 'field', 'origin': '10 40 0'}]
        text, stands = lines.plan(net, aerodromes, 5, 1000, 12)
        lorries = [s for s in stands if s[0] == 'lorry']
        self.assertEqual(sorted(s[2] for s in lorries), ['r1', 'r2', 'r3'])
        self.assertEqual(len(text), 3)

    def test_the_scenario_is_a_worldspawn_and_its_vehicles(self):
        text = lines.scenario('cappy', ['{\n}\n'])
        self.assertIn('"classname" "worldspawn"', text)


class SamplesTest(unittest.TestCase):

    def test_a_logged_line_is_read(self):
        with tempfile.TemporaryDirectory() as folder:
            log = Path(folder) / 'quetoo.log'
            log.write_text('noise\nVEHICLE 500 12 lorry -1 -7962.0 3487.2 501.7 6.00 drive r1 r2 0.1 -2.5\n')
            found = lines.samples(log)
        self.assertEqual(len(found), 1)
        self.assertEqual((found[0]['n'], found[0]['type'], found[0]['state'], found[0]['a'], found[0]['b']), (12, 'lorry', 'drive', 'r1', 'r2'))
        self.assertEqual((found[0]['dz'], found[0]['rz']), (0.1, -2.5))


class AnalyzeTest(unittest.TestCase):

    def setUp(self):
        self.net = lines.Net(chain('r', 8))

    def kinds(self, found):
        problems = lines.analyze(self.net, found)[0]
        return sorted(p[1] for p in problems)

    def test_a_vehicle_that_drives_is_no_problem(self):
        found = [sample(500 * i, 1, pos=(i * 3, 0, 0)) for i in range(30)]
        self.assertEqual(self.kinds(found), [])

    def test_one_that_stands_still_for_three_seconds_is_stopped(self):
        found = [sample(500 * i, 1, state='stopped', speed=0) for i in range(8)]
        self.assertEqual(self.kinds(found), ['stopped'])

    def test_one_that_stands_for_less_is_not(self):
        found = [sample(500 * i, 1, state='stopped', speed=0) for i in range(4)]
        self.assertEqual(self.kinds(found), [])

    def test_one_that_is_held_by_traffic_for_long_is_reported_and_for_a_little_is_not(self):
        self.assertEqual(self.kinds([sample(500 * i, 1, state='held', speed=0) for i in range(80)]), ['held'])
        self.assertEqual(self.kinds([sample(500 * i, 1, state='held', speed=0) for i in range(20)]), [])

    def test_a_car_that_stands_behind_its_engine_is_not_reported_alone(self):
        found = [sample(500 * i, 2, state='stopped', speed=0, kind='closed-rail-car', head=1) for i in range(20)]
        self.assertEqual(self.kinds(found), [])

    def test_a_turn_at_a_dead_end_or_the_front_is_not_a_fault_and_another_is(self):
        self.assertEqual(self.kinds([sample(0, 1, state='turn', a='r8', b='r8')]), [])
        self.assertEqual(self.kinds([sample(0, 1, state='front', a='r4', b='r4')]), [])
        self.assertEqual(self.kinds([sample(0, 1, state='turn', a='r4', b='r4')]), ['turned'])

    def test_a_vehicle_that_ends_mid_road_is_a_fault(self):
        self.assertEqual(self.kinds([sample(0, 1, state='end', a='r4', b='r4')]), ['ended'])
        self.assertEqual(self.kinds([sample(0, 1, state='end', a='r8', b='r8')]), [])

    def test_a_vehicle_that_drives_and_does_not_move_is_stalled(self):
        found = [sample(500 * i, 1, speed=6.0, pos=(10, 0, 0)) for i in range(30)]
        self.assertEqual(self.kinds(found), ['stalled'])

    def test_a_vehicle_off_the_ground_is_reported_once_a_leg(self):
        found = [sample(500 * i, 1, dz=-6.5, pos=(i, 0, 0)) for i in range(5)] + [sample(3000, 1, dz=999.0, a='r3', b='r4')]
        self.assertEqual(self.kinds(found), ['height', 'height'])

    def test_a_road_that_is_far_from_the_ground_is_reported_though_the_vehicle_stood_on_it(self):
        found = [sample(500 * i, 1, rz=7.0, pos=(i, 0, 0)) for i in range(5)]
        self.assertEqual(self.kinds(found), ['road'])
        self.assertEqual(self.kinds([sample(500 * i, 1, rz=5.5, pos=(i, 0, 0)) for i in range(5)]), [])

    def test_a_leg_between_two_samples_is_driven(self):
        found = [sample(0, 1, a='r1', b='r2'), sample(500, 1, a='r3', b='r4', pos=(300, 0, 0))]
        driven = lines.analyze(self.net, found)[1]
        self.assertIn(('r2', 'r3'), driven)

    def test_the_short_legs_of_a_curve_between_two_samples_are_all_driven(self):
        net = lines.Net(chain('c', 12, step=1))
        found = [sample(0, 1, a='c1', b='c2', pos=(1, 0, 0)), sample(500, 1, a='c7', b='c8', pos=(7, 0, 0)),
                 sample(1000, 1, a='c11', b='c12', pos=(11, 0, 0))]
        driven = lines.analyze(net, found)[1]
        self.assertEqual(driven, {tuple(sorted(('c%d' % i, 'c%d' % (i + 1)))) for i in range(1, 12)})

    def test_legs_further_apart_than_a_vehicle_can_have_driven_are_not_driven(self):
        found = [sample(0, 1, a='r1', b='r2', pos=(0, 0, 0)), sample(500, 1, a='r5', b='r6', pos=(3, 0, 0))]
        driven = lines.analyze(self.net, found)[1]
        self.assertNotIn(('r3', 'r4'), driven)

    def test_legs_between_corners_that_vehicles_turned_at_the_front_are_the_front_and_others_are_not(self):
        driven_legs = [('r1', 'r2'), ('r2', 'r3'), ('r6', 'r7'), ('r7', 'r8')]
        found = [sample(500 * i, 1, a=a, b=b, pos=(i * 3, 0, 0)) for i, (a, b) in enumerate(driven_legs)]
        found += [sample(9000, 1, state='front', a='r3', b='r3'), sample(9500, 2, state='front', a='r6', b='r6')]
        text, problems = lines.report(self.net, [], 'test', found)
        self.assertEqual([p[1] for p in problems if p[1] == 'undriven'], [])
        self.assertIn('legs lie between corners where vehicles turned round at the front', text)

        text, problems = lines.report(self.net, [], 'test', found[:4])
        self.assertEqual([p[1] for p in problems if p[1] == 'undriven'], ['undriven'])


class RailTest(unittest.TestCase):
    """A railway of five corners, 100 m apart, along y = 500: a train begins at each end, as the plan stands them."""

    def setUp(self):
        self.net = lines.Net(chain('t', 5, net='rail', y=500))

    def train(self, n, samples):
        """The samples of a train: (time, x, from, to, state)."""
        return [sample(t, n, state=state, a=a, b=b, kind='jinty', pos=(x, 500, 0)) for t, x, a, b, state in samples]

    def reached(self, text):
        return text[text.index('ends reached: '):].splitlines()[0]

    def test_a_train_that_began_at_an_end_has_not_reached_it_and_an_unfinished_line_is_told(self):
        west = self.train(1, [(0, 100, 't1', 't2', 'drive'), (500, 250, 't2', 't3', 'drive')])
        east = self.train(2, [(0, 500, 't5', 't4', 'drive'), (500, 350, 't4', 't3', 'drive')])
        text, problems = lines.report(self.net, [], 'test', west + east)
        self.assertIn('t1 NO, t5 NO', self.reached(text))
        self.assertEqual(sorted(p[2] for p in problems if p[1] == 'unfinished'),
                         ['no train that began at t1 reached t5', 'no train that began at t5 reached t1'])

    def test_a_train_that_came_to_the_other_end_has_reached_it(self):
        west = self.train(1, [(0, 100, 't1', 't2', 'drive'), (9000, 500, 't5', 't5', 'end')])
        east = self.train(2, [(0, 500, 't5', 't4', 'drive'), (9000, 100, 't1', 't1', 'end')])
        text, problems = lines.report(self.net, [], 'test', west + east)
        self.assertIn('t1 yes, t5 yes', self.reached(text))
        self.assertEqual([p for p in problems if p[1] == 'unfinished'], [])

    def test_the_end_that_one_train_reached_and_the_other_did_not_is_the_one_told(self):
        west = self.train(1, [(0, 100, 't1', 't2', 'drive'), (9000, 500, 't5', 't5', 'end')])
        east = self.train(2, [(0, 500, 't5', 't4', 'drive'), (500, 350, 't4', 't3', 'drive')])
        text, problems = lines.report(self.net, [], 'test', west + east)
        self.assertIn('t1 NO, t5 yes', self.reached(text))
        self.assertEqual([p[2] for p in problems if p[1] == 'unfinished'], ['no train that began at t5 reached t1'])

    def test_a_train_that_began_a_little_down_the_line_began_at_the_end_that_it_is_nearest(self):
        # its first sample comes after it has driven off, onto the next leg
        west = self.train(1, [(500, 112, 't2', 't3', 'drive'), (9000, 500, 't5', 't5', 'end')])
        east = self.train(2, [(500, 488, 't4', 't3', 'drive'), (9000, 100, 't1', 't1', 'end')])
        text, problems = lines.report(self.net, [], 'test', west + east)
        self.assertIn('t1 yes, t5 yes', self.reached(text))


class GroundTest(unittest.TestCase):
    """A road of eight corners, 100 m apart, along y = 0, with an aerodrome of the first team at its west end."""

    def setUp(self):
        self.net = lines.Net(chain('r', 8))
        self.aerodromes = [{'classname': 'func_aerodrome_team1', 'targetname': 'west', 'origin': '150 20 0'}]

    def legs(self, first, last):
        return [sample(500 * i, 1, a=f'r{i + first}', b=f'r{i + first + 1}', pos=(i * 3, 0, 0)) for i in range(last - first)]

    def test_what_is_beyond_the_front_is_cut_off_and_the_front_is_the_front(self):
        grounds = {'r1': 1, 'r2': 1, 'r3': 1, 'r4': 0, 'r5': 2, 'r6': 2, 'r7': 2, 'r8': 2}
        text, problems = lines.report(self.net, self.aerodromes, 'test', self.legs(1, 3), None, grounds)
        self.assertEqual([p[1] for p in problems], [])
        self.assertIn('3 legs of ground 2 are cut off', text)
        self.assertIn('2 legs are the front', text)

    def test_what_a_lorry_could_reach_and_did_not_drive_is_undriven(self):
        grounds = {f'r{i}': 1 for i in range(1, 9)}
        text, problems = lines.report(self.net, self.aerodromes, 'test', self.legs(1, 3), None, grounds)
        self.assertEqual([p[1] for p in problems], ['undriven'])

    def test_a_piece_of_road_that_no_other_joins_is_reported_and_the_aerodrome_on_it_is_named(self):
        corners = chain('r', 4) + chain('s', 3, y=900)
        net = lines.Net(corners)
        aerodromes = [{'classname': 'func_aerodrome_team1', 'targetname': 'east', 'origin': '300 950 0'}]
        text, problems = lines.report(net, aerodromes, 'test', [])
        pieces = [p for p in problems if p[1] == 'piece']
        self.assertEqual(len(pieces), 1)
        self.assertIn('the road of the aerodrome east', pieces[0][2])

        text, problems = lines.report(net, [], 'test', [])
        self.assertIn("no aerodrome's road", [p for p in problems if p[1] == 'piece'][0][2])


if __name__ == '__main__':
    unittest.main()
