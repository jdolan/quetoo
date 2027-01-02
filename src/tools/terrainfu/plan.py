"""What the painter measures over the whole picture, once, so that a tile need not: the distances to the roads, the rivers and the front, the shell
craters and holes, the villages' extent and the deviation of the lie of the land. A distance reaches farther than any halo, and a list drawn from a
generator is drawn in order, so a tile reads these from the plan, and the plan is made before the tiles are, in the process that forks them."""

from types import SimpleNamespace

import numpy as np

from . import country
from .front import DEAL, Front, line_fields
from .window import Window


def make_plan(inp, preset: dict, seed: int, coarse_front: bool = False, notes=None) -> SimpleNamespace:
  """The plan for painting `inp` (`ground.Inputs`) in `preset`. `notes`, if given, is called with each measure's name and its seconds."""
  import time
  from .ground import (at_texels, painted_road_edges, river_edge_distance, scatter_keep, kept_mask)

  def timed(name, make):
    began = time.time()
    out = make()
    from .tiled import release_memory
    release_memory()  # what the step held in passing is given back to the system, or the next step's peak stands on top of it
    if notes:
      notes(name, time.time() - began)
    return out

  size, pixels = inp.size, inp.pixels
  sx = size[0]
  texel = sx / pixels
  plan = SimpleNamespace(road_edge=None, road_width=None, river_edge=None, front=None, craters=None, craters_state=None, girdle=None, holes=None,
                         paths=None, summit_ponds=None, braids=None, hedge=None, lie_std=None)
  terrain = inp.terrain
  if terrain is None and inp.front is not None:
    terrain = np.zeros((2, 2, 3), dtype=np.float32)

  if terrain is not None:
    def edges():
      (road_edge, road_width), river_edge = (painted_road_edges(terrain[..., 0], pixels, texel, inp.road_widths), river_edge_distance(terrain[..., 2], pixels, texel))
      f32 = lambda a: None if a is None else np.asarray(a, dtype=np.float32)
      return f32(road_edge), f32(road_width), f32(river_edge)
    plan.road_edge, plan.road_width, plan.river_edge = timed("road and river edges", edges)

  if inp.front is not None and "front" in preset:
    p = preset["front"]
    mask = np.clip(at_texels(np.asarray(inp.front, dtype=np.float32), pixels), 0.0, 1.0)
    rivers = None if terrain is None else at_texels(terrain[..., 2], pixels)
    if not coarse_front:
      d, axis, reach = timed("front lines", lambda: line_fields(mask, size, p["level"], rivers))
      plan.front = SimpleNamespace(d=np.asarray(d, dtype=np.float32), axis=axis, reach=np.asarray(reach, dtype=np.float32))
    else:
      plan.front = SimpleNamespace(d=None, axis=None, reach=None)
    del mask
    # the craters are dealt by the first `Front` made, on a window of a few texels, which draws what the generator draws before them as a tile would
    plan.craters = DEAL

    def deal():
      Front(inp.front, size, pixels, preset, seed, None, rivers, coarse_front, Window(pixels, (0, 8), (0, 8)), plan)
    timed("craters", deal)
    del rivers

  if "girdle" in preset and inp.built:
    whole = inp.built
    if "rubble" in preset:
      whole = [b for b in whole if not b[0].startswith("ruin_")]
    if whole:
      airfields = [b for b in inp.boxes if b[2] - b[0] > 100.0]
      keep = kept_mask(airfields, size, 2048) if airfields else None
      plan.girdle = timed("villages", lambda: country.girdle_zones(whole, size, preset, seed, pixels, keep)) or False

  if "scatter" in preset and inp.front is not None:
    keep = scatter_keep(inp.boxes, terrain, inp.built, size)
    plan.holes = timed("holes", lambda: country.holes_dealt(inp.front, keep, size, preset, seed, pixels)) or False

  if "paths" in preset and inp.front is not None:
    plan.paths = timed("paths", lambda: country.paths_drawn(inp.front, size, preset, seed, pixels)) or False

  if "summits" in preset:
    plan.summit_ponds = timed("summits' ponds", lambda: country.summit_ponds(inp.heights, size, inp.z_range, preset, seed, pixels, inp.measures)) or False

  if "braids" in preset:
    plan.braids = timed("braids' deviation", lambda: country.braids_deviation(size, preset, seed, pixels))

  if "lie" in preset:
    plan.lie_std = timed("lie deviation", lambda: lie_deviation(inp, preset, seed))
  return plan


def lie_deviation(inp, preset: dict, seed: int) -> float:
  """The deviation of the chalk's pattern over the whole picture, which `country.lie` divides by: measured in bands of rows, so that its arrays stay small."""
  pixels = inp.pixels
  half = max(pixels // 2, 16)
  total = total_sq = 0.0
  count = 0
  band = 512
  margin = country.lie_margin(inp.size, half)
  for r in range(0, half, band):
    hwin = Window(half, (max(0, r - margin), min(half, r + band + margin)))
    pattern, _, _ = country.lie_pattern(inp.heights, inp.size, inp.z_range, preset, seed, hwin, half, inp.measures)
    inner = pattern[r - hwin.r0:r - hwin.r0 + band]
    total += float(inner.sum(dtype=np.float64))
    total_sq += float(np.square(inner, dtype=np.float32).sum(dtype=np.float64))
    count += inner.size
  mean = total / count
  return float(np.sqrt(max(total_sq / count - mean * mean, 0.0)))
