"""terrainfu rails: how a railway is drawn, on the ground and on the chart.

A map's railway is a mask over the terrain map's extent, `<map>-rails.png`: white, the track's middle, a line two of the terrain
map's pixels wide. Its lines are found as the roads' are (`roadwidths.road_lines`: the mask thinned at its own pixels, its spurs
pruned, its bends smoothed), and a single track is drawn about them, at the ground's texels:

  the bed        pale grey ballast 5 units wide, over the fields, standing a little above them
  the sleepers   their ends and the rails, a dark band down the middle of it, about 2.2 wide
  a road         painted after it, so that where a road crosses, the track is a road's pale crossing

A texel of the ground is 1.5 to 2.4 units, so the bed is two or three texels and the sleepers one or two, and a rail cannot be told from a
sleeper: a pale line with a dark core, which is what a track is from the air at a few hundred units. Both are laid at their full
colour, as ballast is one stone all along the line: the field that they lie on does not tint them, but at the soft edge of the texels.

On the chart a railway is a heavy black line with a cross-tie every few pixels, as a trench map's railways are.
"""
import numpy as np

# how wide the bed is, the sleepers (and the rails among them) are, and how far the bed stands over the ground, in units
BALLAST = 5.0
SLEEPERS = 2.2
BED = 0.3
# the bed's colour, the sleepers', and how far snow whitens the bed: a train keeps its line clear, but a bed in snow is paler
BALLAST_COLOUR = (158, 154, 146)
SLEEPER_COLOUR = (50, 45, 40)
SNOW_SHARE = 0.3
# the chart's line is this many of its pixels wide, its cross-ties this many apart along it, and reach this many to each side
CHART_LINE = 1.8
CHART_TIES = 6.0
CHART_REACH = 2.4
# the lines are sampled this far apart, in units
STEP = 0.5


def lines(mask, size: float):
  """The railway's lines, from its mask over `size` units: each a numpy array of points in units (x east, y north), from end to
  end. A line that a loop makes of itself, or that has a junction, is cut where the graph cuts it, into edges."""
  from .roadwidths import road_lines
  g, _ = road_lines(np.asarray(mask, dtype=np.float32), size)
  return [edge.pts for edge in g.edges.values() if len(edge.pts) >= 2]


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


def distance(points, pixels: int, size: float, reach: float):
  """How far each texel of a ground `pixels` across is from the nearest of `points`, in units, up to `reach`: beyond it, `reach` and a
  texel."""
  from scipy import ndimage
  from scipy.spatial import cKDTree
  texel = size / pixels
  out = np.full((pixels, pixels), reach + texel, dtype=np.float32)
  if not len(points):
    return out
  rows = np.clip(((size / 2 - points[:, 1]) / texel).astype(int), 0, pixels - 1)
  cols = np.clip(((points[:, 0] + size / 2) / texel).astype(int), 0, pixels - 1)
  marked = np.zeros((pixels, pixels), dtype=bool)
  marked[rows, cols] = True
  near = ndimage.binary_dilation(marked, iterations=int(np.ceil(reach / texel)) + 1)
  del marked
  band = np.flatnonzero(near.ravel())
  del near
  r, c = np.unravel_index(band, (pixels, pixels))
  x = -size / 2 + (c + 0.5) * texel
  y = size / 2 - (r + 0.5) * texel
  d, _ = cKDTree(points).query(np.column_stack((x, y)))
  out.ravel()[band] = np.minimum(d, reach + texel).astype(np.float32)
  return out


class Rails:
  """A railway drawn at a ground's texels: `bed` and `sleepers`, how much of each texel they cover, from 0 to 1, and `raised`, the
  bed's height over the ground, in units, softened over a texel. Built from the railway's mask over `size` units, and `pixels`
  across, which is the ground's."""

  def __init__(self, mask, size: float, pixels: int):
    from scipy.ndimage import gaussian_filter
    from .ground import cover
    self.lines = lines(mask, size)
    points, _ = sampled(self.lines)
    texel = size / pixels
    d = distance(points, pixels, size, BALLAST / 2 + 2 * texel)
    self.bed = cover(d, BALLAST / 2, texel)
    self.sleepers = cover(d, SLEEPERS / 2, texel)
    del d
    self.raised = gaussian_filter(self.bed, 1.0).astype(np.float32) * np.float32(BED)

  def __bool__(self):
    return bool(self.lines)


def paint(rails: Rails, colour, snow: float = 0.0, white=(1.0, 1.0, 1.0)):
  """Lays the bed and the sleepers over `colour`, in place: an array of RGB from 0 to 1. `snow`, from 0 to 1, whitens the bed."""
  ballast = np.asarray(BALLAST_COLOUR, dtype=np.float32) / 255.0
  sleepers = np.asarray(SLEEPER_COLOUR, dtype=np.float32) / 255.0
  if snow:
    ballast = ballast + (np.asarray(white, dtype=np.float32) - ballast) * SNOW_SHARE * snow
  colour += (ballast - colour) * rails.bed[..., None]
  colour += (sleepers - colour) * rails.sleepers[..., None]


def chart_lines(rails_mask, cv, grain, rgb, ink_colour):
  """The railway on a chart: a heavy black line and a cross-tie every few of the chart's pixels, drawn over its `rgb`. `cv` is the
  chart's canvas, which knows the units to a pixel; `grain` its paper's, as the other inks have it."""
  from PIL import Image, ImageDraw
  from .chart import ink
  span = cv.size
  g = lines(rails_mask, span)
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
