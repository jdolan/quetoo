"""terrainfu roadwidths: how wide the roads of a map are painted, for `terrainfu ground` and `terrainfu roadnet`, which both take it.

A terrain map draws a road in whole texels, 4 to 8 units across each, wider than a road was, and varying along it by twice; and its
red keeps the corridor that the woods, the houses and the vehicles keep off. The ground paints its roads from their edge distances at
its own texels, so it can paint them narrower, and this is how: each road is drawn `back` or `main` units wide, half to each side of
roadnet's own line for it (the mask thinned, its spurs pruned, smoothed and centred on the painted road), so that the ground paints
what a vehicle drives, and `roadnet` reads the narrowed road as the painted one, and a lorry keeps its lane.

A branch of road is a main road if it is painted wider than `main_over` along most of it, and a back road if not, and a back road
whatever its width where most of it is a road that the `apart` map lacks, the aerodromes'. It is never painted wider than it is. A
village's square or a roundabout, a place twice as wide all round as the roads mostly are, is painted as it is drawn.
"""
import numpy as np

# the width that the verge and the ruts are drawn for: the roads as the terrain map draws them, cappy's, 11 units
ROAD_NOMINAL = 11.0
# a place that a disc this many times as wide as the map's roads mostly are fits in is a square or a roundabout, and is painted as it is
# drawn: a road that is merely wider than the rest is not
ROAD_SQUARE = 2.0
# a branch of road painted wider than this along most of it is a main road, if the map has roads of two widths
ROAD_MAIN_OVER = 12.0
# the lines are sampled this far apart, and the ground's texels are measured from them
SAMPLE = 0.25


class RoadWidths:
  """How wide the roads are painted, as `terrainfu ground --road-width` asks: `back` units for a back road and `main` for a
  main road. `apart`, a terrain map's red where the roads that are back roads whatever their width are, and the others are not,
  is at the terrain map's pixels, or None. A `main_over` of 0 makes every road a main road, for a map whose roads are all drawn
  alike."""

  def __init__(self, back: float, main: float = None, main_over: float = ROAD_MAIN_OVER, apart=None, square: float = ROAD_SQUARE):
    self.back = back
    self.main = back if main is None else main
    self.main_over = main_over
    self.apart = apart
    self.square = square


def apart_of(terrain_red, main_red):
  """The roads that a terrain map has and the map of main roads has not: the aerodromes', as 0 to 1 at its pixels."""
  return np.clip(np.asarray(terrain_red, dtype=np.float32) - np.asarray(main_red, dtype=np.float32), 0.0, 1.0)


def road_lines(edge, size: float):
  """roadnet's graph of the road that the signed distance `edge`, negative within it, encloses, its lines thinned, pruned of spurs,
  smoothed and centred on the road, and the fields that it was made from."""
  from . import roadnet
  pixels = edge.shape[0]
  fields = roadnet.Fields((-edge).astype(np.float32), np.full(edge.shape, 1e4, dtype=np.float32), size, pixels)
  g = roadnet.mask_graph(fields.inside > 0.0, fields)
  if g.edges:
    roadnet.prune_spurs(g)
    roadnet.contract(g)
    roadnet.smooth_edges(g)
    roadnet.centre_edges(g, fields)
  return g, fields


def branch_widths(g, fields, widths: RoadWidths, apart=None):
  """The width that each edge of `g` is painted, in units, by the painted road's own depth along it and `apart`, the map's
  aerodromes' roads at the ground's texels, if any."""
  out = {}
  for e, edge in g.edges.items():
    x, y = edge.pts[:, 0], edge.pts[:, 1]
    typical = 2.0 * float(np.median(fields.road(x, y)))
    width = widths.main if typical > widths.main_over else widths.back
    if apart is not None:
      rows = np.clip(((fields.size / 2 - y) / fields.texel).astype(int), 0, apart.shape[0] - 1)
      cols = np.clip(((x + fields.size / 2) / fields.texel).astype(int), 0, apart.shape[1] - 1)
      if float(np.mean(apart[rows, cols] > 0.3)) > 0.5:
        width = widths.back
    out[e] = min(width, max(typical, 1.0))
  return out


def narrowed_roads(edge, size: float, widths: RoadWidths, apart=None):
  """The edge distance of the roads painted as `widths` says, in units and negative within, and the width at each texel, about
  roadnet's lines for them: each texel's distance to the nearest of a line's points, less half that line's width. `edge` is the
  signed distance to the road as the terrain map draws it, `apart` the aerodromes' roads at the same texels, or None."""
  from scipy import ndimage
  from scipy.spatial import cKDTree
  pixels = edge.shape[0]
  texel = size / pixels
  nominal = np.full(edge.shape, ROAD_NOMINAL, dtype=np.float32)
  if not (edge < 0).any():
    return edge, nominal
  g, fields = road_lines(edge, size)
  if not g.edges:
    return edge, nominal
  by_edge = branch_widths(g, fields, widths, apart)
  usual = float(np.median(np.concatenate([fields.road(e.pts[:, 0], e.pts[:, 1]) for e in g.edges.values()])))
  points, wide = [], []
  for e, line in g.edges.items():
    pts = line.pts
    s = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))
    if s[-1] < 1e-9:
      continue
    t = np.linspace(0.0, s[-1], max(2, int(np.ceil(s[-1] / SAMPLE)) + 1))
    along = np.column_stack((np.interp(t, s, pts[:, 0]), np.interp(t, s, pts[:, 1])))
    # never wider than the road is where it narrows, its depth smoothed over some ten units so that a jog of the mask does not show
    local = 2.0 * ndimage.gaussian_filter1d(fields.road(along[:, 0], along[:, 1]), 10.0 / SAMPLE, mode="nearest")
    points.append(along)
    wide.append(np.minimum(by_edge[e], np.maximum(local, 1.0)).astype(np.float32))
  if not points:
    return edge, nominal
  # a junction is as wide as the widest road that meets it, as far from it as that road is wide
  P, W = np.vstack(points), np.concatenate(wide)
  tree = cKDTree(P)
  node_width = {}
  for n, ends in g.incident().items():
    node_width[n] = max((by_edge[e] for e, _ in ends if e in by_edge), default=0.0)
  for n, w in node_width.items():
    if w > 0:
      near = tree.query_ball_point(g.nodes[n], 1.5 * w)
      W[near] = np.maximum(W[near], w)
  # the texels near a line, measured exactly; the rest, from the texels the line passes through
  rows = np.clip(((size / 2 - P[:, 1]) / texel).astype(int), 0, pixels - 1)
  cols = np.clip(((P[:, 0] + size / 2) / texel).astype(int), 0, pixels - 1)
  marked = np.zeros(edge.shape, dtype=bool)
  marked[rows, cols] = True
  far = ndimage.distance_transform_edt(~marked).astype(np.float32) * np.float32(texel)
  del marked
  reach = float(W.max()) / 2.0 + max(8.0, 4.0 * texel)
  band = np.flatnonzero((far < reach).ravel())
  r, c = np.unravel_index(band, edge.shape)
  x, y = fields.xy(r, c)
  d, nearest = tree.query(np.column_stack((x, y)))
  out = far - np.float32(W.max()) / 2.0
  out.ravel()[band] = (d - W[nearest] / 2.0).astype(np.float32)
  width = nominal.copy()
  width.ravel()[band] = W[nearest]
  del far, r, c, x, y, d, nearest, band
  # a square is painted as it is drawn: a place that a disc `square` times as wide as the roads mostly are fits in, and the texels
  # that disc reaches
  inside = edge < 0
  half = widths.square * usual
  core = ndimage.distance_transform_edt(inside, sampling=texel) > half
  if core.any():
    squares = (ndimage.distance_transform_edt(~core, sampling=texel) <= half) & inside
    if apart is not None:
      squares &= ~ndimage.binary_dilation(apart > 0.3, iterations=max(1, int(round(half / texel))))
    out = np.where(squares, edge, out).astype(np.float32)
    width = np.where(squares, np.maximum(width, 2.0 * half), width).astype(np.float32)
  return out, width
