"""Divide a map between its teams, by the front painted across it: which holds the ground at each place.

No man's land, a front mask as `terrainfu front` draws and `terrainfu xcf` exports, cuts the map in two, and the
teams' aerodromes, in a scenario of the map, say whose each part is. The game reads the grid this writes to tell whose
ground an aircraft has come down on: a byte to a square, 0 in no man's land, 1 on team 1's ground and 2 on team 2's, as
`func_aerodrome_team1` and `func_aerodrome_team2` number them; its rows run from the north, and each from the west, over
the whole terrain, and there is nothing else in the file.

A front that does not cut the map cleanly in two, or an aerodrome on the other team's ground, is an error: there is
then no saying whose the ground is, and the painting is what must change.

It needs numpy, scipy and Pillow, as the other image subcommands do.
"""

import re
import sys

import numpy as np

from toolcommon import load_gray, load_rgb

# a part of the map this small, as a share of it, is a gap within no man's land, and not a team's ground
GAP = 0.002

# the colours of the picture: no man's land is left as the chart draws it
TEAM_COLORS = ((40, 90, 220), (210, 45, 40))
TEAM_OPACITY = 0.45


class TeamsError(ValueError):
  pass


def aerodromes(paths):
  """The teams' aerodromes in the scenarios at `paths`, each its team, its name, and its x and y."""
  found = []
  for path in paths:
    try:
      with open(path) as f:
        text = f.read()
    except OSError as e:
      raise TeamsError(f"cannot read scenario {path}: {e}") from e
    for body in re.findall(r"\{[^{}]*\}", text):
      keys = dict(re.findall(r'"([^"]*)"\s+"([^"]*)"', body))
      match = re.fullmatch(r"func_aerodrome_team([12])", keys.get("classname", ""))
      if match and "origin" in keys:
        x, y = (float(c) for c in keys["origin"].split()[:2])
        found.append((int(match[1]), keys.get("name", "an aerodrome"), x, y))
  return found


def teams(front, size, fields, cells=512, threshold=0.5):
  """The grid of `cells` squares a side over a terrain `size` units across: 0 in no man's land, where the `front` mask
  is at least `threshold`, and 1 and 2 on the ground of the team whose `fields` stand there, as `aerodromes` gives them."""
  from scipy import ndimage

  # the mask at the grid's squares, each at its middle
  at = (np.arange(cells) + 0.5) / cells
  rows, columns = (at * (n - 1) for n in front.shape)
  mask = ndimage.map_coordinates(front, np.meshgrid(rows, columns, indexing="ij"), order=1)

  # the parts that no man's land leaves, joined by their sides alone, so that none meets another at a corner
  parts, count = ndimage.label(mask < threshold)
  areas = np.bincount(parts.ravel(), minlength=count + 1) / parts.size
  whole = [n for n in range(1, count + 1) if areas[n] > GAP]
  if len(whole) != 2:
    raise TeamsError(f"the front leaves {len(whole)} parts of the map and not 2, of "
                     f"{', '.join(f'{areas[n]:.1%}' for n in whole)} of it: paint it from edge to edge, in one band")

  holders = {}
  for team, name, x, y in fields:
    column, row = int((x / size + 0.5) * cells), int((0.5 - y / size) * cells)
    if not (0 <= column < cells and 0 <= row < cells):
      raise TeamsError(f"{name}, at {x:g} {y:g}, lies outside the map")
    if parts[row, column] in whole:
      holders.setdefault(parts[row, column], {}).setdefault(team, []).append(name)

  for part in whole:
    held = holders.get(part, {})
    if not held:
      raise TeamsError(f"no team has an aerodrome in one of the two parts, {areas[part]:.1%} of the map")
    if len(held) > 1:
      raise TeamsError(f"both teams have aerodromes on one side of the front: {held[1][0]} and {held[2][0]}")
  owner = {part: next(iter(holders[part])) for part in whole}
  if owner[whole[0]] == owner[whole[1]]:
    raise TeamsError(f"team {owner[whole[0]]} has aerodromes on both sides of the front")

  grid = np.zeros((cells, cells), np.uint8)
  for part in whole:
    grid[parts == part] = owner[part]
  return grid


def picture(grid, chart, pixels=1024):
  """The chart with each team's ground washed in its colour, team 1's blue and team 2's red."""
  from PIL import Image

  base = np.asarray(Image.fromarray(np.rint(chart * 255.0).astype(np.uint8)).resize((pixels, pixels), Image.LANCZOS))
  held = np.asarray(Image.fromarray(grid).resize((pixels, pixels), Image.NEAREST))
  out = base.astype(np.float64)
  for team, color in enumerate(TEAM_COLORS, 1):
    out[held == team] = out[held == team] * (1.0 - TEAM_OPACITY) + np.array(color) * TEAM_OPACITY
  return Image.fromarray(np.rint(out).astype(np.uint8))


def add_arguments(p):
  p.add_argument("front", help="the front's mask, as `terrainfu xcf` exports it")
  p.add_argument("output", help="the grid to write, a byte to a square")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--scenario", metavar="ENT", action="append", required=True,
                 help="a scenario of the map, whose aerodromes say which side is whose; may be given again")
  p.add_argument("--cells", type=int, default=512, help="the grid's squares along each side (default 512)")
  p.add_argument("--picture", metavar="IMAGE", help="also paint the grid over --chart here, to be looked at")
  p.add_argument("--chart", metavar="IMAGE", help="the map's chart, for --picture")


def run(args) -> int:
  try:
    if bool(args.picture) != bool(args.chart):
      raise TeamsError("--picture and --chart go together")
    grid = teams(load_gray(args.front, TeamsError), args.size, aerodromes(args.scenario), args.cells)
    with open(args.output, "wb") as f:
      f.write(grid.tobytes())
    if args.picture:
      picture(grid, load_rgb(args.chart, TeamsError)).save(args.picture)
  except (TeamsError, OSError) as e:
    print(f"terrainfu teams: {e}", file=sys.stderr)
    return 1
  share = [float((grid == team).mean()) for team in range(3)]
  print(f"terrainfu teams: wrote {args.output}, {args.cells} x {args.cells}: team 1 holds {share[1]:.0%} of the map, "
        f"team 2 {share[2]:.0%}, and no man's land is {share[0]:.0%}", file=sys.stderr)
  return 0
