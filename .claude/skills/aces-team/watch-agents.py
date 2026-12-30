#!/usr/bin/env python3
"""Waits until a command of any agent's session has run for more than ten minutes, then names it and exits.

  watch-agents.py [--minutes 10] [--seen FILE]

The coordinating session keeps this running in the background: its exit wakes the session, which raises the alarm with
Jay and starts it again. An agent that sits in a long command can't raise the alarm itself. --seen remembers the commands
already named, so that each is named once.

A command that waits for Jay's game to close, by tools/jay.sh, is late only once that many minutes have passed since the
game closed."""

import argparse
import glob
import json
import os
import re
import subprocess
import sys
import tempfile
import time

parser = argparse.ArgumentParser()
parser.add_argument('--minutes', type=float, default=10)
parser.add_argument('--seen', default=os.path.join(tempfile.gettempdir(), 'aces-watch-agents'))
args = parser.parse_args()


def sessions():
  """The name of each Claude Code session on this machine, by its process."""
  names = {}
  for path in glob.glob(os.path.expanduser('~/.claude/sessions/*.json')):
    try:
      with open(path) as f:
        session = json.load(f)
      names[session['pid']] = session.get('name') or 'session %d' % session['pid']
    except (OSError, ValueError, KeyError):
      pass
  return names


def minutes(elapsed):
  """The minutes in ps's elapsed time, [[days-]hours:]minutes:seconds."""
  days, _, clock = elapsed.rpartition('-')
  total = 0
  for part in clock.split(':'):
    total = total * 60 + int(part)
  return int(days or 0) * 1440 + total / 60


def commands():
  """Each shell command that a session is running: its key, its session's name, its minutes and its text."""
  names = sessions()
  listing = subprocess.run(['ps', '-Ao', 'pid=,ppid=,etime=,command='], capture_output=True, text=True, errors='replace').stdout
  for line in listing.splitlines():
    fields = line.split(None, 3)
    if len(fields) == 4 and fields[0].isdigit() and int(fields[1]) in names and 'shell-snapshots' in fields[3]:
      text = re.sub(r"^.*?&& eval '", '', fields[3], count=1)
      yield fields[0] + ' ' + text[:80], names[int(fields[1])], minutes(fields[2]), text[:200]


JAY = os.path.expanduser('~/Coding/aces-sources/tools/jay.sh')
played = 0

while True:
  if subprocess.run(['bash', JAY], capture_output=True).returncode == 0:
    played = time.time()
  waiting = time.time() - played < args.minutes * 60

  try:
    with open(args.seen) as f:
      seen = set(f.read().splitlines())
  except OSError:
    seen = set()
  late = [c for c in commands() if c[2] >= args.minutes and c[0] not in seen
          and not (waiting and 'jay.sh' in c[3])]
  if late:
    with open(args.seen, 'a') as f:
      for key, name, elapsed, text in late:
        f.write(key + '\n')
        print('ALARM: %s, %d minutes: %s' % (name, elapsed, text))
    sys.exit(0)
  time.sleep(20)
