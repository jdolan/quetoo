#!/usr/bin/env python3
"""
aces_lines.py - drive a map's roads and railways headless, and report where they cannot be driven

A map's roads and rails are chains of `path_corner`, in `scenarios/<map>/_roads.ent` and `_rails.ent`, which
the maps tool writes. Whether a vehicle can drive them end to end shows only when one does: this runs the
map's dedicated server, unthrottled, with a scenario that puts a train at each end of every rail line, and
lorries on the road from each aerodrome, and reads what the vehicles log (`g_vehicleLog`, a line a vehicle every
half second). It answers with the legs where a vehicle stopped, turned back at a corner that is not a dead end,
or stood more than 2 m from the ground, and with the legs that no vehicle drove.

Usage:
    aces_lines.py run <map> [--tree DIR] [--data DIR] [--lorries 3] [--lorry-speed 12] [--game-minutes N]
                            [--spacing 1500] [--port 31790] [--out DIR]
    aces_lines.py report <map> <server.log> [--data DIR]
    aces_lines.py net <map> [--data DIR]

`run` needs the tree built (`make -j8`, with the aces game), and prints the report; the exit status is 1 if it
found anything. `report` reads the log of an earlier run, which `run` keeps in `<out>/write`. The server
runs a thousand times as fast as the game does, and a run of forty game minutes takes a few seconds. A run is as long as it takes
a train to drive the longest rail line, with a quarter to spare, and forty game minutes at the least; `--game-minutes` sets it.

A train's cars stand on a straight line behind it, along its angle and not along the rail (G_Vehicle_Spawn), so each train starts on the first
leg of its line from the end that is as long as the train, the length of its cars behind its middle, which is read from their
vehicle.json, and not at the end, where its cars would stand off the rail. Both ends of a line are still reached, by the train that began at the other.

The net itself is checked as well, which no vehicle need drive to show, and `net` does that alone, with no game: a corner with
two neighbours at which the road turns back by more than 110 degrees, named with its place and the length of its short leg, as
the approach of a bridge that doubles back is, which a vehicle drives without a stop.

A lorry keeps to the ground that it began on (the chart's teams), and turns round at the front, so a road that
crosses the front is driven as far as the front from each side, and a turn at a corner that is not a dead end is
listed as one, with the number of such corners that there are to expect.
"""

import argparse
import collections
import heapq
import json
import math
import re
import signal
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(Path(__file__).resolve().parent))

import mapfile  # noqa: E402

# how far from the ground a vehicle may stand, in metres, before it is reported
HEIGHT = 2.0

# how far the road's own height may be from the ground, in metres, before it is reported: the game looks first for the ground
# from 1.5 m above its height to 4 m below it, and then from 6 m above to 16 m below. A road is no fault while a vehicle finds
# the ground, as they do; this is where the second look comes near its limit, and the list stays short enough to read. Cappy's
# own never differ by more than 3.7 m, and St-Mihiel's by 5.5 m, as the roads are laid at 100 m a corner on terrain that is
# not straight between them
ROAD = 6.0

# how far a road may turn at a corner with two neighbours, in degrees, before the corner is a fault: more than this, and a vehicle
# that drives through it goes back the way that it came, by a leg that may be a few metres long, and a train cannot at all
TURN = 110.0

# how long a vehicle may stand with nothing to hold it, and how long it may be held by traffic, in seconds
STOPPED = 3.0
HELD = 30.0

# how little a vehicle that is driving may have moved in ten seconds, in metres
STALLED = 1.0

# the log's interval, in milliseconds
INTERVAL = 500

# the most that the log may grow to, in bytes, before the run is stopped
MAX_LOG = 600 << 20

# the pace of the train that `plan` sets, in metres a second: its slowest car's (a closed rail car's, 8: the jinty's own is 12), which a
# consist drives at, and what a run is long enough for the longest rail line at, with a quarter to spare and 40 minutes at the least
TRAIN_PACE = 8.0
TRAIN_SPARE = 1.25
MIN_MINUTES = 40.0

# the types of the cars of the train that `plan` sets, as `consist` names them, and the gap that a rail car keeps to the one before it where its
# vehicle.json does not say, which is bg_vehicle.c's handling table's, in metres
CONSIST = ('jinty', 'closed-rail-car', 'closed-rail-car')
RAIL_GAP = 0.8

# how far from an aerodrome the road that serves it may end, in metres
APRON = 700.0

# how far above the nearest road an aerodrome may stand, in metres: one higher is an air start, which has no road
AIR = 1000.0

# where the game's data is installed
INSTALLED = Path('/usr/local/share/quetoo/aces')

SAMPLE = re.compile(r'VEHICLE (\d+) (\d+) (\S+) (-?\d+) (-?[\d.]+) (-?[\d.]+) (-?[\d.]+) (-?[\d.]+) (\w+) (\S+) (\S+) (-?[\d.]+) (-?[\d.]+)')

CORNER = re.compile(r'CORNER (\S+) (-?\d+)')

def read_entities(path):
    """The entities of a .ent file, as dicts of their keys, or none if there is no such file: read as every tool of the map reads one."""
    path = Path(path)
    if not path.exists():
        return []
    try:
        return [e.keys for e in mapfile.parse_map(path.read_text())]
    except mapfile.MapError as e:
        raise SystemExit(f'{path}: {e}')


def origin(entity):
    return tuple(float(v) for v in entity['origin'].split())


class Net:
    """The corners of a map, and the links between them, as the game has them: corners of one name are one place, and
    a corner leads to its `target`, and is led to by those that target it."""

    def __init__(self, corners):
        self.at = {}
        self.net = {}
        self.links = collections.defaultdict(set)

        for c in corners:
            name = c.get('targetname', '')
            if name and name not in self.at:
                self.at[name] = origin(c)
                self.net[name] = c.get('net', 'road')

        for c in corners:
            name, target = c.get('targetname', ''), c.get('target', '')
            if name and target and name in self.at and target in self.at and name != target:
                self.links[name].add(target)
                self.links[target].add(name)

    def nodes(self, net):
        return [n for n in self.at if self.net[n] == net]

    def degree(self, name):
        return len(self.links[name])

    def pieces(self, net):
        """The connected pieces of one kind of net, each a list of corner names."""
        seen, pieces = set(), []
        for start in self.nodes(net):
            if start in seen:
                continue
            piece, stack = [], [start]
            seen.add(start)
            while stack:
                n = stack.pop()
                piece.append(n)
                for m in self.links[n]:
                    if m not in seen and self.net.get(m) == net:
                        seen.add(m)
                        stack.append(m)
            pieces.append(piece)
        return pieces

    def legs(self, nodes):
        return {tuple(sorted((a, b))) for a in nodes for b in self.links[a]}

    def distance(self, a, b):
        return math.hypot(self.at[a][0] - self.at[b][0], self.at[a][1] - self.at[b][1])

    def length(self, piece):
        """The length in metres, on the plan, of a piece of net."""
        return sum(self.distance(a, b) for a, b in self.legs(piece))

    def between(self, a, b, limit):
        """The legs of the shortest road from corner a to corner b, if it is no longer than the limit in metres:
        none if there is no such road, or a and b are one corner."""
        if a == b or a not in self.at or b not in self.at:
            return []
        dist, before, queue = {a: 0.0}, {a: None}, [(0.0, a)]
        while queue:
            d, n = heapq.heappop(queue)
            if n == b:
                break
            if d > dist[n]:
                continue
            for m in self.links[n]:
                nd = d + self.distance(n, m)
                if nd <= limit and nd < dist.get(m, math.inf):
                    dist[m], before[m] = nd, n
                    heapq.heappush(queue, (nd, m))
        legs = []
        n = b if b in before else None
        while n is not None and before[n] is not None:
            legs.append(tuple(sorted((before[n], n))))
            n = before[n]
        return legs

    def walk(self, root):
        """The corners that can be reached from the root, by the metres of road to each, and the corner before each."""
        dist, before, queue = {root: 0.0}, {root: None}, collections.deque([root])
        while queue:
            n = queue.popleft()
            for m in sorted(self.links[n]):
                if m not in dist:
                    dist[m] = dist[n] + self.distance(n, m)
                    before[m] = n
                    queue.append(m)
        return dist, before

    def turns(self, limit=TURN):
        """The corners with exactly two neighbours whose legs turn the path by more than `limit` degrees: 0 is straight on and
        180 straight back, so that a road that goes back the way it came is a turn of nearly 180. A neighbour at the same place,
        to a tenth of a metre, is a copy of the corner, and is not counted. Each is the corner's name, the degrees that the
        path turns there, and its two legs as (length, neighbour), the shorter first."""
        found = []
        for name in sorted(self.at):
            near = sorted(m for m in self.links[name] if self.distance(name, m) > .1)
            if len(near) != 2:
                continue

            x, y = self.at[name][:2]
            a, b = (math.atan2(self.at[m][1] - y, self.at[m][0] - x) for m in near)
            between = abs((math.degrees(a - b) + 180.0) % 360.0 - 180.0)  # 180 where the two legs run straight on
            if 180.0 - between > limit:
                found.append((name, 180.0 - between, sorted((self.distance(name, m), m) for m in near)))

        return found

    def nearest(self, point, nodes):
        return min(nodes, key=lambda n: math.hypot(self.at[n][0] - point[0], self.at[n][1] - point[1]))


def load(data, game_map):
    folder = Path(data) / 'scenarios' / game_map
    corners = read_entities(folder / '_roads.ent') + read_entities(folder / '_rails.ent')
    corners = [c for c in corners if c.get('classname') == 'path_corner']
    aerodromes = [e for e in read_entities(folder / '_aerodromes.ent') if e.get('classname', '').startswith('func_aerodrome')]
    return Net(corners), aerodromes


def yaw(net, a, b):
    return math.degrees(math.atan2(net.at[b][1] - net.at[a][1], net.at[b][0] - net.at[a][0])) % 360.0


def entity(classname, net, name, toward, at=None, **keys):
    """An entity that stands at the corner `name`, or at the point `at` on the leg from it, and faces and drives to `toward`."""
    x, y, z = at or net.at[name]
    values = {'classname': classname, **keys, 'origin': f'{x:.1f} {y:.1f} {z:.1f}', 'angle': f'{yaw(net, name, toward):.0f}',
              'target': toward}
    return '{\n' + ''.join(f'\t"{k}" "{v}"\n' for k, v in values.items()) + '}\n'


def consist_length(data, names=CONSIST):
    """How far a consist's cars reach behind the first's middle, in metres, as G_Vehicle_Spawn stands them, on a straight line behind it:
    half the first car's length, and the length and the coupling's gap of each car after it. The types' lengths and gaps are their
    vehicle.json's, in the game directory `data`."""
    total = 0.0
    for i, name in enumerate(names):
        text = (Path(data) / 'models' / 'vehicles' / name / 'vehicle.json').read_text()
        vehicle = json.loads(re.sub(r'(?m)^\s*//.*$', '', text))
        length = float(vehicle['length'])
        total += length / 2 if i == 0 else length + float(vehicle.get('gap', RAIL_GAP))
    return total


def train_start(net, end, reach):
    """Where a train that begins at the end of a rail line stands, so that its cars, which start on a straight line behind it and not along the
    rail, stand on the rail: on the first leg of the line, from the end to its first junction, that is `reach` and two metres long, `reach`
    and a metre from the leg's near corner, which the cars end a metre short of.
    Returns the point, the corner behind it and the corner that it drives to, or None where no leg of the line to its first junction is long enough."""
    behind, here = None, end
    while True:
        onward = sorted(m for m in net.links[here] if m != behind)
        if len(onward) != 1:
            return None
        there = onward[0]
        length = net.distance(here, there)
        if length >= reach + 2.0:
            t = (reach + 1.0) / length
            point = tuple(a + (b - a) * t for a, b in zip(net.at[here], net.at[there]))
            return point, here, there
        behind, here = here, there


def plan(net, aerodromes, lorries, spacing, lorry_speed, reach=0.0):
    """The scenario's vehicles and what each stands for: a train at each end of each rail line, and lorries on the road
    from each aerodrome, the first at its end of the road and the rest a `spacing` of metres farther on, each way. A train's cars stand on a
    straight line behind it, so that it starts `reach` metres in from the end of its line, on a leg that is long enough, and not at the end,
    where its cars would stand off the rail; 0 starts it at the end."""
    text, stands = [], []

    for piece in net.pieces('rail'):
        ends = [n for n in piece if net.degree(n) == 1]
        for end in ends:
            start = train_start(net, end, reach) if reach else None
            if start:
                point, behind, toward = start
                text.append(entity('func_train', net, behind, toward, at=point, consist=' '.join(CONSIST)))
            else:
                toward = sorted(net.links[end])[0]
                text.append(entity('func_train', net, end, toward, consist=' '.join(CONSIST)))
                if reach:
                    stands.append(('train at the end', end, reach))
            stands.append(('train', end, [e for e in ends if e != end]))

    roads = net.nodes('road')
    if roads:
        for aerodrome in aerodromes:
            at = origin(aerodrome)
            root = net.nearest(at, roads)
            apron = math.hypot(net.at[root][0] - at[0], net.at[root][1] - at[1])
            name = aerodrome.get('targetname', '?')
            if at[2] - net.at[root][2] > AIR:
                stands.append(('air', name, at[2]))
                continue
            if apron > APRON:
                stands.append(('no road', name, apron))
                continue

            dist, before = net.walk(root)
            used = set()
            for k in range(lorries):
                want = k * spacing
                free = [n for n in dist if n not in used and net.degree(n) > 0]
                if not free:
                    # a road of fewer corners than lorries has one at each corner, and no more
                    break
                start = min(free, key=lambda n: abs(dist[n] - want))
                used.add(start)
                # it drives on away from the aerodrome, to the corner that is farther along the road, where there is one
                onward = [m for m in sorted(net.links[start]) if before.get(m) == start] or sorted(net.links[start])
                text.append(entity('func_vehicle', net, start, onward[0], vehicle='lorry', speed=lorry_speed))
                stands.append(('lorry', name, start))

    return text, stands


def game_minutes(net):
    """How long a run is, in minutes of game time, for a train to drive the map's longest rail line from end to end at the
    consist's pace, with some to spare: 40 at the least, which the lorries' roads want."""
    longest = max((net.length(piece) for piece in net.pieces('rail')), default=0.0)
    return max(MIN_MINUTES, math.ceil(longest / TRAIN_PACE / 60 * TRAIN_SPARE))


def scenario(game_map, vehicles):
    return ('{\n\t"classname" "worldspawn"\n\t"message" "A trial of the lines of %s"\n\t"time" "12:00"\n\t"clouds" "0"\n}\n' % game_map
            + ''.join(vehicles))


def samples(log):
    found = []
    with open(log, errors='replace') as f:
        for line in f:
            m = SAMPLE.search(line)
            if m:
                t, n, kind, head, x, y, z, speed, state, a, b, dz, rz = m.groups()
                found.append(dict(t=int(t), n=int(n), type=kind, head=int(head), pos=(float(x), float(y), float(z)),
                                  speed=float(speed), state=state, a=a, b=b, dz=float(dz), rz=float(rz)))
    return found


def corner_grounds(log):
    """Whose ground the game says each place of the roads is on, by its name: 1 or 2 for a team's, 0 for no man's land, and -1
    where the map has no chart. Empty for a log that was made without."""
    found = {}
    with open(log, errors='replace') as f:
        for line in f:
            m = CORNER.search(line)
            if m:
                found[m.group(1)] = int(m.group(2))
    return found


def reach_by_ground(net, aerodromes, grounds):
    """The corners that a lorry from an aerodrome may drive, by the ground that it keeps to, which is the ground that it begins
    on: those of that ground that the road joins to its end of the road."""
    roads = net.nodes('road')
    reach = collections.defaultdict(set)
    for aerodrome in aerodromes:
        at = origin(aerodrome)
        root = net.nearest(at, roads)
        ground = grounds.get(root, -1)
        if ground <= 0 or math.hypot(net.at[root][0] - at[0], net.at[root][1] - at[1]) > APRON:
            continue
        stack = [root]
        reach[ground].add(root)
        while stack:
            n = stack.pop()
            for m in net.links[n]:
                if m not in reach[ground] and grounds.get(m, -1) == ground:
                    reach[ground].add(m)
                    stack.append(m)
    return reach


def leg_name(s):
    return s['a'] if s['a'] == s['b'] else f"{s['a']}-{s['b']}"


def where_corner(net, name):
    x, y, z = net.at[name]
    return f'{x:.0f} {y:.0f} {z:.0f}'


def where(s):
    return f"({s['pos'][0]:.0f} {s['pos'][1]:.0f} {s['pos'][2]:.0f})"


def clock(ms):
    return f'{ms // 60000}:{ms // 1000 % 60:02d}'


def runs(items, key):
    """The consecutive samples of one vehicle that share a key, as lists."""
    found, run = [], []
    for s in items:
        if run and key(s) != key(run[-1]):
            found.append(run)
            run = []
        run.append(s)
    if run:
        found.append(run)
    return found


def analyze(net, found):
    """What went wrong: a list of (kind, text), and what was driven: the legs, the corners reached, the corners at
    which a vehicle turned at the front, and the samples of each vehicle."""
    problems, driven, reached, fronts = [], set(), set(), set()
    by_vehicle = collections.defaultdict(list)
    for s in found:
        by_vehicle[s['n']].append(s)

    turns, road_heights = {}, {}

    for n, items in sorted(by_vehicle.items()):
        items.sort(key=lambda s: s['t'])
        title = f"{items[0]['type']} {n}" + (f" (a car of {items[0]['head']})" if items[0]['head'] != -1 else '')

        for i, s in enumerate(items):
            if s['a'] != '-':
                reached.add(s['a'])
            if s['b'] != '-':
                reached.add(s['b'])
            if s['a'] != '-' and s['b'] != '-' and s['a'] != s['b']:
                driven.add(tuple(sorted((s['a'], s['b']))))

            # legs that are shorter than a vehicle drives in a sample's time are on none: those between the end of the
            # last sample's leg and the start of this one's, which are the road from one to the other, if no longer
            # than the vehicle can have driven
            if i and items[i - 1]['b'] != '-' and s['a'] != '-' and s['a'] != items[i - 1]['b']:
                reach = math.dist(items[i - 1]['pos'], s['pos']) * 1.5 + 6.0
                for leg in net.between(items[i - 1]['b'], s['a'], reach):
                    driven.add(leg)
                    reached.update(leg)

        for run in runs(items, lambda s: s['state']):
            state, first, last = run[0]['state'], run[0], run[-1]
            seconds = (last['t'] - first['t'] + INTERVAL) / 1000.0
            if state == 'stopped' and seconds >= STOPPED and first['head'] == -1:
                problems.append((first['t'], 'stopped', f"{title} stood still for {seconds:.0f} s on {leg_name(first)} at "
                                 f"{where(first)}, {clock(first['t'])}"))
            elif state == 'held' and seconds >= HELD:
                problems.append((first['t'], 'held', f"{title} was held by traffic for {seconds:.0f} s on {leg_name(first)} "
                                 f"at {where(first)}, {clock(first['t'])}"))
            elif state == 'front':
                fronts.add(first['a'])
            elif state == 'turn' and first['a'] in net.at and net.degree(first['a']) != 1:
                turns.setdefault(first['a'], (first['t'], title, first))
            elif state == 'end' and first['a'] in net.at and net.degree(first['b'] if first['b'] in net.at else first['a']) > 1:
                problems.append((first['t'], 'ended', f"{title} came to the end of its road at {first['b']}, which is not a dead "
                                 f"end, {where(first)}, {clock(first['t'])}"))

        # a vehicle that is driving, and has not moved
        for i, s in enumerate(items):
            if s['state'] != 'drive' or s['speed'] < .3:
                continue
            j = i
            while j < len(items) and items[j]['t'] - s['t'] < 10000:
                j += 1
            if j < len(items) and items[j]['t'] - s['t'] >= 10000 and all(x['state'] == 'drive' for x in items[i:j + 1]):
                if math.dist(s['pos'], items[j]['pos']) < STALLED:
                    problems.append((s['t'], 'stalled', f"{title} was driving, and did not move in ten seconds, on {leg_name(s)} "
                                     f"at {where(s)}, {clock(s['t'])}"))
                    break

        # the ground: a leg at a time, the worst place on it
        for run in runs([s for s in items if abs(s['dz']) > HEIGHT], leg_name):
            worst = max(run, key=lambda s: abs(s['dz']))
            how = 'no ground within 60 m' if worst['dz'] >= 999 else f"{abs(worst['dz']):.1f} m {'above' if worst['dz'] > 0 else 'below'} the ground"
            problems.append((worst['t'], 'height', f"{title} stood {how} on {leg_name(worst)} at {where(worst)}, {clock(worst['t'])}"))

        # the road's own height, where it is off the ground and the vehicle has stood on the ground nonetheless: one report a leg
        for run in runs([s for s in items if abs(s['rz']) > ROAD and abs(s['dz']) <= HEIGHT and s['head'] == -1], leg_name):
            worst = max(run, key=lambda s: abs(s['rz']))
            road_heights.setdefault(leg_name(worst), (worst['t'], f"the road's own height on {leg_name(worst)} is "
                                    f"{abs(worst['rz']):.1f} m {'above' if worst['rz'] > 0 else 'below'} the ground, at {where(worst)} "
                                    f"({title} stood on the ground), {clock(worst['t'])}"))

    problems.extend((t, 'road', text) for t, text in road_heights.values())

    for corner, (t, title, s) in sorted(turns.items(), key=lambda kv: kv[1][0]):
        problems.append((t, 'turned', f"{title} turned back at {corner}, which is not a dead end ({net.degree(corner)} links), "
                         f"{where(s)}, {clock(t)}"))

    return problems, driven, reached, fronts, by_vehicle


def doublebacks(net):
    """The faults of the net itself, which no vehicle need drive to show: each corner that a road turns back at."""
    problems = []
    for name, turn, legs in net.turns():
        (short, a), (long, b) = legs
        problems.append((0, 'doubleback', f'{name} turns the {net.net[name]} back by {turn:.0f} degrees, between {a} {short:.0f} m '
                         f'and {b} {long:.0f} m away: the short leg is {short:.0f} m ({where_corner(net, name)})'))
    return problems


def trains_began(net, found, piece, ends):
    """The samples of each train of a rail line, by the end of the line that it began at: the end that its first sample is
    nearest, since that sample is of a moment after it has set off, and its leg may be the next."""
    by_train = collections.defaultdict(list)
    for s in found:
        if s['type'] == 'jinty' and s['head'] == -1:
            by_train[s['n']].append(s)

    began = {end: [] for end in ends}
    for items in by_train.values():
        items.sort(key=lambda s: s['t'])
        first = items[0]
        if ends and (first['a'] in piece or first['b'] in piece):
            end = min(ends, key=lambda e: math.hypot(net.at[e][0] - first['pos'][0], net.at[e][1] - first['pos'][1]))
            began[end].append(items)
    return began


def report(net, aerodromes, game_map, found, stands=None, grounds=None):
    problems, driven, reached, fronts, by_vehicle = analyze(net, found)
    problems.extend(doublebacks(net))
    out = []

    last = max((s['t'] for s in found), default=0)
    out.append(f'{game_map}: {len(by_vehicle)} vehicles, {len(found)} samples, {clock(last)} of game time')

    # the rails: each line, and whether a train came from each end to the other
    for piece in net.pieces('rail'):
        ends = sorted(n for n in piece if net.degree(n) == 1)
        legs = net.legs(piece)
        done = legs & driven
        began = trains_began(net, found, piece, ends)
        # an end is reached by a train that began at another end, and not by the one that began there
        both = {end: any(s['a'] == end for other in ends if other != end for items in began[other] for s in items) for end in ends}
        length = net.length(piece)
        out.append(f"rail line {ends[0]}..{ends[-1] if len(ends) > 1 else ends[0]}: {length / 1000:.1f} km, {len(piece)} corners, "
                   f"{len(done)} of {len(legs)} legs driven; ends reached: " + ', '.join(f"{e} {'yes' if v else 'NO'}" for e, v in both.items()))
        for end in ends:
            others = [e for e in ends if e != end]
            if others and not both[end]:
                problems.append((0, 'unfinished', f"no train that began at {', '.join(others)} reached {end}"))

    # the roads
    roads = net.nodes('road')
    legs = net.legs(roads)
    dead = [n for n in roads if net.degree(n) == 1]
    done = legs & driven
    length = sum(net.distance(a, b) for a, b in legs)
    pieces = len(net.pieces('road'))
    out.append(f'roads: {length / 1000:.1f} km in {pieces} piece{"s" if pieces != 1 else ""}, {len(roads)} corners, {len(dead)} dead ends, '
               f'{len(done)} of {len(legs)} legs driven ({len(set(dead) & reached)} of the dead ends reached)')
    # the legs that no vehicle drove. A lorry keeps to the ground that it began on, so where the game says whose ground each
    # corner is, those on the front's edge or in no man's land are the front's, and those on a team's ground that none of its
    # aerodromes reach on that ground are cut off from them by the front: neither is a leg of the road that cannot be driven
    missed = legs - driven

    # the pieces that the road is in, other than the largest, which no other road joins: a village's spur, or a road that was
    # to be joined and was not. The aerodromes whose roads end there are named, and a piece that none of them is on is no one's
    parts = sorted(net.pieces('road'), key=len, reverse=True)
    roots = {}
    for aerodrome in aerodromes:
        at = origin(aerodrome)
        root = net.nearest(at, roads) if roads else None
        if root and math.hypot(net.at[root][0] - at[0], net.at[root][1] - at[1]) <= APRON:
            roots[aerodrome.get('targetname', '?')] = root
    for part in parts[1:]:
        members = set(part)
        xs, ys = [net.at[n][0] for n in part], [net.at[n][1] for n in part]
        kilometres = sum(net.distance(a, b) for a, b in net.legs(part)) / 1000
        served = sorted(name for name, root in roots.items() if root in members)
        ends = sorted(n for n in part if net.degree(n) == 1)
        problems.append((0, 'piece', f"a piece of road of {len(part)} corners, {kilometres:.1f} km, that no other road joins, from "
                         f"{ends[0] if ends else part[0]} (x {min(xs):.0f} to {max(xs):.0f}, y {min(ys):.0f} to {max(ys):.0f}), "
                         + (f"the road of the aerodrome {', '.join(served)}" if served else "that no aerodrome's road is")))
        if not served:
            missed -= net.legs(part)

    front, cut = set(), collections.defaultdict(set)
    if grounds:
        own = reach_by_ground(net, aerodromes, grounds)
        for leg in missed:
            ga, gb = grounds.get(leg[0], -1), grounds.get(leg[1], -1)
            if ga == -1 or gb == -1:
                continue
            if ga <= 0 or gb <= 0 or ga != gb:
                front.add(leg)
            elif not (leg[0] in own.get(ga, ()) and leg[1] in own.get(ga, ())):
                cut[ga].add(leg)
        missed -= front
        for team, found_legs in sorted(cut.items()):
            missed -= found_legs
            nodes = {n for leg in found_legs for n in leg}
            xs, ys = [net.at[n][0] for n in nodes], [net.at[n][1] for n in nodes]
            out.append(f"  {len(found_legs)} legs of ground {team} are cut off from every aerodrome that keeps to it, by the front: "
                       f"x {min(xs):.0f} to {max(xs):.0f}, y {min(ys):.0f} to {max(ys):.0f}, e.g. {sorted(found_legs)[0][0]}")
        if front:
            out.append(f'  {len(front)} legs are the front: in no man\'s land, or between grounds')

    # the rest, in the chains that they make: where there is no ground to say, a chain between two corners at which vehicles
    # turned round at the front is the front, and any other is a leg of the road that cannot be driven
    chains = []
    unseen = set(missed)
    while unseen:
        chain, stack = set(), [unseen.pop()]
        while stack:
            leg = stack.pop()
            chain.add(leg)
            for other in [o for o in unseen if set(o) & set(leg)]:
                unseen.discard(other)
                stack.append(other)
        chains.append(chain)

    front_legs = 0
    for chain in sorted(chains, key=lambda c: sorted(c)[0]):
        nodes = {n for leg in chain for n in leg}
        edge = {n for n in nodes if any(tuple(sorted((n, m))) in driven for m in net.links[n])}
        if not grounds and edge and edge <= fronts:
            front_legs += len(chain)
        else:
            first = sorted(chain)[0]
            problems.append((0, 'undriven', f"{len(chain)} leg{'s' if len(chain) > 1 else ''} that no vehicle drove, from {first[0]} to "
                             f"{first[1]}" + (f", with {', '.join(sorted(edge))} where they join the road that was driven" if edge else '')
                             + f" ({where_corner(net, first[0])})"))
    if front_legs:
        out.append(f'  {front_legs} legs lie between corners where vehicles turned round at the front: {len(fronts)} such corners')

    worst = max((s for s in found), key=lambda s: abs(s['dz']) if abs(s['dz']) < 999 else 0, default=None)
    if worst:
        out.append(f"  the ground: {len(found)} samples, none more than {abs(worst['dz']):.1f} m from it" if abs(worst['dz']) <= HEIGHT else
                   f"  the ground: the worst of {len(found)} samples was {worst['dz']:.1f} m from it")

    for stand in stands or []:
        if stand[0] == 'no road':
            problems.append((0, 'no road', f'the road to {stand[1]} ends {stand[2]:.0f} m from it, farther than {APRON:.0f} m'))

    problems.sort()
    kinds = collections.Counter(p[1] for p in problems)
    if not problems:
        out.append('no leg where a vehicle stopped, turned back or left the ground')
    else:
        out.append(', '.join(f'{k}: {v}' for k, v in sorted(kinds.items())))
        for t, kind, text in problems:
            out.append(f'  {kind:10} {text}')

    return '\n'.join(out), problems


def dedicated_of(tree):
    built = [p for p in (tree / 'src/main/quetoo-dedicated', tree / 'src/main/aces-dedicated') if p.exists()]
    return max(built, key=lambda p: p.stat().st_mtime, default=None)


def cmd_run(args):
    import ai_profile

    tree = Path(args.tree).resolve() if args.tree else ROOT
    dedicated = dedicated_of(tree)
    game = tree / 'src/game/aces/.libs/game.so'
    if not dedicated or not game.exists():
        sys.exit(f'{tree} has no aces-dedicated or game.so: build it with `make -j8` first')

    net, aerodromes = load(args.data, args.map)
    if not net.at:
        sys.exit(f'{args.map} has no corners in {args.data}/scenarios/{args.map}')

    try:
        reach = consist_length(args.data)
    except FileNotFoundError as error:
        sys.exit(f'{args.data} does not hold the vehicles of the trains: {error}')
    vehicles, stands = plan(net, aerodromes, args.lorries, args.spacing, args.lorry_speed, reach)
    minutes = args.game_minutes if args.game_minutes is not None else game_minutes(net)
    trains = sum(1 for s in stands if s[0] == 'train')
    lorries = sum(1 for s in stands if s[0] == 'lorry')
    print(f'{args.map}: {trains} trains, one at each end of {len(net.pieces("rail"))} rail lines, and {lorries} lorries '
          f'from {len(aerodromes)} aerodromes, for {minutes:g} game minutes; each train starts {reach + 1:.0f} m in from its end')
    for stand in stands:
        if stand[0] == 'train at the end':
            print(f'{stand[1]}: no leg of its line to the first junction is {stand[2] + 2:.0f} m long, and its train starts at the end')

    out = Path(args.out or tempfile.mkdtemp(prefix=f'aces_lines_{args.map}_')).resolve()
    stage = out / 'stage' / 'aces'
    write = out / 'write'
    (stage / 'scenarios' / args.map).mkdir(parents=True, exist_ok=True)
    write.mkdir(parents=True, exist_ok=True)

    for link, target in ((stage / 'game.so', game), (stage / 'cgame.so', tree / 'src/cgame/aces/.libs/cgame.so'),
                         (stage / 'game.lst', tree / 'src/game/aces/game.lst')):
        if link.is_symlink() or link.exists():
            link.unlink()
        if target.exists():
            link.symlink_to(target)

    (stage / 'scenarios' / args.map / 'lines.ent').write_text(scenario(args.map, vehicles))

    # the game logs to the write directory, to a file named for the product that was built, and the server's own stdout holds
    # none of it
    log = write / (dedicated.name.split('-')[0] + '.log')
    if log.exists():
        log.unlink()

    # data that is not the installed is read first: its folder is named aces, and its parent is the path
    data = Path(args.data).resolve()
    paths = []
    if data != INSTALLED.resolve():
        if data.name != 'aces':
            sys.exit(f'{data} is not an aces game directory: its name is not aces')
        paths = ['-p', str(data.parent)]

    command = [str(dedicated), *paths, '-p', str(out / 'stage'), '-w', str(write), '+set', 'sv_public', '0', '+set', 'net_port',
               str(args.port), '+set', 'rconPassword', ai_profile.RCON_PASSWORD, '+set', 'sv_minClients', '0', '+set', 'g_timeLimit', '0',
               '+set', 'timeDemo', '1', '+set', 'g_vehicleLog', str(INTERVAL), '+game', 'aces', '+map', args.map, 'lines']

    with open(out / 'server.log', 'w') as server_log:
        server = subprocess.Popen(command, stdin=subprocess.DEVNULL, stdout=server_log, stderr=subprocess.STDOUT, cwd=tree)

    # an unthrottled server plays a thousand game seconds in one of ours, and logs a hundred thousand lines in that
    target = minutes * 60000
    started = time.time()
    try:
        ai_profile.wait_for_server(args.port, server)
        while time.time() - started < args.timeout:
            time.sleep(.1)
            if server.poll() is not None:
                sys.exit(f'The server exited with {server.returncode}: see {out / "server.log"}')
            if not log.exists():
                continue
            if log.stat().st_size > MAX_LOG:
                print(f'the log passed {MAX_LOG >> 20} MB: stopped')
                break
            with open(log, 'rb') as f:
                f.seek(max(0, log.stat().st_size - 4000))
                tail = f.read().decode(errors='replace')
            times = [int(m.group(1)) for m in re.finditer(r'VEHICLE (\d+) ', tail)]
            if times and max(times) >= target:
                break
    finally:
        server.send_signal(signal.SIGTERM)
        try:
            server.wait(timeout=30)
        except subprocess.TimeoutExpired:
            server.kill()

    print(f'log: {log} ({time.time() - started:.0f} s)')
    text, problems = report(net, aerodromes, args.map, samples(log), stands, corner_grounds(log))
    print(text)
    sys.exit(1 if problems else 0)


def cmd_report(args):
    net, aerodromes = load(args.data, args.map)
    text, problems = report(net, aerodromes, args.map, samples(args.log), None, corner_grounds(args.log))
    print(text)
    sys.exit(1 if problems else 0)


def cmd_net(args):
    net, _ = load(args.data, args.map)
    problems = doublebacks(net)
    print(f'{args.map}: {len(net.at)} corners, {len(problems)} where the road turns back by more than {TURN:.0f} degrees')
    for _, kind, text in sorted(problems, key=lambda p: p[2]):
        print(f'  {kind:10} {text}')
    sys.exit(1 if problems else 0)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest='cmd', required=True)

    run = sub.add_parser('run', help='drive a map and report')
    run.add_argument('map')
    run.add_argument('--tree', help='the tree whose build is run (default this one)')
    run.add_argument('--data', default=str(INSTALLED), help="the aces game directory, target/aces of a data tree, that holds the map's scenarios, which the game reads first if it is not the installed")
    run.add_argument('--lorries', type=int, default=3, help='lorries from each aerodrome')
    run.add_argument('--lorry-speed', type=float, default=12.0, help="their speed in m/s: a lorry's own is 6, which takes long")
    run.add_argument('--spacing', type=float, default=1500.0, help='how far apart along the road each aerodrome\'s lorries begin, in metres')
    run.add_argument('--game-minutes', type=float, default=None, help='how much game time to run: by default, for a train to drive the longest rail line, with some to spare, and 40 at the least')
    run.add_argument('--timeout', type=float, default=600.0, help='real seconds to run for, at most')
    run.add_argument('--port', type=int, default=31790)
    run.add_argument('--out', help='where the stage, the write directory and the log are kept (default a temporary directory)')
    run.set_defaults(fn=cmd_run)

    rep = sub.add_parser('report', help="read an earlier run's log")
    rep.add_argument('map')
    rep.add_argument('log')
    rep.add_argument('--data', default=str(INSTALLED))
    rep.set_defaults(fn=cmd_report)

    net = sub.add_parser('net', help="check the map's roads and rails alone, with no game")
    net.add_argument('map')
    net.add_argument('--data', default=str(INSTALLED))
    net.set_defaults(fn=cmd_net)

    args = parser.parse_args()
    args.fn(args)


if __name__ == '__main__':
    main()
