#!/usr/bin/env python3
"""
check_published_maps.py - check that the engine loads the maps that players download

An engine loads the BSPs of one version alone, `BSP_VERSION`, and lists no others. A release that raises it is of no
use to anyone until the maps are baked again and published, which happens in another repository. This reads each
map's version from where the installer downloads it, and fails if any is not the engine's.

Usage:
    check_published_maps.py [--version N] <url>/<game> [...]

for example `check_published_maps.py https://quetoo-data.s3.amazonaws.com/default`, which holds `manifest.mf` and what it
lists. Only the few kilobytes of each map that say its version are downloaded.
"""

import argparse
import concurrent.futures
import io
import re
import struct
import sys
import urllib.request
import zipfile
from pathlib import Path

HEADER = Path(__file__).resolve().parents[1] / "collision" / "cm_bsp.h"


def engine_version(header=HEADER):
  """The BSP version that the engine loads, from its source."""
  match = re.search(r"^#define\s+BSP_VERSION\s+(\d+)", header.read_text(), re.M)
  if not match:
    sys.exit(f"{header} defines no BSP_VERSION")
  return int(match[1])


class Remote(io.RawIOBase):
  """A file on a server, read by ranges, so that a zip's directory and one member's start are all that is fetched."""

  def __init__(self, url, size):
    self.url, self.size, self.at = url, size, 0

  def readable(self):
    return True

  def seekable(self):
    return True

  def tell(self):
    return self.at

  def seek(self, offset, whence=io.SEEK_SET):
    self.at = {io.SEEK_SET: 0, io.SEEK_CUR: self.at, io.SEEK_END: self.size}[whence] + offset
    return self.at

  def readinto(self, buffer):
    end = min(self.at + len(buffer), self.size)
    if end <= self.at:
      return 0
    request = urllib.request.Request(self.url, headers={"Range": f"bytes={self.at}-{end - 1}"})
    with urllib.request.urlopen(request, timeout=30) as response:
      data = response.read()
    buffer[:len(data)] = data
    self.at += len(data)
    return len(data)


def published_maps(base):
  """The maps that the game at `base` publishes, each its URL and its size, from its manifest."""
  with urllib.request.urlopen(f"{base}/manifest.mf", timeout=30) as response:
    lines = response.read().decode().splitlines()
  found = [line.split(maxsplit=2) for line in lines]
  return [(f"{base}/{f[2]}", int(f[1])) for f in found if len(f) == 3 and re.fullmatch(r"map-[^/]*\.pk3", f[2])]


def map_versions(item):
  """The version of each BSP in the map at a URL, by its name."""
  url, size = item
  with zipfile.ZipFile(io.BufferedReader(Remote(url, size), 65536)) as pk3:
    versions = {}
    for name in pk3.namelist():
      if name.endswith(".bsp"):
        with pk3.open(name) as bsp:
          versions[name] = struct.unpack("<4si", bsp.read(8))[1]
    return url, versions


def main():
  parser = argparse.ArgumentParser(description="Check that the engine loads the maps that players download.")
  parser.add_argument("games", nargs="+", metavar="URL", help="a game's published data, which holds its manifest.mf")
  parser.add_argument("--version", type=int, help="the BSP version to expect, in place of the engine's own")
  args = parser.parse_args()

  expected = args.version or engine_version()
  wrong = total = 0

  for base in args.games:
    maps = published_maps(base.rstrip("/"))
    if not maps:
      print(f"{base} publishes no maps", file=sys.stderr)
      wrong += 1
      continue
    with concurrent.futures.ThreadPoolExecutor(8) as pool:
      for url, versions in pool.map(map_versions, maps):
        total += 1
        for name, version in versions.items():
          if version != expected:
            print(f"{url}: {name} is version {version}", file=sys.stderr)
            wrong += 1
        if not versions:
          print(f"{url} holds no BSP", file=sys.stderr)
          wrong += 1

  if wrong:
    print(f"The engine loads BSP version {expected}, and players would get {wrong} maps that it cannot load.\n"
          "Bake the maps again, and publish them, before this is released.", file=sys.stderr)
    return 1

  print(f"All {total} published maps are BSP version {expected}, which the engine loads.")
  return 0


if __name__ == "__main__":
  sys.exit(main())
