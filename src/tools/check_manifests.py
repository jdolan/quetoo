#!/usr/bin/env python3
"""
check_manifests.py - check that each map's manifest names only files that are there

quemap lists what a map uses in maps/<name>.mf, within its map-<name>.pk3. A client asks its server for each file there
that it does not have, at every load. So a texture that is renamed, removed or converted to another format leaves every
map that names it to be packaged again, in the same release. This names those maps and the files, and fails if there are
any.

Usage:
    check_manifests.py GAME [BASE ...]

for example `check_manifests.py target/ctf target/default`, where GAME is the directory whose map-*.pk3 are checked, and
BASE any other that the game falls back to.
"""

import argparse
import sys
import zipfile
from pathlib import Path


def manifests(game):
  """The files that each map of the directory `game` lists, by the map's name."""
  maps = {}
  for pk3 in sorted(Path(game).glob("map-*.pk3")):
    name = pk3.stem[len("map-"):]
    with zipfile.ZipFile(pk3) as archive:
      lines = archive.read(f"maps/{name}.mf").decode("utf-8").splitlines()
    maps[name] = [fields[2] for fields in (line.split(None, 2) for line in lines) if len(fields) == 3]
  return maps


def missing(game, bases=()):
  """The files that each map lists and that no directory or pk3 holds, by the map's name. Maps that lack none are left out."""
  directories = [Path(d) for d in (game, *bases)]
  archived = set()
  for directory in directories:
    for pk3 in directory.glob("*.pk3"):
      with zipfile.ZipFile(pk3) as archive:
        archived.update(archive.namelist())

  gone = {name: [p for p in paths if p not in archived and not any((d / p).is_file() for d in directories)]
          for name, paths in manifests(game).items()}
  return {name: paths for name, paths in gone.items() if paths}


def main():
  parser = argparse.ArgumentParser(description="Check that each map's manifest names only files that are there.")
  parser.add_argument("game", help="the game directory whose map-*.pk3 are checked, such as target/default")
  parser.add_argument("bases", nargs="*", help="the directories that the game falls back to")
  args = parser.parse_args()

  maps = manifests(args.game)
  if not maps:
    sys.exit(f"{args.game} holds no map-*.pk3")

  gone = missing(args.game, args.bases)
  for name, paths in gone.items():
    print(f"{name}: {len(paths)} files are gone")
    for path in paths:
      print(f"    {path}")
  print(f"{len(gone)} of {len(maps)} maps to package again")
  return 1 if gone else 0


if __name__ == "__main__":
  raise SystemExit(main())
