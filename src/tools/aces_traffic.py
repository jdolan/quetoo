#!/usr/bin/env python3
"""
aces_traffic.py - the trucks and the trains of each map's matches and sortie

A map's railways and roads are chains of `path_corner`, in `scenarios/<map>/_rails.ent` and `_roads.ent`, which the
maps tool writes, and nothing drives them until a scenario puts a vehicle on one. This writes the part that does, the
map's `_traffic.ent`, and puts it into each of the map's matches, in place of what it put there before. The Sortie page's
template has it too, all of it, and sortie.py includes the part when it writes the template, as it does the guns. A mission of a campaign has none, and
stays as it is authored.

    a train for each line of `_rails.ent`, for the team that the line's comment in its header names: a Jinty with two
    closed vans (`CONSIST`), which starts on its line's rear end, the one that is farther from the enemy's aerodromes,
    a train's length in from the end (`aces_lines.train_start`), and runs to the front end, where it stops: a train never
    turns round;

    two convoys of lorries for each team (`CONVOYS`), each of three (`LORRIES`) that start in line on the road from one of
    the team's aerodromes, which the two that are farthest apart of those that a road reaches give, and drive away from it,
    taking a road at a fork at random: a liberty-truck for the Entente and a german-lorry for the Central Powers.

A match is of a year, which its name ends in, and holds only the vehicles that served in it (`check_Aces_ScenarioVehicles`
holds it to that): the Liberty truck, which served from 1917, is not in a match of 1915 or 1916, whose Entente has no lorry
that is finished. The Sortie page's template has all of them, as the year is the player's to choose.

Usage:
    aces_traffic.py [--data DIR] [<map>...]
`--data` is the game directory, by default the installed `aces`, which is aces-data's `target/aces`; name a worktree's own to
write there. Every map that has rails or roads, by default. It prints a line a map, and each train or convoy that it left out and why.
"""

import argparse
import json
import math
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import aces_lines as lines  # noqa: E402

# a train: a Jinty, which draws two closed vans, the finished types that served on both sides
CONSIST = ('jinty', 'closed-rail-car', 'closed-rail-car')

# a lorry of each team, by its number: the Entente's and the Central Powers', the finished types that served for it
LORRY = {1: 'liberty-truck', 2: 'german-lorry'}

# the convoys that a team has, and the lorries in each, and how far apart they start in a line, in metres: a lorry's length is
# six, and it keeps three behind the one before it
CONVOYS = 2
LORRIES = 3
SPACING = 14.0

# how far a road may be from an aerodrome for its lorries to start on it, in metres, which `aces_lines.plan` has for its own
APRON = lines.APRON

# the part's name, and the lines that mark it where it is put into a scenario
PART = '_traffic.ent'
BEGIN = '// The trucks and the trains, by src/tools/aces_traffic.py\n'
END = '// The end of the trucks and the trains\n'
MARKED = re.compile(re.escape(BEGIN) + '.*?' + re.escape(END), re.S)

# a line's row in the header of `_rails.ent`: its name and its team
LINE = re.compile(r'(?m)^//\s+(\S+)\s+team ([12])\s+[\d.]+ km')


def vehicle(data, name):
    """A type's vehicle.json, as the game reads it: its `//` comment lines are dropped."""
    text = (Path(data) / 'models' / 'vehicles' / name / 'vehicle.json').read_text()
    return json.loads(re.sub(r'(?m)^\s*//.*$', '', text))


def served(data, names):
    """The years that all of the types served together: the latest that any began, and the earliest that any ended."""
    spans = [vehicle(data, n)['served'] for n in names.split()]
    return max(s[0] for s in spans), min(s[1] for s in spans)


def rail_lines(folder):
    """The lines of a map's railway, from the rows of `_rails.ent`'s header: (name, team) of each."""
    path = Path(folder) / '_rails.ent'
    return [(m.group(1), int(m.group(2))) for m in LINE.finditer(path.read_text())] if path.exists() else []


def line_ends(net, name):
    """The two ends of a line of rails: its first corner and its last, which are the corners of its name numbered 1 and the
    highest, where there are such, and else the two corners of the line that have one neighbour."""
    own = sorted((n for n in net.at if net.net[n] == 'rail' and re.fullmatch(re.escape(name) + r'\d+', n)),
                 key=lambda n: int(n[len(name):]))
    if len(own) < 2:
        return []
    return [own[0], own[-1]]


def vehicle_text(classname, origin, angle, target, **keys):
    values = {'classname': classname, **keys, 'origin': '%.1f %.1f %.1f' % origin, 'angle': '%.0f' % angle, 'target': target}
    return '{\n' + ''.join(f'\t"{k}" "{v}"\n' for k, v in values.items()) + '}\n'


def enemy_aerodromes(aerodromes, team):
    """Where the other team's fields are, those that stand on the ground, and not the air starts, which have no box."""
    return [lines.origin(a) for a in aerodromes if a['classname'] != f'func_aerodrome_team{team}' and 'mins' in a]


def trains(net, aerodromes, folder, reach, notes):
    """A train on each line of the map's rails: its text, and in `notes` the lines that have none, and why."""
    out = []
    for name, team in rail_lines(folder):
        ends = line_ends(net, name)
        if not ends:
            notes.append(f'  no train on the {name} line: its corners are not numbered from 1')
            continue

        foes = enemy_aerodromes(aerodromes, team)

        def far(end):
            return min((math.hypot(net.at[end][0] - f[0], net.at[end][1] - f[1]) for f in foes), default=0.0)

        # the rear end, which its train starts at, is the end that is farther from the enemy's fields; the first for none
        ordered = sorted(ends, key=lambda e: -far(e)) if foes else ends
        for end in ordered:
            start = lines.train_start(net, end, reach)
            if start:
                point, behind, toward = start
                out.append(f'// the {name} line, from its end at {end}\n' +
                           vehicle_text(f'func_train_team{team}', point, lines.yaw(net, behind, toward), toward,
                                        consist=' '.join(CONSIST)))
                break
        else:
            notes.append(f'  no train on the {name} line: neither end has a straight leg as long as the train before a junction')
    return out


def road_start(net, root, need):
    """Where a convoy begins on the road from `root`: the first leg, walking away from it, of `need` metres or more that is not
    a junction's, as (the corner it starts from, the corner it drives to), or None if the road has none within 600 m."""
    behind, here, walked = None, root, 0.0
    while walked <= 600.0:
        onward = sorted(m for m in net.links[here] if m != behind and net.distance(here, m) > .1)
        if not onward:
            return None
        there = onward[0]
        length = net.distance(here, there)
        if length >= need:
            return here, there
        walked += length
        behind, here = here, there
    return None


def convoys(net, aerodromes, notes):
    """The convoys of each team: their text, and in `notes` the fields that have no road for one."""
    out = []
    roads = net.nodes('road')
    need = SPACING * (LORRIES - 1) + 6.0

    for team in (1, 2):
        starts = []
        for a in aerodromes:
            if a['classname'] != f'func_aerodrome_team{team}' or 'mins' not in a:
                continue
            at = lines.origin(a)
            root = net.nearest(at, roads) if roads else None
            if root is None or math.hypot(net.at[root][0] - at[0], net.at[root][1] - at[1]) > APRON:
                notes.append(f'  no convoy from {a.get("name", "?")}: no road within {APRON:.0f} m')
                continue
            start = road_start(net, root, need)
            if not start:
                notes.append(f'  no convoy from {a.get("name", "?")}: no leg of {need:.0f} m on its road')
                continue
            starts.append((a.get('name', '?'), at, start))

        # the first that a road reaches, and then the one that is farthest from it, so that the convoys are in two places
        chosen = starts[:1]
        if CONVOYS > 1 and len(starts) > 1:
            first = starts[0][1]
            chosen += sorted(starts[1:], key=lambda s: -math.hypot(s[1][0] - first[0], s[1][1] - first[1]))[:CONVOYS - 1]

        for k, (field, _, (here, there)) in enumerate(chosen, 1):
            length = net.distance(here, there)
            ax, ay, az = net.at[here]
            bx, by, bz = net.at[there]
            text = f'// the convoy from {field}\n'
            # the head is the first in the file, the farthest along the leg; each of the rest a spacing behind it
            for i in range(LORRIES):
                t = (need - 3.0 - SPACING * i) / length
                point = (ax + (bx - ax) * t, ay + (by - ay) * t, az + (bz - az) * t)
                text += vehicle_text(f'func_vehicle_team{team}', point, lines.yaw(net, here, there), there,
                                     vehicle=LORRY[team], group=f'convoy{team}_{k}')
            out.append(text)
    return out


def make(data, name, notes):
    """The text of a map's part, or '' if it has no rails and no roads."""
    folder = Path(data) / 'scenarios' / name
    net, aerodromes = lines.load(data, name)
    reach = lines.consist_length(data, CONSIST)
    body = trains(net, aerodromes, folder, reach, notes) + convoys(net, aerodromes, notes)
    if not body:
        return ''
    return ('// %s\'s trucks and trains, a part that src/tools/aces_traffic.py writes, and puts into each of the map\'s matches: a\n'
            '// train on each line of its railway, and two convoys of lorries for each team on the roads from its aerodromes.\n'
            '// The Sortie page\'s template holds them all (aces-data\'s scripts/aces/sortie.py); a campaign\'s missions hold none.\n\n'
            % name.title()) + '\n'.join(body)


def year(path):
    """The year that a scenario's file name ends in, or 0 for one that names none."""
    m = re.search(r'-(\d{4})(?:-\d\d-\d\d)?\.ent$', Path(path).name)
    return int(m.group(1)) if m else 0


def is_match(path):
    """A match, by its name: a part, a sortie and a mission of a campaign are not, and any other name is."""
    name = Path(path).name
    return name.endswith('.ent') and not name.startswith(('_', 'sortie-', 'campaign-'))


def of_year(data, text, scenario_year):
    """The entities of the part that served in a year: each is held to the types that it names, those of its consist or its
    `vehicle`; a year of 0 holds them all."""
    if not scenario_year:
        return text

    keep = []
    for block in re.findall(r'(?:^//[^\n]*\n)*\{\n.*?\n\}\n', text, flags=re.S | re.M):
        keys = dict(re.findall(r'"([^"]+)" "([^"]*)"', block))
        names = keys.get('consist') or keys.get('vehicle', '')
        if names:
            first, last = served(data, names)
            if not first <= scenario_year <= last:
                continue
        keep.append(block)

    return ''.join(keep)


def put(data, name, text):
    """Writes the part and puts it into each of the map's matches, the lorries that served in the match's year. Returns the number
    of matches that it is in."""
    folder = Path(data) / 'scenarios' / name
    (folder / PART).write_text(text)
    body = text.split('\n\n', 1)[1] if '\n\n' in text else text
    done = 0
    for path in sorted(folder.glob('*.ent')):
        # the template has them all, and each match those of its year
        if not is_match(path) and path.name != 'sortie-template.ent':
            continue
        old = path.read_text()
        block = BEGIN + of_year(data, body, year(path)) + END
        if MARKED.search(old):
            new = MARKED.sub(lambda m: block, old, count=1)
        else:
            new = old.rstrip('\n') + '\n\n' + block
        if new != old:
            path.write_text(new)
        done += is_match(path)
    return done


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
    p.add_argument('maps', nargs='*')
    p.add_argument('--data', default=str(lines.INSTALLED), help='the game directory to read and write, by default the installed one')
    args = p.parse_args(argv)

    data = Path(args.data)
    maps = args.maps or sorted(d.name for d in (data / 'scenarios').iterdir()
                               if (d / '_rails.ent').exists() or (d / '_roads.ent').exists())
    for name in maps:
        notes = []
        text = make(data, name, notes)
        if text:
            matches = put(data, name, text)
            print(f'{name}: {text.count("func_train_team")} trains, {text.count("func_vehicle_team")} lorries, into {matches} matches')
        else:
            print(f'{name}: no rails and no roads to drive')
        for note in notes:
            print(note)


if __name__ == '__main__':
    main()
