"""terrainfu rails: how a railway is drawn, on the ground and on the chart.

A map's railway is a set of lines, and they are what the trains drive: `scenarios/<map>/_rails.ent`, the `path_corner`s of the
railway's net, whose straights between corners are the rails, dead straight or an even curve, as a railway is. The ground, the chart
and the grass read them from there. Where a map has no such file yet, its lines are found from a mask over the terrain map's extent,
`<map>-rails.png`: white, the rails' middle, a line two of the terrain map's pixels wide (as the roads' are, `roadwidths.road_lines`:
the mask thinned at its own pixels, its spurs pruned, its bends smoothed), which follows the mask's steps a little; the mask is for what
must keep clear of the line, the woods, and the grass. A single line of rails is drawn about the lines, at the ground's texels:

  the bed        pale grey ballast 5 units wide, over the fields, standing a little above them
  the sleepers   their ends and the rails, a dark band down the middle of it, 3 wide
  a road         painted after it, so that where a road crosses, the rails are a road's pale crossing

A texel of the ground is 1.5 to 2.4 units, so the bed is two or three texels and the sleepers one or two, and a rail cannot be told from a
sleeper: a pale line with a dark core, which is what rails are from the air at a few hundred units. Both are laid at their full
colour, as ballast is one stone all along the line: the field that they lie on does not tint them, but at the soft edge of the texels.
Each texel holds how much of it the bed and the sleepers cover, counted in sixteen parts of it, each a soft step a part wide, so that the
core is as dark all along the line as it is wide, and does not come and go with where the line falls among the texels.

On the chart a railway is a heavy black line with a cross-tie every few pixels, as a trench map's railways are.
"""
import numpy as np

# how wide the bed is, the sleepers (and the rails among them) are, and how far the bed stands over the ground, in units
BALLAST = 5.0
SLEEPERS = 3.0
BED = 0.3
# the bed's colour, the sleepers', and how far snow whitens the bed: a train keeps its line clear, but a bed in snow is paler
BALLAST_COLOUR = (158, 154, 146)
SLEEPER_COLOUR = (50, 45, 40)
SNOW_SHARE = 0.3
# the chart's line is this many of its pixels wide, its cross-ties this many apart along it, and reach this many to each side
CHART_LINE = 1.8
CHART_TIES = 6.0
CHART_REACH = 2.4
# how far from a railway's rails nothing is built, in units: the half width of its bed, which the Ordnance Survey draws 13 across (blockfu, londonfu and roadnet)
KEEP_OFF = 7.0
# the lines are sampled this far apart, in units, and a texel is counted in this many parts to a side
STEP = 0.25
SUBSAMPLES = 4
# a railway's grass is kept off it as a road's is: its line is this many of the terrain map's pixels wide, as the roads' are
GRASS_KEEP = 2.0


def lines(mask, size: float):
  """The railway's lines, from its mask over `size` units: each a numpy array of points in units (x east, y north), from end to
  end. A line that a loop makes of itself, or that has a junction, is cut where the graph cuts it, into edges."""
  from .roadwidths import road_lines
  g, _ = road_lines(np.asarray(mask, dtype=np.float32), size)
  return [edge.pts for edge in g.edges.values() if len(edge.pts) >= 2]


def corner_lines(corners):
  """The lines that a railway's corners make: each a numpy array of points in units, from a corner nothing leads to (or, in a loop,
  any) along `target` to the last, which may be a corner that an earlier line has gone through, so that a junction is a point
  of two lines. The corners that share a name are one place, a junction, and each is gone through once."""
  by = {}
  for i, c in enumerate(corners):
    if c.name:
      by.setdefault(c.name, []).append(i)
  led_to = {c.target for c in corners if c.target}
  order = [i for i, c in enumerate(corners) if c.name not in led_to] + [i for i, c in enumerate(corners) if c.name in led_to]
  seen, out = set(), []
  for first in order:
    if first in seen:
      continue
    line, i = [], first
    while i is not None:
      c = corners[i]
      line.append((c.x, c.y))
      if i in seen:
        break
      seen.add(i)
      named = by.get(c.target, ())
      i = next((j for j in named if j not in seen), named[0] if named else None)
    if len(line) >= 2:
      out.append(np.array(line, dtype=np.float64))
  return out


def straights(path: str, error=ValueError):
  """The straights between the corners of a `_rails.ent`, which are what a train drives: [((x, y), (x, y))], one to each pair of corners in a line of `read`."""
  return [((float(a[0]), float(a[1])), (float(b[0]), float(b[1]))) for line in read(path, 0.0, error) for a, b in zip(line, line[1:])]


def strips(path: str, error=ValueError):
  """The strips that nothing is built in about a railway: [(a, b, half)], one to each of the `_rails.ent`'s straights, KEEP_OFF either side of it."""
  return [(a, b, KEEP_OFF) for a, b in straights(path, error)]


def without_comments(lines) -> str:
  """The text of a JSON file's `lines` without its `//` comments, which a file of rails' may have."""
  return "".join(line.split("//")[0] + "\n" if "//" in line and '"' not in line.split("//")[0][-1:] else line for line in lines)


def read_json(path: str, error=ValueError):
  """Lines that are given as points, not drawn: a JSON list of lines, each a list of [x, y] in units, or {"lines": that}, with `//` comments allowed.
  A railway taken from a survey, whose lines are already lines."""
  import json
  try:
    with open(path, encoding="utf-8") as f:
      data = json.loads(without_comments(f))
    data = data["lines"] if isinstance(data, dict) else data
    found = [np.array([(float(x), float(y)) for x, y in line], dtype=np.float64) for line in data]
  except (OSError, ValueError, KeyError, TypeError) as e:
    raise error(f"{path}: {e}") from e
  if not found or any(len(line) < 2 for line in found):
    raise error(f"{path}: no lines, or one of fewer than two points")
  return found


def read(path: str, size: float, error=ValueError):
  """A railway's lines from its file: the corners of a `_rails.ent` (the straights that a train drives), lines given as points (.json), or a mask
  over `size` units."""
  if str(path).endswith(".json"):
    return read_json(path, error)
  if str(path).endswith(".ent"):
    import mapfile
    from .roadnet import RoadnetError, parse_corners
    try:
      with open(path, encoding="utf-8") as f:
        corners = parse_corners(mapfile.parse_map(f.read()))
    except (OSError, mapfile.MapError, RoadnetError) as e:
      raise error(f"{path}: {e}") from e
    found = corner_lines(corners)
    if not found:
      raise error(f"{path}: no railway's corners, path_corner with an origin and a target")
    return found
  from toolcommon import load_gray
  return lines(load_gray(path, error), size)


def polylines(source, size: float):
  """A railway's lines, from `source`: its mask (a 2-D array, over `size` units) or the lines themselves."""
  if isinstance(source, np.ndarray) and source.ndim == 2:
    return lines(source, size)
  return [np.asarray(pts, dtype=np.float64) for pts in source]


def sampled(polylines, step: float = STEP):
  """The lines' points, `step` apart along them, as one array, and the direction of the line at each, as another."""
  points, tangents = [], []
  for pts in polylines:
    s = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))
    if s[-1] < 1e-9:
      continue
    t = np.linspace(0.0, s[-1], max(2, int(np.ceil(s[-1] / step)) + 1))
    x, y = np.interp(t, s, pts[:, 0]), np.interp(t, s, pts[:, 1])
    d = np.column_stack((np.gradient(x), np.gradient(y)))
    d /= np.maximum(np.linalg.norm(d, axis=1, keepdims=True), 1e-9)
    points.append(np.column_stack((x, y)))
    tangents.append(d)
  if not points:
    return np.zeros((0, 2)), np.zeros((0, 2))
  return np.vstack(points), np.vstack(tangents)


def coverages(points, pixels: int, size: float, halves):
  """How much of each texel of a ground `pixels` across lines about `points`, `half` units to each side of them, cover, from 0 to 1,
  for each of `halves`: the area of their overlap, counted in `SUBSAMPLES` squared parts of the texel, each a soft step as wide as a part, so
  that a line is as dark where it falls in the middle of a texel as where it falls between two."""
  from scipy import ndimage
  from scipy.spatial import cKDTree
  texel = size / pixels
  part = texel / SUBSAMPLES
  outs = [np.zeros((pixels, pixels), dtype=np.float32) for _ in halves]
  if not len(points):
    return outs
  rows = np.clip(((size / 2 - points[:, 1]) / texel).astype(int), 0, pixels - 1)
  cols = np.clip(((points[:, 0] + size / 2) / texel).astype(int), 0, pixels - 1)
  marked = np.zeros((pixels, pixels), dtype=bool)
  marked[rows, cols] = True
  near = ndimage.binary_dilation(marked, iterations=int(np.ceil(max(halves) / texel)) + 1)
  del marked
  band = np.flatnonzero(near.ravel())
  del near
  r, c = np.unravel_index(band, (pixels, pixels))
  tree = cKDTree(points)
  shares = [np.zeros(len(band), dtype=np.float32) for _ in halves]
  parts = (np.arange(SUBSAMPLES) + 0.5) / SUBSAMPLES - 0.5
  for dy in parts:
    for dx in parts:
      d, _ = tree.query(np.column_stack((-size / 2 + (c + 0.5 + dx) * texel, size / 2 - (r + 0.5 + dy) * texel)))
      for share, half in zip(shares, halves):
        share += np.clip((half - d) / part + 0.5, 0.0, 1.0)
  for out, share in zip(outs, shares):
    out.ravel()[band] = share / float(SUBSAMPLES * SUBSAMPLES)
  return outs


def raster(source, size: float, pixels: int, width: float):
  """A railway's lines drawn `width` pixels wide over an extent of `size` units, `pixels` across: an array from 0 to 1, soft at the
  edges, for what a railway keeps clear."""
  from PIL import Image, ImageDraw
  scale = 4
  canvas = Image.new("L", (pixels * scale, pixels * scale), 0)
  draw = ImageDraw.Draw(canvas)
  per = pixels * scale / size
  for pts in polylines(source, size):
    draw.line([((x + size / 2) * per, (size / 2 - y) * per) for x, y in pts], fill=255, width=max(1, int(round(width * scale))), joint="curve")
  return np.asarray(canvas.resize((pixels, pixels), Image.BOX), dtype=np.float32) / 255.0


class Rails:
  """A railway drawn at a ground's texels: `bed` and `sleepers`, how much of each texel they cover, from 0 to 1, and `raised`, the
  bed's height over the ground, in units, softened over a texel. Built from the railway's lines over `size` units (or its mask: see
  `polylines`), and `pixels` across, which is the ground's."""

  def __init__(self, source, size: float, pixels: int):
    from scipy.ndimage import gaussian_filter
    self.lines = polylines(source, size)
    points, _ = sampled(self.lines)
    self.bed, self.sleepers = coverages(points, pixels, size, (BALLAST / 2, SLEEPERS / 2))
    self.raised = gaussian_filter(self.bed, 1.0).astype(np.float32) * np.float32(BED)

  def __bool__(self):
    return bool(self.lines)

  def window(self, win):
    """The railway at a window's texels alone: views of its arrays, which are the whole picture's."""
    if win.whole:
      return self
    view = Rails.__new__(Rails)
    view.lines = self.lines
    view.bed, view.sleepers, view.raised = win.of(self.bed), win.of(self.sleepers), win.of(self.raised)
    return view


def paint(rails: Rails, colour, snow: float = 0.0, white=(1.0, 1.0, 1.0)):
  """Lays the bed and the sleepers over `colour`, in place: an array of RGB from 0 to 1. `snow`, from 0 to 1, whitens the bed."""
  ballast = np.asarray(BALLAST_COLOUR, dtype=np.float32) / 255.0
  sleepers = np.asarray(SLEEPER_COLOUR, dtype=np.float32) / 255.0
  if snow:
    ballast = ballast + (np.asarray(white, dtype=np.float32) - ballast) * SNOW_SHARE * snow
  colour += (ballast - colour) * rails.bed[..., None]
  colour += (sleepers - colour) * rails.sleepers[..., None]


def chart_lines(rails_source, cv, grain, rgb, ink_colour):
  """The railway on a chart: a heavy black line and a cross-tie every few of the chart's pixels, drawn over its `rgb`. `cv` is the
  chart's canvas, which knows the units to a pixel; `grain` its paper's, as the other inks have it. The railway is its lines, or its mask."""
  from PIL import Image, ImageDraw
  from .chart import ink
  span = cv.size
  g = polylines(rails_source, span)
  pixels = cv.pixels
  scale = 4
  canvas = Image.new("L", (pixels * scale, pixels * scale), 0)
  draw = ImageDraw.Draw(canvas)
  per = pixels * scale / span

  def at(p):
    return ((p[0] + span / 2) * per, (span / 2 - p[1]) * per)

  width = max(1, int(round(CHART_LINE * scale)))
  ties, reach = CHART_TIES * cv.mpp, CHART_REACH * cv.mpp
  for pts in g:
    draw.line([at(p) for p in pts], fill=255, width=width, joint="curve")
    s = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))
    for t in np.arange(ties / 2, s[-1], ties):
      i = min(int(np.searchsorted(s, t)), len(pts) - 1)
      j = max(i - 1, 0)
      d = pts[i] - pts[j]
      n = np.hypot(*d)
      if n < 1e-9:
        continue
      normal = np.array([-d[1], d[0]]) / n * reach
      draw.line([at(pts[i] + normal), at(pts[i] - normal)], fill=255, width=max(1, int(round(0.9 * scale))))
  line = np.asarray(canvas.resize((pixels, pixels), Image.LANCZOS), dtype=np.float32) / 255.0
  return ink(rgb, ink_colour, np.clip(line * 1.2, 0.0, 1.0), grain)
