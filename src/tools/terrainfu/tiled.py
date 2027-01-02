"""Paints grounds in tiles, a few at a time on every core.

The painter's formulas are those of `ground` and `relief`, run on a `Window`: a tile and the halo about it that its filters reach into, which gives
what the whole picture would give there. What reaches farther than a halo (the roads' and rivers' distances, the front's lines and its craters, the
villages' extent) is measured once over the whole picture, a `Plan`, before the tiles are painted, and the lattices that the noise is sampled from are
drawn once, in order, in the process that forks the workers. A tile is painted in all its seasons together, so that what the seasons share is made once.

A tile's result does not depend on the tile's size, nor on the number of workers, nor on the order of the tiles: random detail comes from the
seed and the texel's place, or from a lattice that is the whole picture's. What is written is the same, to a texel's rounding, however it is cut.
"""

import copyreg
import mmap
import multiprocessing
import os
import sys
import shutil
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor

import numpy as np

from toolcommon import reflectance

from . import par
from .window import Window, MEMO


def _reopen(path, dtype, shape):
  return np.memmap(path, dtype=dtype, mode="r", shape=shape)


def _reduce_memmap(a):
  """A spilled array goes between processes as the name of its file, not as its bytes: the one that gets it maps the file."""
  path = getattr(a, "filename", None)
  if path and a.flags.c_contiguous and a.nbytes == os.path.getsize(path) and getattr(a, "offset", 0) == 0:
    return _reopen, (str(path), a.dtype.str, a.shape)
  return np.ndarray.__reduce__(np.asarray(a))


copyreg.pickle(np.memmap, _reduce_memmap)


class Shared:
  """An array of anonymous shared memory: the workers that are forked after it is made write to it, and the process that made it reads what they wrote."""

  def __init__(self, shape, dtype=np.uint8):
    self.shape = tuple(shape)
    self.mm = mmap.mmap(-1, max(1, int(np.prod(self.shape, dtype=np.int64)) * np.dtype(dtype).itemsize))
    self.array = np.frombuffer(self.mm, dtype).reshape(self.shape)


def halo_for(texel: float, cell: float, detail: float, want_relief: bool, presets=()) -> int:
  """The texels about a tile that its filters reach into. The painter's own reach is about 130 units; the relief's finest blur, of `detail` metres, 4 sigmas of it
  (its broad blur is of the whole picture, made once)."""
  units = 160.0
  for preset in presets:
    # the water that stands over low ground reaches so far from a beck
    for key in ("flood", "meadows"):
      if key in preset:
        units = max(units, preset[key]["reach"] + 30.0)
  if want_relief:
    units = max(units, 4.0 * detail + 40.0)
  return int(np.ceil(units / texel)) + 8


def release_memory():
  """Gives back to the system what the allocator holds of freed arrays: the planning's transients are gigabytes, and the workers are forked after it."""
  import ctypes
  import gc
  gc.collect()
  try:
    libc = ctypes.CDLL(None)
    if hasattr(libc, "malloc_zone_pressure_relief"):  # macOS
      libc.malloc_zone_pressure_relief(None, 0)
    elif hasattr(libc, "malloc_trim"):  # glibc
      libc.malloc_trim(0)
  except OSError:
    pass


BORDER_WORKERS = 6  # the most workers on the land past the map's edge
SPILL_MIN = 4 << 20  # an array of at least this many bytes is spilled


def spill(a, folder: str, name: str):
  """An array that is only read from now on, as a memory-mapped file under `folder`: the workers share its pages, and the system may take them back, where
  the array in memory is private to the process that made it and cannot be."""
  if not isinstance(a, np.ndarray) or a.nbytes < SPILL_MIN or isinstance(a, np.memmap):
    return a
  path = os.path.join(folder, name + ".raw")
  np.ascontiguousarray(a).tofile(path)
  return np.memmap(path, dtype=a.dtype, mode="r", shape=a.shape)


def spill_group(grp, folder: str, index: int):
  """The arrays that a group's tiles only read (its inputs, its plan, its broad land), spilled, and what the generators drew for its noise."""
  from . import ground as g
  done = {}  # an array that two names hold stays one

  def once(a, name):
    if id(a) not in done:
      done[id(a)] = (a, spill(a, folder, f"g{index}-{name}"))  # the original is kept until the end, so that its id is not another's
    return done[id(a)][1]

  inp = grp.inp
  for name in ("heights", "terrain", "front", "city", "garden_city", "survey", "cinders"):
    value = getattr(inp, name, None)
    if isinstance(value, np.ndarray):
      setattr(inp, name, once(value, name))
  if inp.rails is not None:
    for name in ("bed", "sleepers", "raised"):
      setattr(inp.rails, name, once(getattr(inp.rails, name), "rails-" + name))
  if inp.road_widths is not None:
    for name, value in list(vars(inp.road_widths).items()):
      if isinstance(value, np.ndarray):
        setattr(inp.road_widths, name, once(value, "widths-" + name))
  plan = grp.plan
  if plan is not None:
    for name, value in list(vars(plan).items()):
      if isinstance(value, np.ndarray):
        setattr(plan, name, once(value, "plan-" + name))
      elif hasattr(value, "__dict__"):
        for sub, v in list(vars(value).items()):
          if isinstance(v, np.ndarray):
            setattr(value, sub, once(v, f"plan-{name}-{sub}"))
      elif isinstance(value, tuple) and value and all(isinstance(v, np.ndarray) for v in value):
        setattr(plan, name, tuple(once(v, f"plan-{name}-{k}") for k, v in enumerate(value)))
      elif isinstance(value, tuple):
        if value and isinstance(value[0], tuple) and isinstance(value[0][0], np.ndarray):  # the villages' zones, and their size
          setattr(plan, name, (tuple(once(v, f"plan-{name}-{k}") for k, v in enumerate(value[0])), value[1]))
  if grp.broad is not None:
    grp.broad = once(grp.broad, "broad")

  def spilled(value, name):
    if isinstance(value, np.ndarray) and value.nbytes >= SPILL_MIN:
      return once(value, name)
    if isinstance(value, tuple) and any(isinstance(v, np.ndarray) for v in value):
      return tuple(spilled(v, f"{name}-{k}") for k, v in enumerate(value))
    return value

  # what the pieces measured of the whole picture, once, for every tile: the inputs' own, which travel with the group
  for n, (key, value) in enumerate(list(inp.measures.items())):
    inp.measures[key] = spilled(value, f"measure-{index}-{n}")
  for key, hit in list(g.LATTICES.items()):
    if isinstance(hit[0], np.ndarray) and hit[0].nbytes >= SPILL_MIN:
      g.LATTICES[key] = (spill(hit[0], folder, f"lattice-{abs(hash(key))}"), hit[1], hit[2])


def to_u8(a):
  return np.round(np.clip(a, 0.0, 1.0) * 255).astype(np.uint8)


class Picture:
  """One season's ground: its preset and the arrays it is written into, and where it is saved."""

  def __init__(self, args, preset: dict, seed: int, pixels: int, allocate: bool = True):
    self.args, self.preset, self.seed, self.pixels = args, preset, seed, pixels
    self.relief = bool(args.normalmap or args.specularmap or args.height_image)
    self.rgb = self.spec = self.normal = self.height = None
    self.black = self.white = 0  # the texels of the height image that are 0 and 1, for the report
    if allocate:
      self.allocate()

  def allocate(self):
    """The shared arrays that the tiles are written into. They are made by the process that forks the workers, and not by the one that plans."""
    pixels, args = self.pixels, self.args
    self.rgb = Shared((pixels, pixels, 3))
    self.spec = Shared((pixels, pixels)) if args.specularmap else None
    self.normal = Shared((pixels, pixels, 3)) if args.normalmap else None
    self.height = Shared((pixels, pixels)) if args.height_image else None


class Group:
  """The pictures that are painted over one heightmap and one terrain, the seasons of it, with what they share."""

  def __init__(self, pics, inp):
    self.pics, self.inp = pics, inp
    self.plan = self.broad = None
    self.halo = 0
    self.whole = []  # what in its presets is not yet painted in tiles, if it is painted whole


GROUP = None  # the group being painted: inherited by the workers, which are forked after it is made


def group_key(args):
  return (args.heightmap, tuple(args.size), args.pixels, args.terrain, args.front, tuple(getattr(args, "fields_size", None) or ()),
          args.preset, args.seed, bool(getattr(args, "front_coarse", False)))


def group_jobs(jobs):
  """The `terrainfu ground` commands in `jobs`, parsed, as lists of those painted over the same heightmap and terrain, the seasons of one picture, in order."""
  groups = {}
  for args in jobs:
    groups.setdefault(group_key(args), []).append(args)
  return list(groups.values())


def prepare_group(argl, notes=None, allocate: bool = True):
  """A group: its inputs read, its plan made, its lattices drawn."""
  from . import ground as g
  from . import plan as planmod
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
    pics.append(Picture(args, preset, seed, inp.pixels, allocate))
  grp = Group(pics, inp)
  grp.whole = sorted({k for p in pics for k in g.unwindowed(p.preset)})
  if grp.whole:
    return grp
  first_pic = pics[0]
  grp.plan = planmod.make_plan(inp, first_pic.preset, first_pic.seed, inp.coarse_front, notes=(lambda n, s: notes(n, s, first.output)) if notes else None)
  texel = inp.size[0] / inp.pixels
  want_relief = any(p.relief for p in pics)
  if want_relief:
    began = time.time()
    grp.broad = g.broad_land(inp.heights, inp.z_range, first.cell, inp.pixels, inp.size).astype(np.float32)
    if notes:
      notes("broad land", time.time() - began, first.output)
  grp.halo = halo_for(texel, first.cell, first.height_detail, want_relief, [p.preset for p in pics])
  # the lattices of every season, drawn in order and once, on a window of a few texels; the workers read them
  began = time.time()
  for pic in pics:
    g.ground(**inp.arguments(pic.preset, pic.seed, plan=grp.plan, win=Window(inp.pixels, (0, 8), (0, 8))))
    MEMO.clear()
  if notes:
    notes("lattices", time.time() - began, first.output)
  # (after the lattices, one of which holds where the hedges stand) the models' lines, the parcels' borders that carry a hedge or a wall, and the detail map, which holds their distance
  from . import borders
  borders_args = next((a for a in argl if getattr(a, "borders_dat", None)), None)
  detail_args = next((a for a in argl if getattr(a, "detail_image", None)), None)
  segments = None
  if (borders_args or detail_args) and not getattr(first, "edge_map", None):
    began = time.time()
    segments = borders.borders_of_plan(grp.plan, inp, inp.size[0], inp.pixels, first_pic.seed, first_pic.preset["parcel"], g.WALL_SHARE, preset=first_pic.preset)
    if segments is not None and borders_args:
      borders.write_borders_dat(borders_args.borders_dat, *segments[:5], segments[7])
    if notes:
      notes("borders", time.time() - began, first.output)
  if detail_args is not None:
    from . import detailmap
    began = time.time()
    pixels_out = detail_args.detail_pixels or min(inp.pixels, 4096)
    near = None
    if segments is not None and len(segments[0]):
      hedged = segments[4] != borders.ORCHARD  # a row of orchard trees has no foot of its own to darken
      near = borders.distance_to_borders(*(a[hedged] for a in segments[:4]), inp.size[0], pixels_out)
    land = borders.land_of_inputs(inp, inp.size[0], pixels_out)
    detailmap.write_detail(detail_args.detail_image, grp.plan.road_edge, inp.size, pixels_out, near, grp.plan.road_width,
                           None if land is None else land.built)
    if notes:
      notes("detail map", time.time() - began, first.output)
  return grp


def _plan_main(argl, folder: str, index: int, send):
  """What the planning child does: plans the group, spills what its tiles read, and sends the group, the lattices, and what it timed."""
  from . import ground as g
  heard = []
  try:
    grp = prepare_group(argl, lambda name, seconds, output=None: heard.append((name, seconds, output)), allocate=False)
    if not grp.whole:
      spill_group(grp, folder, index)
    send.send((None, grp, dict(g.LATTICES), heard))
  except BaseException:
    import traceback
    send.send((traceback.format_exc(), None, None, heard))
  finally:
    send.close()


def plan_in_child(argl, notes, folder: str, index: int):
  """A group, planned by a process of its own that writes what the tiles read to files under `folder` and ends: the process that forks the workers holds the
  names of the files and maps them, and none of the planning's memory, which is gigabytes of what the allocator will not give back. Returns the group,
  and sets the lattices that its tiles draw on; the measures are the group's own (`inp.measures`).

  The child is started afresh, not forked: a fork of a process with other threads running (quemap's, or the encoders') may inherit a lock held for ever."""
  from . import ground as g
  ctx = multiprocessing.get_context("spawn")
  receive, send = ctx.Pipe(duplex=False)
  child = ctx.Process(target=_plan_main, args=(argl, folder, index, send))
  child.start()
  send.close()
  try:
    error, grp, lattices, heard = receive.recv()
  except EOFError:
    child.join()
    raise RuntimeError(f"terrainfu tiles: the planning process ended without a word (exit {child.exitcode})")
  child.join()
  for name, seconds, output in heard:
    notes(name, seconds, output)
  if error:
    raise RuntimeError("terrainfu tiles: planning failed:\n" + error)
  g.LATTICES.update(lattices)
  for pic in grp.pics:
    pic.allocate()
  return grp


def paint_tile(tile):
  """One tile of the group in all its seasons: written to the shared arrays. Returns the height image's black and white texels, by season."""
  from . import ground as g
  from .ringedge import soften_at_edge
  r0, r1, c0, c1 = tile
  grp = GROUP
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
        pic.spec.array[r0:r1, c0:c1] = to_u8(reflectance(specular[..., 0][inner]))
      if pic.height is not None:
        h = height[inner]
        pic.height.array[r0:r1, c0:c1] = to_u8(h)
        black, white = int((h <= 0).sum()), int((h >= 1).sum())
      del normal, specular, height
    counts.append((black, white))
    del crops, masks
  MEMO.clear()
  return counts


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
        pic.spec.array[...] = to_u8(reflectance(specular[..., 0]))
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


def carry_moat(grp, maps):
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
    # the map's picture of the season: the array its tiles wrote, or, if the map was painted by another process, its file
    source = maps.get(os.path.abspath(pic.args.edge_map))
    if source is None:
      source = pic.args.edge_map
      if not os.path.exists(source):
        raise SystemExit(f"terrainfu tiles: the moat's map picture {source} is not painted")
    rgb = pic.rgb.array.astype(np.float32) / 255.0
    rgb = carry_onto_ring(rgb, pic.args.size[0], source, pic.args.fields_size[0], pic.args.edge_ease, keep=water, steep=steep)
    pic.rgb.array[...] = to_u8(rgb)
    del rgb


def run(jobs, workers: int = None, tile: int = 512, log=None, written=None):
  """Paints the grounds that `jobs`, parsed `terrainfu ground` arguments, ask for, writes their files, and returns the seconds taken by part.

  The groups go one at a time, each planned when the one before it is painted and its arrays are let go, so that the machine holds one group's plan and no more;
  the moat's (`--edge-map`) after the map's, whose picture it carries past the map's edge. `written(path)` is told of each picture the moment it is in place."""
  log = log or (lambda *a: print(*a, file=sys.stderr))
  workers = workers or max(1, (os.cpu_count() or 2))
  began = time.time()
  times = {"planning": 0.0, "tiles": 0.0, "encoding": 0.0}

  def notes(name, seconds, output=None):
    log(f"terrainfu tiles: {os.path.basename(output or '')}: {name} {seconds:.1f} s")
    times[name] = times.get(name, 0.0) + seconds

  folder = tempfile.mkdtemp(prefix="terrainfu-")
  encoders = None
  futures = []
  maps = {}  # the map's pictures, as arrays, for the moat's
  try:
    global GROUP
    from . import ground as g
    ordered = sorted(group_jobs(jobs), key=lambda argl: bool(getattr(argl[0], "edge_map", None)))
    for index, argl in enumerate(ordered):
      mark = time.time()
      # no thread of this process is alive when it forks the workers: a fork of a threaded process may inherit a lock held for ever. The last group's
      # pictures are written first
      mark_wait = time.time()
      for f in futures:
        f.result()
      futures.clear()
      if encoders is not None:
        encoders.shutdown()
        encoders = None
      times["encoding"] += time.time() - mark_wait
      if any(g.unwindowed(g.PRESETS[a.preset]) for a in argl):
        grp = prepare_group(argl, notes)  # painted whole, in this process
      else:
        grp = plan_in_child(argl, notes, folder, index)
      GROUP = grp
      times["planning"] += time.time() - mark
      name = os.path.basename(argl[0].output)
      mark = time.time()
      if grp.whole:
        log(f"terrainfu tiles: {name}: painted whole, for {', '.join(grp.whole)}")
        paint_whole(grp)
      else:
        # the border's workers hold more than the map's, for a reason not yet found, and fewer of them are forked
        moat_group = any(getattr(p.args, "edge_map", None) for p in grp.pics)
        paint_tiles(grp, min(workers, BORDER_WORKERS) if moat_group else workers, tile, log)
      times["tiles"] += time.time() - mark
      log(f"terrainfu tiles: {name}: painted, {time.time() - mark:.0f} s")
      mark = time.time()
      moat = any(getattr(p.args, "edge_map", None) for p in grp.pics)
      if moat:
        carry_moat(grp, maps)
      else:
        for pic in grp.pics:
          maps[os.path.abspath(pic.args.output)] = pic.rgb.array
      encoders = ThreadPoolExecutor(2, thread_name_prefix="encode")
      for pic in grp.pics:
        futures.append(encoders.submit(encode, pic, written))
      times["encoding"] += time.time() - mark
      report_heights(grp, log)
      # what the group planned is let go before the next is planned
      grp.plan = grp.broad = None
      grp.inp.measures.clear()
      g.LATTICES.clear()
      release_memory()
    mark = time.time()
    for f in futures:
      f.result()
    times["encoding"] += time.time() - mark
  finally:
    if encoders is not None:
      encoders.shutdown()
    shutil.rmtree(folder, ignore_errors=True)
  times["total"] = time.time() - began
  return times


def paint_tiles(grp, workers: int, tile: int, log):
  """A group's tiles, on `workers` processes forked now, so that they read its plan as it stands."""
  tl = tiles_of(grp.inp.pixels, tile)
  ctx = multiprocessing.get_context("fork")
  with ctx.Pool(workers, initializer=_worker_start, maxtasksperchild=5) as pool:
    for counts in pool.imap_unordered(paint_tile, tl, chunksize=1):
      for pic, (b, w) in zip(grp.pics, counts):
        pic.black += b
        pic.white += w


def report_heights(grp, log):
  """What `terrainfu ground` says of the height image it wrote: its range, and the share of it that is black and white."""
  from . import ground as g
  for pic in grp.pics:
    args = pic.args
    if not args.height_image:
      continue
    depth = tuple(args.height_range)
    texels = grp.inp.pixels ** 2
    texel = args.size[0] / args.pixels
    log(f"terrainfu ground: the height is the relief less its {args.height_detail:g} m blur, from {depth[0]:+g} m (black, {100 * pic.black / texels:.1f}% of it) "
        f"to {depth[1]:+g} m (white, {100 * pic.white / texels:.1f}%): `parallax {g.true_parallax(depth, texel):.2f}` shifts the ground as deep, at {texel:.2f} m a texel; "
        f"flat ground lies at {g.flat_height(depth):.3f} of it, `parallax_plane {g.flat_height(depth):.3f}`")


def main(argv):
  """`terrainfu tiles [--tile N] [--workers N] -- <ground arguments> -- <ground arguments> ...`: the grounds, in tiles, by a program of its own, as acemap runs them.
  It prints a line, `written PATH`, to its standard output as each picture is in place, which is what quemap's early start waits for."""
  import argparse
  from . import ground as g

  parser = argparse.ArgumentParser(prog="terrainfu tiles", description=main.__doc__)
  parser.add_argument("--tile", type=int, default=512, help="the tile's size in texels (default 512)")
  parser.add_argument("--only", type=float, nargs=4, metavar=("X0", "Y0", "X1", "Y1"), help="paint only the tiles that a box of the map's world units touches, for a look")
  parser.add_argument("--workers", type=int, default=0, help="the workers painting a group's tiles (default: the cores, less two for quemap)")
  head, *chunks = _split(argv)
  options = parser.parse_args(head)
  jobs = []
  for chunk in chunks:
    sub = argparse.ArgumentParser()
    g.add_arguments(sub)
    jobs.append(sub.parse_args(chunk))
  if not jobs:
    parser.error("no pictures: put each picture's `terrainfu ground` arguments after a `--`")
  workers = options.workers or max(1, (os.cpu_count() or 4) - 2)
  if options.only:
    x0, y0, x1, y1 = options.only
    half = jobs[0].size[0] / 2
    every = tiles_of

    def touching(pixels, tile):
      per = jobs[0].size[0] / pixels
      return [t for t in every(pixels, tile) if t[2] * per - half <= x1 and t[3] * per - half >= x0 and half - t[1] * per <= y1 and half - t[0] * per >= y0]
    globals()["tiles_of"] = touching

  def written(path):
    print(f"written {path}", flush=True)

  run(jobs, workers=workers, tile=options.tile, written=written)
  return 0


def _split(words):
  """`words` cut at each `--`: what comes before the first, and each command after one."""
  parts = [[]]
  for w in words:
    if w == "--":
      parts.append([])
    else:
      parts[-1].append(w)
  return parts
