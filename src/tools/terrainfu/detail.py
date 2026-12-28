"""Paint a map's finer detail into its layered GIMP file, as layers of their own: the trees that stand in its hedgerows
and line its roads and rivers, and its copses and its villages' orchards.

A map painted by hand has its woods as broad shapes and nothing between them. Country as a survey maps it has its trees
outside its woods in lines, along the hedges between its fields, its roads and its streams, and in copses and orchards.
`misc_vegetation` plants trees wherever the terrain map's green is a half or more, at one density, and nowhere else, so
these are trees where real country has them, painted as green as the woods.

The pass runs once. Its layers join the forest group, above the woods, each in a colour of its own so that the painter
can tell them apart, and are the painter's from then on, to keep, change or delete as any layer is: the .xcf stays the
map's one source, and `terrainfu xcf` makes the terrain map from it as ever. Run again, it replaces its own layers and
mask, and reads the woods as they were painted. The layer `forest-aerodromes`, and any other of the forest group whose name
ends in `-aerodromes`, is `terrainfu aerodromes`' trees along the roads to the aerodromes, and this leaves it alone: it
is not the woods, takes no mask, and the layers laid here do not go above it.

  forest-orchards    plots of orchard behind the villages' houses and yards, in rows
  forest-copses      copses in the fields, the more near the woods
  forest-riverside   trees along stretches of the rivers' banks
  forest-roadside    trees lining stretches of the roads outside the villages
  forest-hedges      trees in a share of the hedgerows along the edges of the fields' parcels, which `terrainfu ground`
                     cuts from the same seed, size and preset, so that they stand on the hedges it paints
  forest-edges       with --edge-cell, the plots of land along the woods' edges that the woods mostly fill, filled

None is laid in the woods, the city, the front or the water, or on the roads. An empty layer is left out.

The painter's own woods are left as painted, but for a mask, the woods' layers' own, which GIMP shows beside them and
which they may turn off or delete: it clears paint fainter than --clear-below, which no eye sees, and with --edge-cell, the plots along the woods' edges that they mostly leave. A woods' layer with a mask of
the painter's own is refused, as the pass's would replace it.

Reading and writing the images needs Pillow, and the rest numpy, scipy and scikit-image, which sceneryfu finds the
villages with; GIMP 3 renders and writes the .xcf.
"""

import os
import shutil
import sys
import tempfile

import numpy as np

from .ground import PRESETS, Parcels, cover, noise
from .roadmap import RoadMap
from .terrainmap import TerrainMapError

# the layers, top to bottom, as the pass lays them above the woods, and the colour each is painted in
LAYERS = (
  ("forest-orchards", (150, 200, 60)),
  ("forest-copses", (0, 200, 0)),
  ("forest-riverside", (40, 150, 120)),
  ("forest-roadside", (110, 170, 40)),
  ("forest-hedges", (30, 110, 30)),
  ("forest-edges", (0, 255, 0)),
)

# Each is painted as green as the woods: the client game plants trees where the terrain map's green is a half or more, at
# one density, and nowhere else, so a fainter green plants no fewer trees but none at all. A row of trees is at least a
# texel and a half across, so that its middle is a half or more however it falls across the texels, and an orchard is
# made sparse by its rows, not by its green. A row of trees along a road keeps sceneryfu's farms off the road, which it
# stands nowhere the green is over a half.

# a row of trees at least this many texels across
ROW_TEXELS = 1.5

# an orchard's rows of trees, this many units apart, a half of that across
ORCHARD_ROWS = 16.0

# and how far behind the road an orchard begins, past the houses, their yards and the barns across them
ORCHARD_BACK = 50.0

# sceneryfu builds a village's houses along its roads within this many units of its center
VILLAGE_RADIUS = 220.0


def hash_keys(*keys):
  """A number from 0 to 1 for each tuple of integer keys, the same for the same keys, as arrays of any shape."""
  h = np.zeros(np.shape(keys[0]), dtype=np.int64)
  for k, key in enumerate(keys):
    h ^= (np.asarray(key, dtype=np.int64) + 1000003 * (k + 1)) * (73856093, 19349663, 83492791, 2654435761)[k]
    h = (h ^ (h >> 13)) * 1274126177
    h &= 0x7fffffffffff
  h = (h ^ (h >> 16)) & 0x7fffffff
  return (h % 1000003) / 1000003.0


def share_of(values, where, share: float):
  """The level that `share` of `values` where `where` is true lie above, so that `values > level` keeps that share."""
  if share >= 1.0 or not where.any():
    return -np.inf
  if share <= 0.0:
    return np.inf
  return float(np.quantile(values[where], 1.0 - share))


def distance_outside(mask, texel: float):
  """The distance from the edge of `mask`, in units, outside it, as far as from a pixel's edge."""
  from scipy.ndimage import distance_transform_edt
  if not mask.any():
    return np.full(mask.shape, 1e6, np.float32)
  return np.maximum(distance_transform_edt(~mask).astype(np.float32) * texel - 0.5 * texel, 0.0)


def roadside_noise(seed: int, pixels: int, size: float):
  """The noise that picks the stretches of road that are lined with trees: about 900 units long, from -1 to 1."""
  return noise(np.random.default_rng([seed, 83, 1]), pixels, size, 900.0)


def roadside_layer(road_d, water_d, open_land, streets, along, texel: float, share: float, where=None):
  """Trees lining a share of the roads at their edges, in long stretches, outside the villages: the layer's opacity, from 0
  to 1, and the level of `along`, the noise, above which a stretch is lined. `road_d` and `water_d` are the distances
  from the roads' and the water's edges in units, `open_land` where trees may stand, `streets` the villages' and `texel`
  the units a pixel is across. `share` of the land beside the road is lined, where `where` is true if it is given: it
  picks the level from that part of the roads alone, as for a road laid later than the others."""
  half = max(2.0, 0.5 * ROW_TEXELS * texel)
  line = cover(road_d - 2.0 - half, half, texel)
  beside = (road_d > 0) & (road_d < 2.0 + 2.0 * half) & open_land & ~streets
  if where is not None:
    beside &= where
  level = share_of(along, beside, share)
  return line * (along > level) * open_land * ~streets * (water_d > 4.0), level


def villages(terrain, size: float, spur: float, given=()):
  """The villages' centers, as `sceneryfu` finds them on the terrain map, `size` units across: its squares and the
  meetings of its roads, but where dead ends shorter than `spur` units meet them; or the villages `given`."""
  if given:
    return list(given)
  try:
    found = RoadMap(terrain, (-size / 2, -size / 2, size / 2, size / 2), spur=spur)
  except TerrainMapError:
    return []
  return found.villages(VILLAGE_RADIUS)


def rings(centers, shape, size: float, radius: float):
  """True within `radius` units of any of `centers`, on a map of `shape` pixels `size` units across."""
  n = shape[0]
  texel = size / n
  out = np.zeros(shape, bool)
  k = int(np.ceil(radius / texel))
  for x, y in centers:
    c, r = int((x + size / 2) / texel), int((size / 2 - y) / texel)
    r0, r1, c0, c1 = max(0, r - k), min(n, r + k + 1), max(0, c - k), min(n, c + k + 1)
    if r0 >= r1 or c0 >= c1:
      continue
    yy, xx = np.mgrid[r0:r1, c0:c1]
    out[r0:r1, c0:c1] |= np.hypot((xx + 0.5) * texel - size / 2 - x, size / 2 - (yy + 0.5) * texel - y) <= radius
  return out


def detail(terrain, city, front, size: float, seed: int, preset: dict, hedges: float = 0.3, roadside: float = 0.55,
           riverside: float = 0.7, copses: float = 0.25, orchards: float = 0.55, edge_cell: float = 0.0,
           centers=()) -> dict:
  """The layers' opacities, from 0 to 1, each an array the terrain map's size: {layer name: opacity}.

  `terrain` is the terrain map, of roads (R), woods (G) and water (B), from 0 to 1, `city` the city mask and `front`
  the front's mask, over a square `size` units across. `seed` and `preset` are those `terrainfu ground` paints the
  ground with, whose parcels the hedgerows follow. `hedges` is the share of the parcels' edges with trees in their
  hedges, `roadside` and `riverside` the shares of the roads and rivers lined with trees, `copses` the copses a square
  kilometre, `orchards` the share of the land about the villages in orchards, and `edge_cell` the size of the cells of
  land that the woods' edges are squared to, in units; 0 leaves them as they are. `centers` are the villages', in
  units, as `villages` finds them.

  It returns the layers, and the cut of the woods' edges, from 0 to 1, which the woods' mask clears."""
  from scipy.ndimage import distance_transform_edt, gaussian_filter

  n = terrain.shape[0]
  texel = size / n
  roads, woods, water = terrain[..., 0], terrain[..., 1], terrain[..., 2]
  xs = (-size / 2 + (np.arange(n) + 0.5) * texel).astype(np.float32)
  ys = (size / 2 - (np.arange(n) + 0.5) * texel).astype(np.float32)

  def away(mask):
    return distance_outside(mask, texel)

  # the water's from the outer edge of its paint, which a river painted with a soft brush fades to
  road_d, water_d, woods_d = away(roads >= 0.3), away(water >= 0.05), away(woods >= 0.5)
  # the villages' streets, where their houses stand, and the land about them
  streets = rings(centers, roads.shape, size, VILLAGE_RADIUS)
  built = city | (streets & (road_d < 60.0))
  # the open land: off the woods, the city, the villages and the front
  open_land = (woods < 0.5) & ~built & (front < 0.2)
  # how near a village, 1 in its streets and fading over a few hundred units beyond them
  near_village = np.exp(-away(streets) / 400.0) if len(centers) else np.zeros((n, n), np.float32)

  def own(k: int):
    return np.random.default_rng([seed, 83, k])

  def row_half(half: float) -> float:
    """A row of trees' half width, in units: `half`, or as much as makes the row `ROW_TEXELS` across."""
    return max(half, 0.5 * ROW_TEXELS * texel)

  def pixel(wx, wy):
    """The pixel's row and column at world (wx, wy)."""
    return (np.clip(((size / 2 - wy) / texel).astype(np.int64), 0, n - 1),
            np.clip(((wx + size / 2) / texel).astype(np.int64), 0, n - 1))

  def cells_of(parcels):
    """The parcels' cells' points in the world, and their grid indices, each an array of the parcels' grid."""
    i, j = np.meshgrid(np.arange(parcels.span[0]), np.arange(parcels.span[1]))
    wx = (i + parcels.lo[0] + parcels.jitter[0]) * parcels.spacing
    wy = (j + parcels.lo[1] + parcels.jitter[1]) * parcels.spacing
    return wx, wy, i, j

  def paint(parcels, value):
    """Each pixel as `value`, an array of the parcels' grid, has at its parcel, and its distance to the parcel's edge."""
    image, inset = np.zeros((n, n), np.float32), np.zeros((n, n), np.float32)
    for row in range(0, n, 256):
      x, y = np.meshgrid(xs, ys[row:row + 256])
      (cx, cy, _, _), _, edge = parcels.nearest(x, y)
      image[row:row + 256], inset[row:row + 256] = value[cy, cx], edge
    return image, inset

  out = {}

  # trees in the hedgerows along a share of the parcels' edges, each edge whole or not at all, by a hash of the two
  # parcels it parts. The share wanders over the country, from open field to close hedged pasture, and is the more
  # about the villages, whose closes are hedged
  region = noise(own(6), n, size, 2500.0)
  share = np.clip(hedges * (0.3 + 1.4 * np.clip(region + 0.5, 0.0, 1.0)) + 0.5 * near_village, 0.0, 0.95)
  parcels = Parcels(np.random.default_rng(seed), (size, size), preset["parcel"])
  hedge = np.zeros((n, n), np.float32)
  for row in range(0, n, 256):
    x, y = np.meshgrid(xs, ys[row:row + 256])
    (cx1, cy1, px1, py1), (cx2, cy2, px2, py2), edge = parcels.nearest(x, y)
    a, b = cy1 * parcels.span[0] + cx1, cy2 * parcels.span[0] + cx2
    mr, mc = pixel((px1 + px2) / 2 * parcels.spacing, (py1 + py2) / 2 * parcels.spacing)
    kept = hash_keys(np.minimum(a, b), np.maximum(a, b), np.full(a.shape, seed)) < share[mr, mc]
    hedge[row:row + 256] = cover(edge, row_half(3.5), texel) * kept
  out["forest-hedges"] = hedge * (open_land & (road_d > 4.0) & (water_d > 4.0))
  del hedge, share, region

  # trees lining a share of the roads at their edges, in long stretches, outside the villages
  out["forest-roadside"], _ = roadside_layer(road_d, water_d, open_land, streets, roadside_noise(seed, n, size), texel, roadside)

  # and the rivers', thicker, along their banks
  along = noise(own(2), n, size, 350.0)
  half = row_half(4.0)
  line = cover(water_d - half, half, texel)
  level = share_of(along, (water_d > 0) & (water_d < 10.0) & (woods < 0.5) & ~city, riverside)
  out["forest-riverside"] = line * (along > level) * (woods < 0.5) * ~city * (front < 0.2) * (road_d > 4.0)
  del along, line

  # copses: a plot of land about 120 units across, or two or three together, inset from their edges, the more of
  # them near the woods
  cells = Parcels(own(3), (size, size), 120.0)
  wx, wy, i, j = cells_of(cells)
  pr, pc = pixel(wx, wy)
  verge = open_land & (road_d > 12.0) & (water_d > 10.0)
  near = 1.0 + 4.0 * np.exp(-woods_d[pr, pc] / 400.0)
  free = verge[pr, pc]
  plots_per_copse = 1.8
  chance = copses * 1e-6 * cells.spacing ** 2 / plots_per_copse * near / max(float(near[free].mean()) if free.any() else 1.0, 1e-6)
  key = np.full(free.shape, seed)
  chosen = free & (hash_keys(i, j, key) < chance)
  grown = chosen.copy()
  for k, (di, dj) in enumerate(((1, 0), (-1, 0), (0, 1), (0, -1))):
    neighbour = np.roll(np.roll(chosen, dj, axis=0), di, axis=1)
    grown |= neighbour & free & (hash_keys(i, j, key + 1 + k) < 0.3)
  copse, _ = paint(cells, grown.astype(np.float32))
  # rounded, and ragged, as a copse grows: the plots blurred, and cut where they are over a half, give or take
  rounded = gaussian_filter(copse, 22.0 / texel) + 0.3 * noise(own(7), n, size, 70.0)
  out["forest-copses"] = np.clip(0.5 + (rounded - 0.5) / 0.08, 0.0, 1.0) * verge
  del copse, rounded

  # orchards: plots behind the villages' houses and their yards, of trees in rows, which run north and south in some
  # plots and east and west in the others. The rows are whole texels, so that the terrain map's texels do not beat
  # against them, and a half of the plot is planted
  rural = [(x, y) for x, y in centers if not city[pixel(np.float32(x), np.float32(y))]]
  if rural:
    plots = Parcels(own(4), (size, size), 90.0)
    wx, wy, i, j = cells_of(plots)
    pr, pc = pixel(wx, wy)
    about = rings(rural, roads.shape, size, VILLAGE_RADIUS + 100.0) & ~city & (woods < 0.5) & (front < 0.2)
    room = about & (road_d > ORCHARD_BACK + 5.0) & (water_d > 8.0)
    chosen = room[pr, pc] & (hash_keys(i, j, np.full(i.shape, seed + 1)) < orchards)
    orchard, _ = paint(plots, chosen.astype(np.float32))
    across, _ = paint(plots, (hash_keys(i, j, np.full(i.shape, seed + 2)) < 0.5).astype(np.float32))
    period = max(2, int(round(ORCHARD_ROWS / texel)))
    planted = (np.arange(n) % period) < max(1, period // 2)
    rows = np.where(across > 0.5, planted[np.newaxis, :], planted[:, np.newaxis])
    out["forest-orchards"] = orchard * rows * about * (road_d > ORCHARD_BACK) * (water_d > 8.0)
    del orchard, across, rows
  else:
    out["forest-orchards"] = np.zeros((n, n), np.float32)

  # the woods' edges squared to plots of land: a plot the woods mostly fill is filled, and one they mostly leave is
  # cleared by the mask
  fill = np.zeros((n, n), np.float32)
  cut = np.zeros((n, n), np.float32)
  if edge_cell > 0:
    squares = Parcels(own(5), (size, size), edge_cell)
    ids = np.empty((n, n), np.int64)
    for row in range(0, n, 256):
      x, y = np.meshgrid(xs, ys[row:row + 256])
      (cx1, cy1, _, _), _, _ = squares.nearest(x, y)
      ids[row:row + 256] = cy1 * squares.span[0] + cx1
    count = np.bincount(ids.ravel(), minlength=squares.span[0] * squares.span[1])
    filled = np.bincount(ids.ravel(), weights=woods.ravel(), minlength=count.size) / np.maximum(count, 1)
    shelled = np.bincount(ids.ravel(), weights=front.ravel(), minlength=count.size) / np.maximum(count, 1)
    urban = np.bincount(ids.ravel(), weights=city.ravel(), minlength=count.size) / np.maximum(count, 1)
    # not in the front, whose woods the map's build thins out by its mask, nor in the city, whose parks are as laid out
    edging = (filled > 0.02) & (filled < 0.98) & (shelled < 0.05) & (urban == 0)
    mostly = filled >= 0.5
    beside = (front < 0.2) & ~city & (road_d > 2.0) & (water_d > 2.0)
    fill = (edging[ids] & mostly[ids] & beside).astype(np.float32) * (1.0 - woods)
    cut = (edging[ids] & ~mostly[ids]).astype(np.float32) * (woods > 0.0)
  out["forest-edges"] = fill

  # none in the water, nor on a road, though either be painted faintly at its edges: a tree there would stand in the
  # river, or on the road
  dry = (water < 0.05) & (roads < 0.3)
  return {name: (np.clip(out[name], 0.0, 1.0) * dry).astype(np.float32) for name, _ in LAYERS}, cut.astype(np.float32)


def stack(woods, layers: dict, mask):
  """The woods as the forest group stacks them with the pass's layers, from 0 to 1: the woods as their mask leaves
  them, from 0 to 1, and each layer above over what is below it."""
  green = woods * mask
  for name, _ in reversed(LAYERS):
    green = layers[name] + green * (1.0 - layers[name])
  return green


# runs inside GIMP, before the pass reads the map: takes the pass's layers and its mask out of a copy of the file, so that
# a pass run again reads the woods as they were painted
STRIP_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
from gi.repository import Gimp, Gio

work, source = os.environ["DETAIL_WORK"], os.environ["DETAIL_XCF"]
ours = os.environ["DETAIL_LAYERS"].split(",")
apart = os.environ["DETAIL_APART"]
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(source))
refused = []
for layer in image.get_layers():
  name = layer.get_name()
  if name in ours:
    image.remove_layer(layer)
  elif name.lower().startswith("forest") and not name.lower().endswith(apart) and layer.get_mask() is not None:
    if layer.get_parasite("terrainfu-detail") is None:
      refused.append(name)
    else:
      layer.remove_mask(Gimp.MaskApplyMode.DISCARD)
      layer.detach_parasite("terrainfu-detail")
if refused:
  open(os.path.join(work, "refused.txt"), "w").write("\n".join(refused))
else:
  Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, Gio.File.new_for_path(os.path.join(work, "stripped.xcf")), None)
open(os.path.join(work, "done"), "w").write("done")
Gimp.quit()
'''

# then lays the pass's layers above the woods, and masks the woods' layers
APPLY_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
gi.require_version("Gegl", "0.4")
from gi.repository import Gegl, Gimp, Gio

work, out = os.environ["DETAIL_WORK"], os.environ["DETAIL_OUT"]
layers = [line.split("\t") for line in open(os.path.join(work, "layers.tsv")).read().splitlines()]
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(os.path.join(work, "stripped.xcf")))
w, h = image.get_width(), image.get_height()
apart = os.environ["DETAIL_APART"]
# the aerodromes' trees are `terrainfu aerodromes`' own: no mask of the woods', and the pass's layers go above the woods alone
woods = [layer for layer in image.get_layers()
         if layer.get_name().lower().startswith("forest") and not layer.get_name().lower().endswith(apart)]

path = os.path.join(work, "mask.raw")
mask = open(path, "rb").read() if os.path.exists(path) else None
for layer in woods if mask else ():
  _, x, y = layer.get_offsets()
  lw, lh = layer.get_width(), layer.get_height()
  rows = []
  for row in range(y, y + lh):
    if 0 <= row < h:
      left, right = max(0, x), min(w, x + lw)
      line = mask[row * w + left:row * w + right] if left < right else b""
      rows.append(b"\xff" * (left - x) + line + b"\xff" * (x + lw - max(right, left)))
    else:
      rows.append(b"\xff" * lw)
  layer.add_mask(layer.create_mask(Gimp.AddMaskType.WHITE))
  buffer = layer.get_mask().get_buffer()
  buffer.set(Gegl.Rectangle.new(0, 0, lw, lh), "Y' u8", b"".join(rows))
  buffer.flush()
  layer.attach_parasite(Gimp.Parasite.new("terrainfu-detail", 1, b"the woods' mask, which terrainfu detail lays"))

names = [layer.get_name() for layer in image.get_layers()]
above = names.index(woods[0].get_name()) if woods else 0
for name, raw in reversed(layers):
  layer = Gimp.Layer.new(image, name, w, h, Gimp.ImageType.RGBA_IMAGE, 100.0, Gimp.LayerMode.NORMAL)
  image.insert_layer(layer, None, above)
  buffer = layer.get_buffer()
  buffer.set(Gegl.Rectangle.new(0, 0, w, h), "R'G'B'A u8", open(os.path.join(work, raw), "rb").read())
  buffer.flush()
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, Gio.File.new_for_path(out), None)
open(os.path.join(work, "done"), "w").write("done")
Gimp.quit()
'''


def add_arguments(p):
  p.add_argument("xcf", help="the map's layered GIMP file, as `terrainfu xcf` reads one")
  p.add_argument("output", help="the .xcf to write, which may be the same file")
  p.add_argument("--size", type=float, required=True,
                 help="the terrain's extent, square, in units, as `terrainfu ground --size` paints its ground over")
  p.add_argument("--preset", default="farmland", choices=sorted(PRESETS),
                 help="the preset `terrainfu ground` paints the ground with, whose parcels the hedges follow")
  p.add_argument("--seed", type=int, help="the seed `terrainfu ground` paints the ground with (default: the preset's)")
  p.add_argument("--hedges", type=float, default=0.3,
                 help="the share of the fields' edges with trees in their hedges (default 0.3)")
  p.add_argument("--roadside", type=float, default=0.55, help="the share of the roads lined with trees (default 0.55)")
  p.add_argument("--riverside", type=float, default=0.7, help="the share of the rivers lined with trees (default 0.7)")
  p.add_argument("--copses", type=float, default=0.25, help="the copses in a square kilometre of fields (default 0.25)")
  p.add_argument("--orchards", type=float, default=0.55,
                 help="the share of the land behind the villages' houses in orchards (default 0.55)")
  p.add_argument("--edge-cell", type=float, default=0.0,
                 help="squares the woods' edges to plots of land this many units across, filling those the woods "
                      "mostly fill and clearing the rest by the woods' mask (default 0, the woods as painted)")
  p.add_argument("--village-spur", type=float, default=0.0,
                 help="as sceneryfu's: dead ends shorter than this, in units, make no village (default 0)")
  p.add_argument("--village", type=float, nargs=2, action="append", default=[], metavar=("X", "Y"),
                 help="as sceneryfu's: a village's center, in place of those it finds; repeatable")
  p.add_argument("--clear-below", type=int, default=0, metavar="LEVEL",
                 help="clears the woods' layers where they are painted fainter than this, of 255: paint no eye sees, "
                      "which misc_vegetation still plants trees in (default 0, none)")


def run(args) -> int:
  from .front import from_band
  from .xcf import APART, load, render, run_gimp

  if not os.path.isfile(args.xcf):
    print(f"terrainfu detail: no such file: {args.xcf}", file=sys.stderr)
    return 1
  preset = PRESETS[args.preset]
  seed = args.seed if args.seed is not None else preset["seed"]
  work = tempfile.mkdtemp(prefix="terrainfu-detail-")
  try:
    run_gimp(STRIP_SCRIPT, dict(DETAIL_WORK=work, DETAIL_XCF=os.path.abspath(args.xcf), DETAIL_APART=APART,
                                DETAIL_LAYERS=",".join(name for name, _ in LAYERS)), work, 1800)
    if os.path.exists(os.path.join(work, "refused.txt")):
      with open(os.path.join(work, "refused.txt")) as f:
        names = ", ".join(f.read().split("\n"))
      print(f"terrainfu detail: the woods' layers {names} have masks of their own, which the pass's would replace: "
            f"apply or delete them first", file=sys.stderr)
      return 1
    stripped = os.path.join(work, "stripped.xcf")
    sizes, _ = render(stripped, work)
    groups = {g: load(work, g, sizes[g]) for g in ("forest", "roads", "water", "city", "front")}

    def opacity(group):
      rgba = groups[group]
      return rgba[..., 3].astype(np.float32) / np.iinfo(rgba.dtype).max

    painted = opacity("forest")
    # paint fainter than --clear-below, which no eye sees
    faint = (painted > 0.0) & (painted < args.clear_below / 255.0)
    woods = np.where(faint, 0.0, painted).astype(np.float32)
    terrain = np.stack((opacity("roads"), woods, opacity("water")), axis=-1)
    city = opacity("city") >= 0.5
    front = from_band(opacity("front") >= 0.5, args.size, 450.0)
    centers = villages(terrain, args.size, args.village_spur, [tuple(v) for v in args.village])
    print(f"terrainfu detail: {len(centers)} villages", file=sys.stderr)
    layers, cut = detail(terrain, city, front, args.size, seed, preset, args.hedges, args.roadside, args.riverside,
                         args.copses, args.orchards, args.edge_cell, centers)
    mask = np.where(faint, 0.0, 1.0 - cut)

    with open(os.path.join(work, "layers.tsv"), "w") as f:
      for name, colour in LAYERS:
        if not layers[name].any():  # an empty layer is only clutter
          continue
        rgba = np.empty(layers[name].shape + (4,), np.uint8)
        rgba[..., :3] = colour
        rgba[..., 3] = np.round(layers[name] * 255).astype(np.uint8)
        rgba.tofile(os.path.join(work, name + ".raw"))
        f.write(f"{name}\t{name}.raw\n")
    mask8 = np.round(mask * 255).astype(np.uint8)
    if (mask8 < 255).any():
      mask8.tofile(os.path.join(work, "mask.raw"))
    run_gimp(APPLY_SCRIPT, dict(DETAIL_WORK=work, DETAIL_OUT=os.path.abspath(args.output), DETAIL_APART=APART), work, 1800)

    # misc_vegetation plants trees where the green is a half or more
    before, after = float((painted >= 0.5).mean()), float((stack(woods, layers, mask) >= 0.5).mean())
    print(f"terrainfu detail: wrote {args.output}; trees over {before:.4f} of the land before, {after:.4f} after",
          file=sys.stderr)
    for name, _ in LAYERS:
      print(f"terrainfu detail:   {name}: {float((layers[name] >= 0.5).mean()):.4f}", file=sys.stderr)
    cleared = float((painted * (1.0 - mask)).sum() / max(float(painted.sum()), 1e-9))
    if (mask8 < 255).any():
      print(f"terrainfu detail:   the woods' mask clears {cleared:.4f} of their green, and the paint fainter than "
            f"{args.clear_below} / 255 over {float(faint.mean()):.4f} of the land", file=sys.stderr)
  finally:
    shutil.rmtree(work, ignore_errors=True)
  return 0
