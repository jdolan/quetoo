"""Paints grounds in tiles, a few at a time on every core.

The painter's formulas are those of `ground` and `relief`, run on a `Window`: a tile and the halo about it that its filters reach into, which gives
what the whole picture would give there. What reaches farther than a halo (the roads' and rivers' distances, the front's lines and its craters, the
villages' extent) is measured once over the whole picture, a `Plan`, before the tiles are painted, and the lattices that the noise is sampled from are
drawn once, in order, in the process that forks the workers. A tile is painted in all its seasons together, so that what the seasons share is made once.

A tile's result does not depend on the tile's size, nor on the number of workers, nor on the order of the tiles: random detail comes from the
seed and the texel's place, or from a lattice that is the whole picture's. What is written is the same, to a texel's rounding, however it is cut.
"""

import mmap
import multiprocessing
import os
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from types import SimpleNamespace

import numpy as np

from . import par
from .window import Window, MEMO

PREPARE_NOTES = {}


class Shared:
  """An array of anonymous shared memory: the workers that are forked after it is made write to it, and the process that made it reads what they wrote."""

  def __init__(self, shape, dtype=np.uint8):
    self.shape = tuple(shape)
    self.mm = mmap.mmap(-1, max(1, int(np.prod(self.shape, dtype=np.int64)) * np.dtype(dtype).itemsize))
    self.array = np.frombuffer(self.mm, dtype).reshape(self.shape)


def halo_for(texel: float, cell: float, detail: float, want_relief: bool) -> int:
  """The texels about a tile that its filters reach into. The painter's own reach is about 130 units; the relief's finest blur, of `detail` metres, 4 sigmas of it
  (its broad blur is of the whole picture, made once)."""
  units = 160.0
  if want_relief:
    units = max(units, 4.0 * detail + 40.0)
  return int(np.ceil(units / texel)) + 8


def to_u8(a):
  return np.round(np.clip(a, 0.0, 1.0) * 255).astype(np.uint8)


class Picture:
  """One season's ground: its preset and the arrays it is written into, and where it is saved."""

  def __init__(self, args, preset: dict, seed: int, pixels: int):
    self.args, self.preset, self.seed = args, preset, seed
    self.rgb = Shared((pixels, pixels, 3))
    self.relief = bool(args.normalmap or args.specularmap or args.height_image)
    self.spec = Shared((pixels, pixels)) if args.specularmap else None
    self.normal = Shared((pixels, pixels, 3)) if args.normalmap else None
    self.height = Shared((pixels, pixels)) if args.height_image else None
    self.black = self.white = 0  # the texels of the height image that are 0 and 1, for the report


class Group:
  """The pictures that are painted over one heightmap and one terrain, the seasons of it, with what they share."""

  def __init__(self, key, pics, inp):
    self.key, self.pics, self.inp = key, pics, inp
    self.plan = self.broad = None
    self.halo = 0
    self.done = 0
    self.count = 0
    self.whole = []  # what in its presets is not yet painted in tiles, if it is painted whole


GROUPS = []  # inherited by the workers, which are forked after they are made


def group_key(args):
  return (args.heightmap, tuple(args.size), args.pixels, args.terrain, args.front, tuple(getattr(args, "fields_size", None) or ()),
          args.preset, args.seed, bool(getattr(args, "front_coarse", False)))


def prepare(jobs, notes=None):
  """The groups of the `terrainfu ground` commands in `jobs`, each a parsed argument list, in order, with their inputs read and their plans made."""
  from . import ground as g
  from . import plan as planmod
  groups = {}
  order = []
  for args in jobs:
    key = group_key(args)
    if key not in groups:
      groups[key] = []
      order.append(key)
    groups[key].append(args)
  out = []
  for key in order:
    argl = groups[key]
    first = argl[0]
    began = time.time()
    inp = g.load_inputs(first)
    if notes:
      notes("read", time.time() - began, first.output)
    pics = []
    for args in argl:
      preset = g.season_preset(g.PRESETS[args.preset], args.season)
      if getattr(args, "fields_size", None):
        preset = g.ring_preset(preset, args.season)
      if getattr(args, "earth", None):
        preset = {**preset, "earth": tuple(args.earth)}
      if getattr(args, "front_earth", None):
        preset = {**preset, "front_earth": tuple(args.front_earth)}
      seed = preset["seed"] if args.seed is None else args.seed
      pics.append(Picture(args, preset, seed, inp.pixels))
    grp = Group(key, pics, inp)
    grp.whole = sorted({k for p in pics for k in g.unwindowed(p.preset)})
    if grp.whole:
      out.append(grp)
      continue
    first_pic = pics[0]
    grp.plan = planmod.make_plan(inp, first_pic.preset, first_pic.seed, inp.coarse_front, notes=(lambda n, s: notes(n, s, first.output)) if notes else None)
    texel = inp.size[0] / inp.pixels
    want_relief = any(p.relief for p in pics)
    if want_relief:
      began = time.time()
      grp.broad = g.broad_land(inp.heights, inp.z_range, first.cell, inp.pixels, inp.size)
      if notes:
        notes("broad land", time.time() - began, first.output)
    grp.halo = halo_for(texel, first.cell, first.height_detail, want_relief)
    # the lattices of every season, drawn in order and once, on a window of a few texels; the workers read them
    began = time.time()
    for pic in pics:
      win = Window(inp.pixels, (0, 8), (0, 8))
      g.ground(**inp.arguments(pic.preset, pic.seed, plan=grp.plan, win=win))
      MEMO.clear()
    if notes:
      notes("lattices", time.time() - began, first.output)
    out.append(grp)
  return out


def paint_tile(task):
  """One tile of one group in all its seasons: written to the shared arrays. Returns the group and the height image's black and white texels, by season."""
  from . import ground as g
  from .ringedge import soften_at_edge
  gi, (r0, r1, c0, c1) = task
  grp = GROUPS[gi]
  inp = grp.inp
  pixels = inp.pixels
  win = Window.around(pixels, (r0, r1), (c0, c1), grp.halo)
  inner = win.inner
  MEMO.clear()
  counts = []
  for pic in grp.pics:
    args = pic.args
    rgb, crops, masks = g.ground(**inp.arguments(pic.preset, pic.seed, plan=grp.plan, win=win))
    if getattr(args, "edge_soften", 0.0) > 0:
      rgb = soften_at_edge(rgb, args.size[0], args.edge_ring_size, args.edge_ring_pixels, args.edge_ease, args.edge_soften, win)
    pic.rgb.array[r0:r1, c0:c1] = to_u8(rgb[inner])
    del rgb
    black = white = 0
    if pic.relief:
      normal, specular, height, _ = g.relief(inp.heights, crops, masks, args.size, args.z_range, args.cell, pixels, pic.preset, pic.seed,
                                             args.height_detail, tuple(args.height_range), args.roughness, args.front_relief, win, grp.broad)
      if pic.normal is not None:
        pic.normal.array[r0:r1, c0:c1] = to_u8(normal[inner])
      if pic.spec is not None:
        pic.spec.array[r0:r1, c0:c1] = to_u8(specular[..., 0][inner])
      if pic.height is not None:
        h = height[inner]
        pic.height.array[r0:r1, c0:c1] = to_u8(h)
        black, white = int((h <= 0).sum()), int((h >= 1).sum())
      del normal, specular, height
    counts.append((black, white))
    del crops, masks
  MEMO.clear()
  return gi, counts


def paint_whole(grp):
  """A group whose ground has pieces that do not yet run on windows (`ground.unwindowed`): painted whole, in this process, on every core of it, as it was."""
  from . import ground as g
  from .ringedge import soften_at_edge
  inp = grp.inp
  pixels = inp.pixels
  for pic in grp.pics:
    args = pic.args
    rgb, crops, masks = g.ground(**inp.arguments(pic.preset, pic.seed))
    if getattr(args, "edge_soften", 0.0) > 0:
      rgb = soften_at_edge(rgb, args.size[0], args.edge_ring_size, args.edge_ring_pixels, args.edge_ease, args.edge_soften)
    pic.rgb.array[...] = to_u8(rgb)
    del rgb
    if pic.relief:
      normal, specular, height, _ = g.relief(inp.heights, crops, masks, args.size, args.z_range, args.cell, pixels, pic.preset, pic.seed,
                                             args.height_detail, tuple(args.height_range), args.roughness, args.front_relief)
      if pic.normal is not None:
        pic.normal.array[...] = to_u8(normal)
      if pic.spec is not None:
        pic.spec.array[...] = to_u8(specular[..., 0])
      if pic.height is not None:
        pic.height.array[...] = to_u8(height)
        pic.black, pic.white = int((height <= 0).sum()), int((height >= 1).sum())
      del normal, specular, height
    del crops, masks


def _worker_start():
  par.THREADS = 1


def tiles_of(pixels: int, tile: int):
  return [(r, min(pixels, r + tile), c, min(pixels, c + tile)) for r in range(0, pixels, tile) for c in range(0, pixels, tile)]


def save_rgb(arr, path: str, quality: int):
  from PIL import Image
  from toolcommon import save_image
  save_image(Image.fromarray(arr, "RGB"), path, quality=quality, optimize=True)


def save_spec(arr, path: str, quality: int):
  from PIL import Image
  from toolcommon import save_image
  save_image(Image.fromarray(arr, "L").convert("RGB"), path, quality=quality, optimize=True)


def save_height_u8(arr, path: str, quality: int):
  from PIL import Image
  from toolcommon import save_image
  image = Image.fromarray(arr, "L")
  if path.lower().endswith(".png"):
    save_image(image, path, optimize=True)
  else:
    save_image(image, path, quality=quality, optimize=True)


def encode(pic, written=None, rgb=True):
  """Writes a picture's files from the arrays the tiles filled. `written(path)`, if given, is told of each file once it is in place."""
  args = pic.args
  todo = []
  if rgb:
    todo.append((save_rgb, pic.rgb.array, args.output, args.quality))
  if pic.normal is not None:
    todo.append((save_rgb, pic.normal.array, args.normalmap, args.quality))
  if pic.spec is not None:
    todo.append((save_spec, pic.spec.array, args.specularmap, args.quality))
  if pic.height is not None:
    todo.append((save_height_u8, pic.height.array, args.height_image, args.height_quality))
  for save, arr, path, quality in todo:
    save(arr, path, quality)
    if written:
      written(path)


def carry_moat(grp, maps, log):
  """The moat's ground carries the map's own colours past the map's edge (`--edge-map`), as `terrainfu ground` does after it has painted: from the map's picture
  of the same season, the arrays that the tiles wrote."""
  from . import ground as g
  from .ringedge import carry_onto_ring, steepness
  from .par import gaussian_filter
  from toolcommon import smoothstep
  inp = grp.inp
  first = grp.pics[0].args
  steep = steepness(inp.heights, first.z_range, first.size[0], inp.pixels)
  water = None
  if inp.terrain is not None:
    from PIL import Image
    rivers = np.ascontiguousarray(inp.terrain[..., 2])
    if rivers.shape[0] != inp.pixels:
      rivers = np.asarray(Image.fromarray(rivers, "F").resize((inp.pixels, inp.pixels), Image.BILINEAR))
    water = gaussian_filter(smoothstep(0.25, 0.75, rivers), 1.5)
  for pic in grp.pics:
    source = maps.get(os.path.abspath(pic.args.edge_map))
    if source is None:
      continue
    rgb = pic.rgb.array.astype(np.float32) / 255.0
    rgb = carry_onto_ring(rgb, pic.args.size[0], source, pic.args.fields_size[0], pic.args.edge_ease, keep=water, steep=steep)
    pic.rgb.array[...] = to_u8(rgb)
    del rgb


def run(jobs, workers: int = None, tile: int = 1024, log=None, written=None):
  """Paints the grounds that `jobs`, parsed `terrainfu ground` arguments, ask for, writes their files, and returns the seconds taken by part.

  `written(path)` is told of each picture the moment it is in place. A picture the moat needs of the map (`--edge-map`) is waited for."""
  log = log or (lambda *a: print(*a, file=sys.stderr))
  workers = workers or max(1, (os.cpu_count() or 2))
  began = time.time()
  times = {}

  def notes(name, seconds, output=None):
    import resource
    log(f"terrainfu tiles: {os.path.basename(output or '')}: {name} {seconds:.1f} s, peak {resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 2**30:.1f} GB")
    times[name] = times.get(name, 0.0) + seconds

  global GROUPS
  GROUPS = prepare(jobs, notes)
  times["planning"] = time.time() - began

  # the map's own grounds come before the moat's, which carry the map's colours
  tasks = []
  for gi, grp in enumerate(GROUPS):
    if grp.whole:
      continue
    tl = tiles_of(grp.inp.pixels, tile)
    grp.count = len(tl)
    tasks += [(gi, t) for t in tl]

  painted = time.time()
  encoders = ThreadPoolExecutor(4, thread_name_prefix="encode")
  futures = []
  maps = {}  # the pictures that are done, by path, as arrays: for the moat

  def finish(grp):
    waits = [p for p in grp.pics if getattr(p.args, "edge_map", None)]
    for pic in grp.pics:
      if not getattr(pic.args, "edge_map", None):
        maps[os.path.abspath(pic.args.output)] = pic.rgb.array
    if waits:
      return  # the moat is carried and encoded at the end, when the map is in
    for pic in grp.pics:
      futures.append(encoders.submit(encode, pic, written))

  ctx = multiprocessing.get_context("fork")
  with ctx.Pool(workers, initializer=_worker_start) as pool:
    for gi, counts in pool.imap_unordered(paint_tile, tasks, chunksize=1):
      grp = GROUPS[gi]
      grp.done += 1
      for pic, (b, w) in zip(grp.pics, counts):
        pic.black += b
        pic.white += w
      if grp.done == grp.count:
        log(f"terrainfu tiles: {os.path.basename(grp.pics[0].args.output)} painted, {time.time() - painted:.0f} s into the tiles")
        finish(grp)
  times["tiles"] = time.time() - painted
  # what is not yet painted in tiles: whole, one after another, then as the rest
  for grp in GROUPS:
    if grp.whole:
      log(f"terrainfu tiles: {os.path.basename(grp.pics[0].args.output)}: painted whole, for {', '.join(grp.whole)}")
      whole = time.time()
      paint_whole(grp)
      times["whole"] = times.get("whole", 0.0) + time.time() - whole
      finish(grp)

  encoding = time.time()
  for grp in GROUPS:
    if any(getattr(p.args, "edge_map", None) for p in grp.pics):
      carry_moat(grp, maps, log)
      for pic in grp.pics:
        futures.append(encoders.submit(encode, pic, written))
  for f in futures:
    f.result()
  encoders.shutdown()
  times["encoding"] = time.time() - encoding
  times["total"] = time.time() - began
  return times
