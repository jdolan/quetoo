"""terrainfu roadwidths: how wide the roads of a map are painted, for `terrainfu ground` and `terrainfu roadnet`, which both take it.

A terrain map draws a road in whole texels, 4 to 8 units across each, wider than a road was, and varying along it by twice; and its
red keeps the corridor that the woods, the houses and the vehicles keep off. The ground paints its roads from their edge distances at
its own texels, so it can paint them narrower, and this is how: each road is drawn `side` or `main` units wide, half to each side of
roadnet's own line for it (the mask thinned, its spurs pruned, smoothed and centred on the painted road), so that the ground paints
what a vehicle drives, and `roadnet` reads the narrowed road as the painted one, and a lorry keeps its lane.

A branch of road is a main road if it is painted wider than `main_over` along most of it, and a side road if not, and a side road
whatever its width where most of it is a road that the `apart` map lacks, the aerodromes'. It is never painted wider than it is. A
village's square or a roundabout, a place twice as wide all round as the roads mostly are, is painted as it is drawn.
"""
import numpy as np

# the width that the verge and the ruts are drawn for: the roads as the terrain map draws them, cappy's, 11 units
ROAD_NOMINAL = 11.0
# a place that a disc this many times as wide as the map's roads mostly are fits in is a square or a roundabout, and is painted as it is
# drawn: a road that is merely wider than the rest is not
ROAD_SQUARE = 2.0
# a branch of road painted wider than this along most of it is a main road, if the map has roads of two widths: its width as the terrain map draws it,
# which is wider than the road is painted. It is not blockfu's MAIN, the half width at which a London street keeps its lorries' lane clear, nor bridges'
# KINDS road, 8, the width of a main road as it is painted (`--road-width SIDE 8`) and so of the deck that carries it
ROAD_MAIN_OVER = 12.0
# the ground's pixels, which the road's width is measured at, as `terrainfu ground` paints it: every map's is this
ROAD_PIXELS = 8192
# a gap in the painted road narrower than this many texels is filled, as is a hole in it smaller than the main road's width squared
GAP_TEXELS = 3
# the lines are sampled this far apart, and the ground's texels are measured from them
SAMPLE = 0.25


class RoadWidths:
  """How wide the roads are painted, as `terrainfu ground --road-width` asks: `side` units for a side road and `main` for a
  main road. `apart`, a terrain map's red where the roads that are side roads whatever their width are, and the others are not,
  is at the terrain map's pixels, or None. A `main_over` of 0 makes every road a main road, for a map whose roads are all drawn
  alike."""

  def __init__(self, side: float, main: float = None, main_over: float = ROAD_MAIN_OVER, apart=None, square: float = ROAD_SQUARE):
    self.side = side
    self.main = side if main is None else main
    self.main_over = main_over
    self.apart = apart
    self.square = square


def apart_of(terrain_red, main_red):
  """The roads that a terrain map has and the map of main roads has not: the aerodromes', as 0 to 1 at its pixels."""
  return np.clip(np.asarray(terrain_red, dtype=np.float32) - np.asarray(main_red, dtype=np.float32), 0.0, 1.0)


def from_arguments(args, terrain, error, size: float = None):
  """What `--road-width`, `--road-main-over`, `--road-square` and `--main-roads` of a command ask for, over `terrain`, the terrain map as an array of
  red, green and blue, 0 to 1: the `RoadWidths`, and, given `size`, the terrain's extent in units, `deep_fields` of its roads at the ground's texels, which
  roadnet and bridges measure the roads' painted depth in. `(None, None)` where there is no --road-width. `error` is the command's own error class,
  raised for a width that is not above 0 and for a --main-roads map that is not as large as the terrain map."""
  road_width = getattr(args, "road_width", None)
  if not road_width:
    return None, None
  over, square = (getattr(args, "road_main_over", None), getattr(args, "road_square", None))
  over, square = ROAD_MAIN_OVER if over is None else over, ROAD_SQUARE if square is None else square
  if len(road_width) > 2 or min(road_width) <= 0 or over < 0:
    raise error("--road-width takes one or two widths larger than 0, and --road-main-over is 0 or more")
  apart = None
  if getattr(args, "main_roads", None):
    from toolcommon import load_rgb
    main = load_rgb(args.main_roads, error, "main roads' terrain map", np.float32)
    if main.shape != terrain.shape:
      raise error("--main-roads must be a terrain map as large as the terrain map")
    apart = apart_of(terrain[..., 0], main[..., 0])
    del main
  widths = RoadWidths(road_width[0], road_width[-1], over, apart, square)
  deep = None
  if size is not None:
    from .ground import road_edge_distance
    deep = deep_fields(road_edge_distance(terrain[..., 0], ROAD_PIXELS, size / ROAD_PIXELS), size)
  return widths, deep


def road_lines(red, size: float):
  """roadnet's graph of the roads that a terrain map's `red` draws, over `size` units, its lines thinned at the terrain map's own
  pixels, pruned of spurs, smoothed and centred on the road, and the fields that it was made from: roadnet makes the same, for the
  vehicles to drive, and so the ground paints about what they drive."""
  from . import roadnet
  from .ground import road_edge_distance
  pixels = red.shape[0]
  edge = road_edge_distance(np.asarray(red, dtype=np.float32), pixels, size / pixels)
  fields = roadnet.Distances((-edge).astype(np.float32), size, pixels)
  g = roadnet.mask_graph(fields.inside > 0.0, fields)
  if g.edges:
    roadnet.prune_spurs(g)
    roadnet.contract(g)
    roadnet.smooth_edges(g)
    roadnet.centre_edges(g, fields)
  return g, fields


def deep_fields(edge, size: float):
  """The road as the ground paints it, at its texels: `edge`, its signed distance to the road's edge, negative within, as the
  fields that `branch_widths` measures the road's depth in."""
  from . import roadnet
  return roadnet.Distances((-edge).astype(np.float32), size, edge.shape[0])


def branch_widths(g, deep, widths: RoadWidths):
  """The width that each edge of `g`, a graph of roads drawn on a terrain map, is painted, in units: by the painted road's depth
  along it, measured in `deep`, the road at the ground's texels, and `widths.apart`, the aerodromes' roads at the terrain map's pixels."""
  apart = widths.apart
  out = {}
  for e, edge in g.edges.items():
    x, y = edge.pts[:, 0], edge.pts[:, 1]
    typical = 2.0 * float(np.median(deep.road(x, y)))
    width = widths.main if typical > widths.main_over else widths.side
    if apart is not None:
      texel = deep.size / apart.shape[0]
      rows = np.clip(((deep.size / 2 - y) / texel).astype(int), 0, apart.shape[0] - 1)
      cols = np.clip(((x + deep.size / 2) / texel).astype(int), 0, apart.shape[1] - 1)
      if float(np.mean(apart[rows, cols] > 0.3)) > 0.5:
        width = widths.side
    out[e] = min(width, max(typical, 1.0))
  return out


def fill_slivers(out, texel: float, hole: float):
  """`out`, the edge distance of the painted roads, negative within, with each sliver of the ground between two bands of road filled,
  where two roads meet at a sharp angle or one bends: a gap narrower than `GAP_TEXELS` texels, and a hole of less than `hole` square
  units, which are seen from a low pass or from a lorry as a notch and a thin pale line beyond it, and are not road or ground."""
  from scipy import ndimage
  road = out < 0
  if not road.any():
    return out
  closed = ndimage.binary_closing(road, structure=ndimage.generate_binary_structure(2, 1), iterations=(GAP_TEXELS - 1) // 2)
  holes, count = ndimage.label(~closed)
  if count:
    area = np.bincount(holes.ravel(), minlength=count + 1) * texel * texel
    edge_labels = np.unique(np.concatenate((holes[0], holes[-1], holes[:, 0], holes[:, -1])))
    small = area < hole
    small[0] = False
    small[edge_labels] = False
    closed |= small[holes]
  del holes
  filled = closed & ~road
  if filled.any():
    out = np.where(filled, np.float32(-0.5 * texel), out).astype(np.float32)
  return out


def narrowed_roads(edge, red, size: float, widths: RoadWidths):
  """The edge distance of the roads painted as `widths` says, in units and negative within, and the width at each texel, about
  roadnet's lines for them: each texel's distance to the nearest of a line's points, less half that line's width. `edge` is the
  signed distance to the road as the terrain map `red` draws it, at the ground's texels, over `size` units."""
  from scipy import ndimage
  from scipy.spatial import cKDTree
  pixels = edge.shape[0]
  texel = size / pixels
  nominal = np.full(edge.shape, ROAD_NOMINAL, dtype=np.float32)
  if not (edge < 0).any():
    return edge, nominal
  g, fields = road_lines(red, size)
  if not g.edges:
    return edge, nominal
  deep = deep_fields(edge, size)
  by_edge = branch_widths(g, deep, widths)
  usual = float(np.median(np.concatenate([deep.road(e.pts[:, 0], e.pts[:, 1]) for e in g.edges.values()])))
  points, wide = [], []
  for e, line in g.edges.items():
    pts = line.pts
    s = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))
    if s[-1] < 1e-9:
      continue
    t = np.linspace(0.0, s[-1], max(2, int(np.ceil(s[-1] / SAMPLE)) + 1))
    along = np.column_stack((np.interp(t, s, pts[:, 0]), np.interp(t, s, pts[:, 1])))
    # never wider than the road is where it narrows, its depth smoothed over some ten units so that a jog of the mask does not show
    local = 2.0 * ndimage.gaussian_filter1d(deep.road(along[:, 0], along[:, 1]), 10.0 / SAMPLE, mode="nearest")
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
  x, y = deep.xy(r, c)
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
    if widths.apart is not None:
      from .ground import at_texels
      squares &= ~ndimage.binary_dilation(at_texels(widths.apart, pixels, order=1) > 0.3, iterations=max(1, int(round(half / texel))))
    out = np.where(squares, edge, out).astype(np.float32)
    width = np.where(squares, np.maximum(width, 2.0 * half), width).astype(np.float32)
  return fill_slivers(out, texel, max(widths.side, widths.main) ** 2), width
