#!/usr/bin/env python3
"""
media_farm.py - film a recorded demo, unattended: find its moments, then shoot them as stills and clips

A demo holds the whole match, whoever recorded it: the server sends every entity, and every effect,
to every client. So a script can play a demo back, aim the camera wherever it likes, and film the
same moment again from another angle. The client game gives it two commands for that:

    demoSummary <file> [interval]   writes, as lines of JSON, where every entity was, and what
                                    happened: kills, events, explosions
    demoCamera <mode> ...           aims the camera: follow, mount, at, free or player

The client reads console commands from its standard input when that is a pipe, which is how this
drives it. Each stage runs the client in a scratch write directory (`-w`), and refuses to start
while another Quetoo or Aces is running, since that is someone playing.

Usage:
    media_farm.py record <map> <scenario> <demo> [--bots 24] [--minutes 15] [--chase 45] [--write DIR]
        Hosts a match of bots, and records it from a spectator who moves on to another pilot every
        --chase seconds, so that the demo's cockpit views are spread among them.
    media_farm.py summarize <demo> [--write DIR]
        Plays <demo> (in DIR/demos) through at 3x, and writes DIR/summaries/<demo>.jsonl.
    media_farm.py direct <summary> [--out shots.json] [--count 60]
        Scores the summary's moments and writes a shot list.
    media_farm.py shoot <demo> <shots.json> [--write DIR] [--out DIR] [--only KIND]
        Films each shot of the list as stills and clips.
    media_farm.py sheet <dir> [--columns 4]
        Draws contact sheets of the stills in <dir>, for review.

Stills are written at the window's drawable size, and also as 1920x1080 copies; clips at the
capture size, `cl_videoCapture*`. External shots hide the HUD; cockpit shots keep it in half of
them, and only from the cockpit of the pilot the recorder chased, whose HUD the demo carries.

Run it with the repo's venv, which has Pillow for the stills: `venv/bin/python3 -I`. Clips' stills
need ffmpeg.
"""

import argparse
import collections
import json
import math
import os
import random
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

ACES = '/usr/local/bin/aces'
WRITE = Path.home() / 'Coding/aces-sources/media/farm-w'

# the demo's frames, in milliseconds
TICK = 25

# the model of a client's entity, which the client game draws by the client's info
MODEL_CLIENT = 255


class Game:
    """The client, launched on a pipe, its console output read from a log as it is written."""

    def __init__(self, write, args, log):
        for name in ('aces', 'quetoo'):
            running = subprocess.run(['pgrep', '-x', name], capture_output=True, text=True).stdout.split()
            if running:
                sys.exit(f'{name} is running ({", ".join(running)}): someone is playing; not starting')

        self.log_path = Path(log)
        self.log = open(self.log_path, 'w')
        # our runs are no player's, so they report no session to the analytics
        self.proc = subprocess.Popen([ACES, '-w', str(write), '+set', 'cl_analyticsUrl', '0', '+game', 'aces', *args],
                                     stdin=subprocess.PIPE, stdout=self.log, stderr=subprocess.STDOUT,
                                     text=True)
        self.caffeinate = subprocess.Popen(['caffeinate', '-dims', '-w', str(self.proc.pid)])
        self.read = open(self.log_path, 'r', errors='replace')
        self.paused = False
        print(f'aces running as {self.proc.pid}, logging to {self.log_path}')

    def send(self, *commands):
        for command in commands:
            self.proc.stdin.write(command + '\n')
        self.proc.stdin.flush()

    def wait_for(self, pattern, timeout=60):
        """Reads the log on from where it was last read until a line matches `pattern`."""
        regex = re.compile(pattern)
        deadline = time.time() + timeout
        buffer = ''
        while time.time() < deadline:
            if self.proc.poll() is not None:
                sys.exit(f'aces exited with {self.proc.returncode}; see {self.log_path}')
            chunk = self.read.read()
            if chunk:
                buffer += chunk
                lines = buffer.split('\n')
                buffer = lines.pop()
                for line in lines:
                    match = regex.search(line)
                    if match:
                        return match
            else:
                time.sleep(.05)
        raise TimeoutError(f'no "{pattern}" in {timeout}s; see {self.log_path}')

    def pause(self, paused):
        if paused != self.paused:
            self.send('demoPause')
            self.paused = paused

    def quit(self):
        if self.proc.poll() is None:
            self.send('quit')
            try:
                self.proc.wait(timeout=30)
            except subprocess.TimeoutExpired:
                self.proc.kill()  # ours alone: the pid this launched
        self.caffeinate.wait()


def play_demo(write, demo, log):
    game = Game(write, ['+set', 's_volume', '0', '+demo', demo], log)
    game.wait_for(r'Demo playback controls', timeout=180)
    time.sleep(2)
    return game


# ---------------------------------------------------------------------------------------------- #
# record

def cmd_record(args):
    write = Path(args.write)
    (write / 'demos').mkdir(parents=True, exist_ok=True)
    game = Game(write, ['+set', 's_volume', '0',
                        '+set', 'sv_minClients', str(args.bots + 1), '+set', 'g_timeLimit', str(args.minutes),
                        '+set', 'g_scoreLimit', '0', '+set', 'g_objectiveLimit', '0', '+set', 'g_fragLimit', '0',
                        '+map', args.map, args.scenario], write / f'record-{args.demo}.log')
    try:
        game.wait_for(r'Client game initialized', timeout=300)
        time.sleep(10)  # the bots join, and the spectator settles on one to chase
        # the client refuses until it is in the level, which a first load of its ground delays, so ask until it takes
        deadline = time.time() + 300
        while True:
            game.send(f'record {args.demo}')
            try:
                game.wait_for(r'Recording to|Already recording', timeout=2)
                break
            except TimeoutError:
                if time.time() > deadline:
                    raise
        end = time.time() + args.minutes * 60 + 60
        next_chase = time.time() + args.chase
        while time.time() < end:
            try:
                game.wait_for(r'Time limit hit', timeout=5)
                time.sleep(15)  # the intermission
                break
            except TimeoutError:
                pass
            if time.time() >= next_chase:
                game.send('chaseNext')
                next_chase = time.time() + args.chase
        game.send('stop')
        game.wait_for(r'Stopped demo')
        print(f'{write / "demos" / (args.demo + ".demo")}')
    finally:
        game.quit()


# ---------------------------------------------------------------------------------------------- #
# summarize

def cmd_summarize(args):
    write = Path(args.write)
    name = Path(args.demo).stem
    (write / 'summaries').mkdir(parents=True, exist_ok=True)
    game = play_demo(write, name, write / f'summarize-{name}.log')
    try:
        game.send('demoSeek 0', f'demoSummary summaries/{name}.jsonl', 'demoPlaybackSpeed 5')
        game.wait_for(r'demoSummary: writing')
        match = game.wait_for(r'demoSummary: wrote (\d+) samples', timeout=3 * 3600)
        print(f'{write / "summaries" / (name + ".jsonl")}: {match.group(1)} samples')
    finally:
        game.quit()


# ---------------------------------------------------------------------------------------------- #
# the summary, read back

class Summary:
    """A summary's tracks: each entity's position over time, its model, and the match's events."""

    def __init__(self, path):
        self.header = None
        self.models = {}
        self.clients = {}  # client index -> (name, team, info), as last written
        self.names = {}  # name -> client index
        self.samples = []  # (t, {entity: (model, origin, angles)})
        self.chase = []  # (t, entity)
        self.prints = []  # (t, text)
        self.explosions = []  # (t, origin)
        self.events = []  # (t, entity, event, data)
        self.client_entity = {}  # client index -> the entity it is drawn as

        state = {}
        with open(path) as f:
            for line in f:
                try:
                    record = json.loads(line)
                except json.JSONDecodeError:
                    break  # a summary still being written ends mid-line
                if 'summary' in record:
                    self.header = record
                elif 'models' in record:
                    self.models.update({int(k): v for k, v in record['models'].items()})
                elif 'clients' in record:
                    for index, name, team, info in record['clients']:
                        self.clients[index] = (name, team, info)
                        self.names[strip(name)] = index
                elif 'entities' in record:
                    for number, model, client, x, y, z, p, yaw, r in record['entities']:
                        state[number] = (model, (x, y, z), (p, yaw, r))
                        if model == MODEL_CLIENT:
                            self.client_entity[client] = number
                    for number in record['gone']:
                        state.pop(number, None)
                    self.samples.append((record['t'], dict(state)))
                    self.chase.append((record['t'], record.get('chase', 0)))
                elif 'print' in record:
                    self.prints.append((record['t'], record['print']))
                elif 'explosion' in record:
                    self.explosions.append((record['t'], tuple(record['explosion'])))
                elif 'events' in record:
                    for number, event, data in record['events']:
                        self.events.append((record['t'], number, event, data))

        self.unitsPerMetre = self.header.get('unitsPerMetre', 1.) if self.header else 1.
        self.aircraft = self._aircraft()
        self.ground = self._ground()

    def _aircraft(self):
        """The entities that are clients in an aircraft: their model is the client's own (255), the
        aircraft the client's info names."""
        return {number for client, number in self.client_entity.items()
                if client in self.clients and self.clients[client][1]}  # a spectator has no team

    def client_of(self, number):
        return next((client for client, n in self.client_entity.items() if n == number), None)

    def _ground(self):
        """The fields: where aircraft appear and then crawl, rather than fly, for their first second.
        Returns the lowest field's height, and fills `fields` with every field's spots."""
        self.fields = []
        for number in self.aircraft:
            track = self.track(number)
            for i in range(len(track) - 10):
                t, origin, _, velocity = track[i]
                appeared = i == 0 or track[i - 1][0] < t - 500 or \
                    distance(track[i - 1][1], origin) > 150 * self.unitsPerMetre * (t - track[i - 1][0]) / 1000.
                if appeared and distance(origin, track[i + 10][1]) < 15 * self.unitsPerMetre:
                    self.fields.append(origin)
        return min((f[2] for f in self.fields), default=0.)

    def on_ground(self, origin):
        upm = self.unitsPerMetre
        return any(abs(origin[2] - f[2]) < 4 * upm and
                   math.hypot(origin[0] - f[0], origin[1] - f[1]) < 800 * upm for f in self.fields)

    def track(self, number):
        """The entity's samples, as (t, origin, angles, velocity in m/s)."""
        out = []
        previous = None
        for t, entities in self.samples:
            if number not in entities:
                previous = None
                continue
            _, origin, angles = entities[number]
            velocity = (0., 0., 0.)
            if previous and t > previous[0]:
                dt = (t - previous[0]) / 1000.
                velocity = tuple((origin[i] - previous[1][i]) / dt / self.unitsPerMetre for i in range(3))
                if length(velocity) > 150:  # a respawn, not a flight
                    velocity = (0., 0., 0.)
            out.append((t, origin, angles, velocity))
            previous = (t, origin)
        return out

    def entity_of(self, name):
        index = self.names.get(strip(name))
        return self.client_entity.get(index) if index is not None else None

    def name_of(self, number):
        client = self.clients.get(self.client_of(number))
        return strip(client[0]) if client else f'#{number}'

    def team_of(self, number):
        client = self.clients.get(self.client_of(number))
        return client[1] if client else ''

    def is_bomber(self, number):
        return self.aircraft_of(number).startswith(BOMBERS)

    def aircraft_of(self, number):
        """The aircraft and livery the client flies, the last field of its info: `sopwith-camel/aero148`."""
        client = self.clients.get(self.client_of(number))
        return client[2].split('\\')[-1] if client else ''

    def chased_at(self, t):
        best = 0
        for st, entity in self.chase:
            if st > t:
                break
            best = entity
        return best


def strip(name):
    return re.sub(r'\^\d', '', name).strip()


def distance(a, b):
    return math.sqrt(sum((a[i] - b[i]) ** 2 for i in range(3)))


def length(v):
    return math.sqrt(sum(c * c for c in v))


# ---------------------------------------------------------------------------------------------- #
# direct

def moments(summary):
    """Scores what happens, as (score, kind, t, subject, extra)."""
    upm = summary.unitsPerMetre
    found = []
    tracks = {n: summary.track(n) for n in summary.aircraft}

    # positions on a 1 s grid, for the furballs and close passes
    grid = collections.defaultdict(dict)
    for n, track in tracks.items():
        for t, origin, angles, velocity in track:
            grid[t // 1000 * 1000].setdefault(n, (origin, velocity))

    # furballs: many aircraft of both teams close together, high or low
    for t, positions in grid.items():
        for n, (origin, _) in positions.items():
            near = [m for m, (o, _) in positions.items() if distance(o, origin) < 400 * upm]
            teams = {summary.team_of(m) for m in near}
            if len(near) >= 5 and len(teams) >= 2:
                height = (origin[2] - summary.ground) / upm
                kind = 'furball-low' if height < 350 else 'furball-high'
                found.append((len(near) * 10, kind, t, n, {'count': len(near), 'height': round(height)}))

    # close passes: two aircraft within 30 m, closing fast
    for t, positions in grid.items():
        numbers = sorted(positions)
        for i, a in enumerate(numbers):
            for b in numbers[i + 1:]:
                (oa, va), (ob, vb) = positions[a], positions[b]
                if distance(oa, ob) < 30 * upm and length([va[k] - vb[k] for k in range(3)]) > 30:
                    found.append((60, 'close-pass', t, a, {'other': b}))

    for n, track in tracks.items():
        for i in range(1, len(track) - 1):
            t, origin, angles, velocity = track[i]
            speed = length(velocity)
            height = (origin[2] - summary.ground) / upm
            dyaw = (track[i + 1][2][1] - track[i - 1][2][1] + 540) % 360 - 180
            dt = (track[i + 1][0] - track[i - 1][0]) / 1000.
            yaw_rate = abs(dyaw) / dt if dt > 0 else 0

            # wingovers and hard turns: steeply banked, not rolled over, turning fast
            if speed > 25 and 60 < abs(angles[2]) < 120 and yaw_rate > 20 and height > 100:
                found.append((40 + min(yaw_rate, 60) / 2, 'wingover', t, n, {'bank': round(angles[2])}))

            if not summary.on_ground(origin):
                continue

            # takeoff rolls: on the field, gathering speed
            previous_speed = length(track[i - 1][3])
            if 12 < speed < 30 and speed > previous_speed:
                found.append((35, 'takeoff', t, n, {'speed': round(speed)}))

            # on the field, standing or just rolling: the bots take off as soon as they spawn
            if speed < 6:
                found.append((20, 'parked', t, n, {}))

    # balloons: an aircraft closing on one, within 800 m and heading at it
    balloons = {n for _, entities in summary.samples for n, (model, _, _) in entities.items()
                if 'balloon' in summary.models.get(model, '')}
    for b in balloons:
        for t, positions in grid.items():
            entities = next((e for st, e in summary.samples if st >= t), {})
            if b not in entities:
                continue
            bo = entities[b][1]
            for n, (origin, velocity) in positions.items():
                to = [bo[k] - origin[k] for k in range(3)]
                d = length(to)
                if 150 * upm < d < 800 * upm and length(velocity) > 20:
                    cos = sum(to[k] * velocity[k] for k in range(3)) / (d * length(velocity))
                    if cos > .95:
                        found.append((55, 'balloon', t, n, {'balloon': b}))

    # bombers aloft, the more so with fighters about them: escorts and attackers
    for t, positions in grid.items():
        if t % 5000:
            continue
        for n, (origin, velocity) in positions.items():
            if not summary.is_bomber(n) or summary.on_ground(origin) or length(velocity) < 20:
                continue
            near = [m for m, (o, _) in positions.items() if m != n and distance(o, origin) < 300 * upm]
            found.append((30 + 15 * len(near), 'bomber', t, n, {'near': len(near)}))

    # kills: an obituary names the victim, and the killer when there is one
    for t, text in summary.prints:
        names = [name for name in summary.names if name and name in strip(text)]
        names.sort(key=lambda name: strip(text).index(name))
        if not names:
            continue
        victim = summary.entity_of(names[0])
        killer = summary.entity_of(names[1]) if len(names) > 1 else None
        if victim in summary.aircraft:
            found.append((70 if killer else 45, 'kill', t, victim, {'killer': killer, 'text': strip(text)}))

    return found


# how many moments of each kind a shot list takes, at --count 30
QUOTAS = {'furball-high': 5, 'furball-low': 5, 'kill': 5, 'wingover': 4, 'close-pass': 3,
          'balloon': 3, 'takeoff': 3, 'parked': 2, 'bomber': 5}

# the aircraft that the director films as bombers, by the name in a client's info
BOMBERS = ('gotha', 'handley')


def pick(found, count, spacing=30000):
    """The best moments of each kind, as many as its quota scaled to `count`: no two of a kind
    within `spacing` ms of each other, nor of one subject, and no subject twice within 8 s."""
    found.sort(key=lambda m: -m[0])
    chosen = []
    scale = count / sum(QUOTAS.values())
    for kind, quota in QUOTAS.items():
        taken = 0
        for moment in (m for m in found if m[1] == kind):
            score, _, t, subject, extra = moment
            if taken >= max(1, round(quota * scale)):
                break
            if any((c[1] == kind and (abs(t - c[2]) < spacing or c[3] == subject)) or
                   (c[3] == subject and abs(t - c[2]) < 8000) for c in chosen):
                continue
            chosen.append(moment)
            taken += 1
    return sorted(chosen, key=lambda m: m[2])


def cameras(summary, kind, t, subject, extra, rng):
    """The camera setups that suit a moment, as demoCamera argument lists, with whether each is
    a cockpit shot."""
    upm = summary.unitsPerMetre
    external = []
    if kind in ('furball-high', 'furball-low'):
        external = [['follow', subject, 0, 8, 25], ['follow', subject, 150, 10, 45],
                    ['follow', subject, rng.choice([60, 300]), 25, 70]]
    elif kind == 'wingover':
        external = [['follow', subject, 90 if extra['bank'] > 0 else 270, 5, 20],
                    ['follow', subject, 200, -5, 25]]
    elif kind == 'takeoff':
        external = [['follow', subject, 90, 3, 25], ['follow', subject, 270, 3, 25],
                    ['follow', subject, 160, 2, 30]]
    elif kind == 'parked':
        external = [['follow', subject, 135, 8, 14, 6], ['follow', subject, 225, 5, 12]]
    elif kind == 'close-pass':
        external = [['follow', extra['other'], 180, 0, 40], ['follow', subject, 0, 5, 20]]
    elif kind == 'kill':
        killer = extra.get('killer')
        external = [['follow', subject, 20, 10, 30]]
        if killer:
            external.append(['follow', killer, 0, 6, 15])
    elif kind == 'balloon':
        external = [['follow', subject, 0, 12, 25]]
    elif kind == 'bomber':
        # from close off a rear quarter, a little above: from far behind, a bomber is a dark sliver
        external = [['follow', subject, 35, 8, 40], ['follow', subject, 100, 0, 55],
                    ['follow', subject, 200, -12, 50]]

    # a takeoff, a pass, a turn, a fight and a bomber are each filmed going by, too
    if kind in ('takeoff', 'close-pass', 'wingover', 'furball-high', 'furball-low', 'bomber', 'balloon'):
        external.append(['cinema', subject])

    shots = [(camera, False) for camera in external]

    # from the cockpit, when the demo's recorder chased this pilot then, whose view and HUD it holds
    if kind in ('furball-high', 'furball-low', 'balloon', 'kill', 'wingover') and \
            summary.chased_at(t) == subject:
        shots.append((['player'], True))
    return shots


def cmd_direct(args):
    summary = Summary(args.summary)
    rng = random.Random(args.seed)
    chosen = pick(moments(summary), args.count)
    shots = []
    for score, kind, t, subject, extra in chosen:
        lead = {'kill': 3000, 'takeoff': 1000, 'parked': 0}.get(kind, 1500)
        for i, (camera, cockpit) in enumerate(cameras(summary, kind, t, subject, extra, rng)):
            shots.append({
                'id': f'{t // 1000:04d}-{kind}-{re.sub(r"[^A-Za-z0-9]", "", summary.name_of(subject).replace("[BOT]", "").replace("[AI]", ""))}-{i}',
                'kind': kind, 'time': max(0, t - lead), 'moment': t, 'subject': subject,
                'pilot': summary.name_of(subject), 'aircraft': summary.aircraft_of(subject),
                'camera': camera, 'cockpit': cockpit,
                'hud': cockpit and rng.random() < .5,
                'clip': kind not in ('parked',), 'extra': extra,
            })
    out = Path(args.out or Path(args.summary).with_suffix('.shots.json'))
    out.write_text(json.dumps(shots, indent=1))
    kinds = collections.Counter(s['kind'] for s in shots)
    print(f'{out}: {len(shots)} shots of {len(chosen)} moments: {dict(kinds)}')


# ---------------------------------------------------------------------------------------------- #
# shoot

def camera_command(camera):
    return 'demoCamera ' + ' '.join(str(c) for c in camera)


def hd_copy(src, dst):
    from PIL import Image
    image = Image.open(src)
    if image.size != (1920, 1080):
        image = image.resize((1920, 1080), Image.LANCZOS)
    image.save(dst, quality=92)


def cmd_shoot(args):
    write = Path(args.write)
    shots = json.loads(Path(args.shots).read_text())
    if args.only:
        shots = [s for s in shots if s['kind'] == args.only]
    out = Path(args.out)
    (out / 'stills').mkdir(parents=True, exist_ok=True)
    (out / 'clips').mkdir(parents=True, exist_ok=True)

    name = Path(args.demo).stem
    game = play_demo(write, name, out / 'shoot.log')
    try:
        game.send('cg_drawCrosshair 0', 'cg_notifyLines 0', 'cg_drawFps 0', 'demoPlaybackSpeed 3')
        game.pause(True)

        # the first seek reads the demo's config strings, and lands a beat late; let it land first
        if shots:
            game.send(f'demoSeek {shots[0]["moment"]}')
            time.sleep(2)

        for n, shot in enumerate(shots):
            print(f'[{n + 1}/{len(shots)}] {shot["id"]}: {camera_command(shot["camera"])}')
            hud = shot['hud']
            game.send(f'cg_drawHud {1 if hud else 0}', camera_command(shot['camera']))

            # the cinema camera takes its stand as the subject comes, so it is filmed going by, and
            # its stills are taken from the clip as it passes
            cinema = shot['camera'][0] == 'cinema'

            # stills: the moment and two beats after it. An external camera freezes the frame; the
            # recorded view leaves the demo's transport controls up while it is paused, so it
            # creeps through at a quarter speed instead
            for k, offset in enumerate(() if cinema else (0, 600, 1500)):
                game.send(f'demoSeek {shot["moment"] + offset}')
                if shot['cockpit']:
                    game.send('demoPlaybackSpeed 0')
                    game.pause(False)
                time.sleep(.8)  # the seek lands, and the camera settles on the frame it shows
                game.send('r_screenshot')
                if shot['cockpit']:
                    game.pause(True)
                match = game.wait_for(r'Saved (screenshots/\S+)')
                src = write / match.group(1)
                dst = out / 'stills' / f'{shot["id"]}-{k}.jpg'
                shutil.move(src, out / 'stills' / f'{shot["id"]}-{k}-4k.jpg')
                hd_copy(out / 'stills' / f'{shot["id"]}-{k}-4k.jpg', dst)

            # the clip: from the lead-in, through the moment, at half speed where it is quick
            if (shot['clip'] and not args.stills) or cinema:
                slow = shot['kind'] in ('kill', 'close-pass', 'wingover') and not cinema
                seconds = 6 if slow else 8
                game.send(f'demoSeek {shot["time"]}', f'demoPlaybackSpeed {1 if slow else 3}')
                time.sleep(.5)
                if cinema:
                    game.send(camera_command(shot['camera']))  # its stand, from where the seek put the subject
                    time.sleep(.3)
                game.send(f'startCapture farm-{shot["id"]}')
                game.wait_for(r'Video capture started')
                game.pause(False)
                time.sleep(seconds)
                game.pause(True)
                game.send('stopCapture')
                match = game.wait_for(r'Video capture written to (\S+)', timeout=120)
                clip = out / 'clips' / f'{shot["id"]}.mp4'
                shutil.move(write / match.group(1), clip)
                if cinema:
                    for k, at in enumerate((1.8, 2.4, 3.0)):
                        subprocess.run(['ffmpeg', '-loglevel', 'error', '-y', '-ss', str(at), '-i', str(clip),
                                        '-frames:v', '1', '-q:v', '2', str(out / 'stills' / f'{shot["id"]}-{k}.jpg')])

        (out / 'shots.json').write_text(json.dumps(shots, indent=1))
    finally:
        game.quit()


# ---------------------------------------------------------------------------------------------- #
# sheet

def cmd_sheet(args):
    from PIL import Image, ImageDraw
    stills = sorted(p for p in Path(args.dir).glob('stills/*.jpg') if not p.stem.endswith('-4k'))
    columns, width = args.columns, 480
    height = width * 9 // 16
    per_sheet = columns * 6
    for s in range(0, len(stills), per_sheet):
        batch = stills[s:s + per_sheet]
        rows = (len(batch) + columns - 1) // columns
        sheet = Image.new('RGB', (columns * width, rows * (height + 18)), 'white')
        draw = ImageDraw.Draw(sheet)
        for i, path in enumerate(batch):
            image = Image.open(path).resize((width, height))
            x, y = (i % columns) * width, (i // columns) * (height + 18)
            sheet.paste(image, (x, y))
            draw.text((x + 4, y + height + 3), path.stem, fill='black')
        dst = Path(args.dir) / f'sheet-{s // per_sheet:02d}.jpg'
        sheet.save(dst, quality=80)
        print(dst)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest='command', required=True)

    p = sub.add_parser('record')
    p.add_argument('map')
    p.add_argument('scenario')
    p.add_argument('demo')
    p.add_argument('--bots', type=int, default=24)
    p.add_argument('--minutes', type=int, default=15)
    p.add_argument('--chase', type=int, default=45, help='seconds on each pilot')
    p.add_argument('--write', default=str(WRITE))
    p.set_defaults(func=cmd_record)

    p = sub.add_parser('summarize')
    p.add_argument('demo')
    p.add_argument('--write', default=str(WRITE))
    p.set_defaults(func=cmd_summarize)

    p = sub.add_parser('direct')
    p.add_argument('summary')
    p.add_argument('--out')
    p.add_argument('--count', type=int, default=30)
    p.add_argument('--seed', type=int, default=1917)
    p.set_defaults(func=cmd_direct)

    p = sub.add_parser('shoot')
    p.add_argument('demo')
    p.add_argument('shots')
    p.add_argument('--write', default=str(WRITE))
    p.add_argument('--out', required=True)
    p.add_argument('--only')
    p.add_argument('--stills', action='store_true', help='stills only, no clips')
    p.set_defaults(func=cmd_shoot)

    p = sub.add_parser('sheet')
    p.add_argument('dir')
    p.add_argument('--columns', type=int, default=4)
    p.set_defaults(func=cmd_sheet)

    args = parser.parse_args()
    args.func(args)


if __name__ == '__main__':
    main()
