"""Draw no man's land, and paint it into a terrain's ground.

The front is a band of cratered, trench-cut ground, browns and greys, across the farmland. It is a mask, a
greyscale image over the terrain's extent as the terrain map is, which `terrainfu ground --front` paints
the band by, wherever it is white, and `terrainfu chart --front` draws the front on the chart by, its trenches
where the ground's are, along `lines`. `terrainfu mask --front` keeps the grass out of it, and `terrainfu front
--clear-woods` the trees. `terrainfu front` draws that mask from a few points, so that it can be drawn again
when the ground changes.

The mask has a core, in white, which is no man's land proper, and fades to nothing on either side over a few
hundred metres, the shelling thinning out. The front-line trenches lie where the mask falls to a level, 0.8 by
default, along both edges of the core, so that the mask alone says where they run; and each team's rear lies
beyond, in the fade, where the support trench and the communication trenches run back from them.

Inside the band the ground is churned earth, in browns, greys and pale chalk spoil: shell craters of many sizes,
overlapping, the largest rimmed and some holding water; no crops, hedges or woods, but for the splintered stumps
of the woods; trenches in zig-zag, whose traverses stand out from the air, with their spoil heaped beside them;
and belts of barbed wire in front of the trenches, darker. Trenches break at rivers. The craters sink into the
normal map and their water shines in the specular map, as the trenches sink into it.

Nothing here is random but by a seed: the same mask and seed paint the same ground, and at any resolution the same
craters, in the same places, the finer the sharper. It needs numpy and scipy, and Pillow to read and write the mask.
"""

import os
import sys

import numpy as np

from toolcommon import at_pixels, load_rgb, open_image, smoothstep

from . import par
from .window import Window, remembered

# the mask's level at the front-line trenches, along the edges of its core
LEVEL = 0.8
# how much, at most, the water of a crater shines in the specular map, 110 of 255 (Jay's film, 28 Dec 2026): the four seasons share
# summer's normal map, where a crater that is flooded in autumn or spring, or frozen in winter, still has its walls, and a bright pool
# throws the sun back in ragged white pieces, which the darker mud shows as flecks like snow
POOL_SHINE = 110.0 / 255.0

# the cells of the grid the craters are dealt to, in units: each falls anywhere within its cell, so that it lies in
# the world, and not at a texel
CRATER_CELL = 4.0
# a coarse front is painted for a texel that cannot hold a trench or a coil of wire, which are 3 to 9 units wide, nor a crater under
# its own size, as a ring's ground at 8 units a texel cannot: earth, and the craters that it can hold, with no trench cut and no wire,
# and craters of at least this many texels across
COARSE_CRATER = 0.6

# the earth, craters, trenches and wire the front paints; the colours are RGB bytes, the lengths are in units
FRONT = {
  "level": LEVEL,
  "earth": ((138, 116, 88), (106, 90, 72), (122, 114, 100), (92, 78, 60)),  # dry, dark, grey, mud
  "chalk": (178, 168, 146),  # the spoil of fresh craters and trenches, the Somme's chalk
  "mud": (62, 55, 45),  # the floor of the craters, and of the trenches
  "scorch": (50, 46, 42),  # the burned ground about the largest of them
  "stump": (58, 48, 38),
  "wire": (54, 49, 43),
  "water": (74, 78, 68),
  # the craters' radii, in units, and for each the share of the core they cover, which overlap and
  # churn it; their depth is a fraction of the radius, and a share of those from the second radius
  # up hold water
  "radii": ((3.5, 0.30), (6.0, 0.30), (10.0, 0.28), (16.0, 0.22), (26.0, 0.15), (42.0, 0.08)),
  "depth": (0.18, 0.30),
  "pools": 0.2,
  # the trenches: the front line's half-width and depth, the zig-zag's amplitude and period, the
  # support line's distance behind it, the communication trenches' spacing, and the spoil's width
  "trench": 3.0,
  "trench_depth": 2.2,
  "zigzag": (6.0, 34.0),
  "support": 58.0,
  "comm": (230.0, 2.0),
  "parapet": (4.5, 0.9),
  # the wire's belts: their distance in front of the trench, their width, and how dark
  "wire_at": (20.0, 34.0),
  "wire_width": 4.0,
  # the shine of dry earth, of mud and of the craters' water, from 0 to 1
  "shine": {"earth": 0.06, "mud": 0.20, "water": 0.85},
}


class FrontError(ValueError):
  pass


def fade_at(level: float) -> float:
  """How far across a fade, from 0 to 1, a smoothstep down from 1 has fallen to `level`."""
  t = np.linspace(0.0, 1.0, 1001)
  return float(np.interp(level, (1.0 - smoothstep(0.0, 1.0, t))[::-1], t[::-1]))


def smooth_path(points, rounds: int = 3):
  """The polyline through points, its corners cut by Chaikin's method, each point kept with its own width."""
  p = np.asarray(points, dtype=np.float64)
  for _ in range(rounds):
    q = 0.75 * p[:-1] + 0.25 * p[1:]
    r = 0.25 * p[:-1] + 0.75 * p[1:]
    out = np.empty((2 * len(q), p.shape[1]))
    out[0::2], out[1::2] = q, r
    p = np.vstack((p[:1], out, p[-1:]))
  return p


def draw(points, size: float, pixels: int, fade: float = 450.0, seed: int = 1916, wander: float = 40.0,
         level: float = LEVEL):
  """The mask of a front through `points`, as an array of `pixels` square of values from 0 to 1.

  Each point is (x, y, half), where `half` is half the width, in units, between the front-line trenches
  there: about 150 to 300, for a no man's land of 300 to 600. The front runs through the points in order, with
  its corners cut, so that it kinks and bends as the points do, and wanders from side to side by up to `wander`
  units. The mask is 1 within the trenches, falling to nothing over `fade` more units on either side.
  """
  from scipy.spatial import cKDTree
  if len(points) < 2:
    raise FrontError("a front needs at least two points")
  if pixels < 2 or size <= 0 or fade <= 0:
    raise FrontError("the size and the fade must be positive, and the mask at least 2 pixels")
  rng = np.random.default_rng(seed)

  path = smooth_path(points)
  seg = np.hypot(*np.diff(path[:, :2], axis=0).T)
  dist = np.concatenate(([0.0], np.cumsum(seg)))
  step = max(size / pixels, 8.0)
  along = np.arange(0.0, dist[-1] + step, step)
  line = np.column_stack([np.interp(along, dist, path[:, k]) for k in range(3)])

  # a slow wander, across the line
  tangent = np.gradient(line[:, :2], axis=0)
  tangent /= np.maximum(np.linalg.norm(tangent, axis=1, keepdims=True), 1e-9)
  knots = rng.standard_normal(int(along[-1] / 350.0) + 4)
  sway = np.interp(along / 350.0, np.arange(len(knots)), knots) * wander * 0.6
  line[:, 0] += -tangent[:, 1] * sway
  line[:, 1] += tangent[:, 0] * sway

  edge = (np.arange(pixels) / (pixels - 1) - 0.5) * size
  x, y = np.meshgrid(edge, -edge)
  near, index = cKDTree(line[:, :2]).query(np.column_stack((x.ravel(), y.ravel())))
  half = line[index, 2]
  fall = (near - (half - fade_at(level) * fade)) / fade
  return (1.0 - smoothstep(0.0, 1.0, np.clip(fall, 0.0, 1.0))).reshape(pixels, pixels).astype(np.float32)


def from_band(band, size: float, fade: float = 450.0):
  """The mask of a front painted as a band, as a map's .xcf holds it: the shelled ground as it shows from the air.

  The band's edges are where the mask is a half, which a drawn front's mask is `fade` / 2 beyond the middle of its
  fade: the mask is 1 inside the band, falls to a half at its edges, and to nothing `fade` / 2 beyond them, as
  `draw`'s falls, so that the front-line trenches, where it is LEVEL, lie inside the band, about a fifth of `fade`
  from its edges. So a drawn front's mask, cut at a half and faded again, comes back as it was. `band` is booleans,
  square, over the terrain's extent of `size` units."""
  from scipy.ndimage import distance_transform_edt
  band = np.asarray(band, dtype=bool)
  if not band.any() or band.all():
    return band.astype(np.float32)
  texel = size / band.shape[0]
  # each texel's distance from the band's edge, which lies half a texel from the middles of those either side of it
  inside = distance_transform_edt(band) * texel - 0.5 * texel
  outside = distance_transform_edt(~band) * texel - 0.5 * texel
  across = np.where(band, -inside, outside) / fade + 0.5
  return (1.0 - smoothstep(0.0, 1.0, np.clip(across, 0.0, 1.0))).astype(np.float32)


def standing(mask):
  """How much of a wood the front leaves standing, from 0 to 1, where its mask is as given: none where it is
  0.8 or more, between the front-line trenches, and all of it where it is 0."""
  return np.clip(1.0 - mask * 1.25, 0.0, 1.0)


def clear_woods(terrain, front):
  """The terrain map with its woods thinned out of the front, so that no tree is planted there: where the
  mask is 1 the green is 0, and it comes back as the mask fades. The mask is any size; it is sampled at the
  terrain map's pixels, which lie on the same extent."""
  out = np.array(terrain, copy=True)
  out[..., 1] *= standing(at_pixels(front, terrain.shape))
  return out


def hash_cells(k, salt):
  """A number from 0 to 1 from each integer in `k` and a salt, the same on every run. It is not `detail.hash_keys`: the
  front is painted from these numbers, and a different mix would paint it differently."""
  h = (np.asarray(k, dtype=np.int64) * 73856093) ^ (salt * 19349663 + 83492791)
  h = (h ^ (h >> 13)) * 1274126177
  return ((h ^ (h >> 16)) & 0xffffff) / float(0x1000000)


def zigzag(u, amplitude, period, phase=0.0):
  """A wave of squared-off teeth: `amplitude` either way, a fire bay and a traverse in each `period`."""
  return amplitude * np.clip(2.2 * np.sin(2 * np.pi * (u / period + phase)), -1.0, 1.0)


def ribbon(distance, width, texel):
  """The coverage of a line of this half-width, from 0 to 1, at a distance from its middle, in units, for texels
  `texel` units across."""
  return np.clip((width + 0.5 * texel - np.abs(distance)) / texel, 0.0, 1.0)


def line_fields(mask, size, level: float = LEVEL, rivers=None):
  """What `lines` is made of, over the whole picture: the signed distance `d` to the front-line trenches, the unit `axis` of the front's run (None where
  there is no core), and the `reach` of the trenches. They are measures of the whole picture, from distances that no tile's halo holds, and are made once."""
  from scipy.ndimage import distance_transform_edt
  from .par import gaussian_filter
  pixels = mask.shape[0]
  sx, sy = size
  texel = sx / pixels
  xs = (-sx / 2 + (np.arange(pixels) + 0.5) / pixels * sx).astype(np.float32)
  ys = (sy / 2 - (np.arange(pixels) + 0.5) / pixels * sy).astype(np.float32)

  core = mask >= level
  if float(mask.max()) > 0.05 and core.any() and not core.all():
    outside, inside = par.together(lambda: distance_transform_edt(~core), lambda: distance_transform_edt(core))  # at once: the transform does not cut into bands
    d = (outside - inside).astype(np.float32) * texel
    del outside, inside
    d = gaussian_filter(d, 1.0)
    # the front's run, from the core's principal axis, along which the traverses and the communication trenches lie
    ky, kx = np.nonzero(core[::4, ::4])
    pts = np.column_stack((xs[kx * 4], ys[ky * 4])) - [xs[kx * 4].mean(), ys[ky * 4].mean()]
    axis = np.linalg.svd(pts, full_matrices=False)[2][0].astype(np.float32)
    del ky, kx, pts
  else:
    d = np.full(mask.shape, 1e4, dtype=np.float32)
    axis = None

  break_at = np.ones(mask.shape, dtype=np.float32)
  if rivers is not None:
    from .par import maximum_filter
    near = maximum_filter(rivers, size=max(3, int(round(24.0 / texel)) | 1))
    break_at = 1.0 - smoothstep(0.1, 0.5, gaussian_filter(near, 1.0))
  return d, axis, smoothstep(0.12, 0.35, mask) * break_at


def run_of(axis, x, y):
  """The distance along the front's run at the points `x`, `y`, from `line_fields`' axis."""
  return x * axis[0] + y * axis[1] if axis is not None else x * 0.0 + y


def lines(mask, size, level: float = LEVEL, rivers=None):
  """Where the front's lines run, at the texels of a mask already sampled at them, square, over the terrain's
  extent of `size` (X, Y), from its north-west corner:
  - `d`, the signed distance to the front-line trenches, in units: positive in either team's rear, negative in
    no man's land;
  - `u`, the distance along the front's run, the core's principal axis, by which the traverses and the
    communication trenches are spaced;
  - `reach`, from 0 to 1, how much of a trench or of the wire there is: it thins out in the rear as the mask
    does, and breaks at `rivers`, the terrain map's at the same texels, if they are given.
  `terrainfu ground` paints the trenches along them, and `terrainfu chart` draws them, so that they lie alike."""
  d, axis, reach = line_fields(mask, size, level, rivers)
  pixels = mask.shape[0]
  sx, sy = size
  xs = (-sx / 2 + (np.arange(pixels) + 0.5) / pixels * sx).astype(np.float32)
  ys = (sy / 2 - (np.arange(pixels) + 0.5) / pixels * sy).astype(np.float32)
  x, y = np.meshgrid(xs, ys)
  return d, run_of(axis, x, y), reach


def trenches(d, u, p, texel, half=None):
  """The front's trenches along `lines`, each as how much of a texel it covers, from 0 to 1, before their reach:
  the front line, in zig-zag along d = 0; the support line behind it, its traverses a half period on; and the
  communication trenches running back from the front line through the support line, each its own length, with a
  zig-zag of its own as it goes. `half` is the front line's half-width, the preset's by default, and the others'
  are in proportion to it."""
  amplitude, period = p["zigzag"]
  half = p["trench"] if half is None else half
  front_line = ribbon(d - zigzag(u, amplitude, period), half, texel)
  support = ribbon(d - p["support"] - zigzag(u, amplitude, period, 0.5), half * 0.9, texel)
  spacing, jitter = p["comm"]
  k = np.floor(u / spacing).astype(np.int32)
  # each communication trench's place, length and sway are its cell's, looked up rather than hashed at every texel
  first = int(k.min()) - 1
  cells = np.arange(first, int(k.max()) + 2)
  places = ((cells + 0.5 + (hash_cells(cells, 3) - 0.5) * 0.5) * spacing).astype(np.float32)
  lengths = (260.0 + 220.0 * hash_cells(cells, 5)).astype(np.float32)
  phases = hash_cells(cells, 7).astype(np.float32)
  comm = np.zeros(d.shape, dtype=np.float32)
  for dk in (-1, 0, 1):
    cell = k + (dk - first)
    at, length = places[cell], lengths[cell]
    sway = zigzag(d, 7.0, 52.0, phases[cell])
    comm = np.maximum(comm, ribbon(u - at - sway, half * 0.8, texel) * (1.0 - smoothstep(length - 30.0, length, d)))
  del k, cell, at, length, sway
  comm *= smoothstep(-2.0, 2.0, d)
  return front_line, support, comm


DEAL = object()  # a plan's craters, not yet dealt: the first `Front` made with it deals them, in their place in the generator's order


class Front:
  """No man's land at a texture's texels, from a mask over the terrain's extent.

  Its arrays are `pixels` square, from the terrain's north-west corner as the texture's are:
  - `alpha`, from 0 to 1, how much of each texel is the front's earth, and not the farmland's;
  - `colour`, the front's RGB, from 0 to 1, where `alpha` says;
  - `height`, in units, the craters and trenches' relief, craters sunk and rims and spoil raised;
  - `specular`, from 0 to 1, the front's shine, the water of its craters brightest;
  - `stumps`, from 0 to 1, how much of each texel is a shattered tree, where a wood stood.
  `rivers`, if given, are the terrain map's, which trenches and wire do not cross.
  With `coarse`, for texels too wide to hold them, there are no trenches or wire, and no crater smaller than a texel's COARSE_CRATER.
  """

  def __init__(self, front, size, pixels: int, preset: dict, seed: int, woods=None, rivers=None, coarse: bool = False, win=None, plan=None):
    from .par import gaussian_filter
    from .ground import at_texels, noise, resample
    from .window import keyed_normal
    win = win if win is not None else Window(pixels)
    p = preset["front"]
    rng = np.random.default_rng(seed + 7)
    sx, sy = size
    big = max(sx, sy)
    texel = sx / pixels
    self.pixels = pixels
    self.window = win

    mask = np.clip(at_texels(np.asarray(front, dtype=np.float32), win), 0.0, 1.0)
    self.alpha = smoothstep(0.02, 0.5, mask).astype(np.float32)

    if coarse:
      # no trenches and no wire: the texels would only alias them
      trench = np.zeros(mask.shape, dtype=np.float32)
      wire = np.zeros(mask.shape, dtype=np.float32)
    else:
      # the signed distance to the front-line trenches, the run of the front, and how far its trenches reach
      if plan is not None:
        # the distances and the run are of the whole picture, and were made once
        d, axis, reach = win.of(plan.front.d), plan.front.axis, win.of(plan.front.reach)
        x, y = np.meshgrid(win.xs(sx), win.ys(sy))
        u = run_of(axis, x, y)
        del x, y
      else:
        d, u, reach = lines(mask, size, p["level"], rivers)
      trench = np.maximum.reduce(trenches(d, u, p, texel)) * reach

      # the wire's belts, a stake and a coil at a time, ragged, in front of the front line
      amplitude, period = p["zigzag"]
      wire_a, wire_b = p["wire_at"]
      wavy = zigzag(u, amplitude * 0.5, period * 1.7, 0.2)
      belt = np.maximum(ribbon(d + wire_a - wavy, p["wire_width"], texel),
                        0.8 * ribbon(d + wire_b - wavy * 0.6, p["wire_width"] * 0.8, texel))
      snag = 0.55 + 0.45 * np.clip(noise(rng, pixels, big, 9.0, win) * 1.3 + np.sin(u * 0.9) * 0.4, -1.0, 1.0)
      wire = belt * snag * reach * (1.0 - trench)
      del belt, snag, wavy

    # the craters' relief, and the water that fills the larger
    height = np.zeros(mask.shape, dtype=np.float32)
    pale = np.zeros(mask.shape, dtype=np.float32)
    level = np.full(mask.shape, -1000.0, dtype=np.float32)
    # the shelling comes in barrages: some ground is torn more than the rest. The craters are dealt to the cells of a
    # grid by it, whatever the texels, so that they fall where they do at any resolution. Their list is the picture's and is made once;
    # a tile digs those that reach it, in their order, and leaves the generator where the list left it
    if plan is not None and plan.craters is not DEAL:
      dealt = plan.craters
      rng.bit_generator.state = plan.craters_state
    else:
      dealt = self.deal(rng, front, size, pixels, p, texel, coarse, rivers)
      if plan is not None:
        # the plan is being made: it keeps the list, and where the generator stands after it
        plan.craters, plan.craters_state = dealt, rng.bit_generator.state
    self.count = 0 if dealt is None else len(dealt[2])
    if dealt is not None:
      cy, cx, radius, depth, _, shape = dealt
      wet = self.wet_of(dealt, p)
      r_texels = radius / texel
      reach = (r_texels * 2.2).astype(np.int64) + 2
      near = (cy + reach >= win.r0) & (cy - reach <= win.r1) & (cx + reach >= win.c0) & (cx - reach <= win.c1)
      if near.any():
        mine = np.flatnonzero(near)
        wy, wx = cy[mine] - win.r0, cx[mine] - win.c0
        # the seasons of a picture dig the same craters but for the pools (`wet`) that a season fills: what they dig is made once for the four, and each
        # season fills its own
        def dig():
          self.craters(height, pale, level, wy, wx, r_texels[mine], depth[mine], wet[mine], texel, shape[mine])
          return height.copy(), pale.copy()

        dug = remembered(("craters", win.key(), texel, len(mine), float(wy.sum()), float(depth[mine].sum())), dig)
        for into, made in zip((height, pale), dug):
          np.copyto(into, made)
        if wet[mine].any():
          self.craters(height, pale, level, wy, wx, r_texels[mine], depth[mine], wet[mine], texel, shape[mine], "water")

    # many overlapping craters do not dig without end: soften what is deepest, and keep the rims
    height = np.where(height < 0, -9.0 * np.tanh(-height / 9.0), height).astype(np.float32)

    # trenches sink, with their spoil heaped beside them, wire stands a little
    parapet, lift = p["parapet"]
    spoil = np.clip(gaussian_filter(trench, 0.8 * parapet / texel) * 4.0 - 0.35, 0.0, 1.0) * (1.0 - trench)
    height = height * (1.0 - 0.85 * trench) - trench * p["trench_depth"] + spoil * lift + wire * 0.15
    self.height = height

    # the earth: dry and pale, dark and wet, grey, and the mud, in blotches and fine grain
    earth = np.array(p["earth"], dtype=np.float32) / 255.0
    n1, n2, n3 = noise(rng, pixels, big, 420.0, win), noise(rng, pixels, big, 90.0, win), noise(rng, pixels, big, 26.0, win)
    mix = np.clip(0.5 + 0.55 * n1 + 0.35 * n2, 0.0, 1.0)
    tone = earth[0] * (1.0 - mix[..., None]) + earth[1] * mix[..., None]
    grey = np.clip(0.5 + 0.9 * noise(rng, pixels, big, 140.0, win), 0.0, 1.0)[..., None]
    tone = tone * (1.0 - 0.7 * grey) + earth[2] * 0.7 * grey
    # the grain is a texel's own, and so a stream's own, so that it moves nothing drawn after it
    grain = keyed_normal([seed, 7], win)
    tone *= (1.0 + 0.16 * n3 + 0.07 * noise(rng, pixels, big, 8.0, win) + 0.05 * grain)[..., None]
    del grain
    del n1, n2, n3, grey, mix
    # the bowls are darker and damper, the rims and the churned ground between them lighter
    bowl = smoothstep(-1.0, -4.5, height) * (1.0 - trench)
    tone = tone * (1.0 - 0.75 * bowl[..., None]) + np.array(p["mud"], dtype=np.float32) / 255.0 * 0.75 * bowl[..., None]
    cavity = height - gaussian_filter(height, 2.5 / texel * 2.0)
    tone *= (1.0 + 0.4 * np.tanh(cavity / 1.4))[..., None]
    chalk = np.array(p["chalk"], dtype=np.float32) / 255.0
    # how plainly the thrown-out earth and the parapets show the ground's own colour beneath: more on chalk
    rim, heaped = p.get("lime", (0.7, 0.9))
    lime = np.clip(pale * rim + spoil * heaped, 0.0, 0.9) * (0.7 + 0.3 * noise(rng, pixels, big, 12.0, win))
    tone += (chalk - tone) * lime[..., None]
    mud = np.array(p["mud"], dtype=np.float32) / 255.0
    tone += (mud * 0.9 - tone) * trench[..., None]
    wired = np.array(p["wire"], dtype=np.float32) / 255.0
    tone += (wired - tone) * (wire * 0.85)[..., None]

    # the water, dark and a little green, where the crater holds it
    pool = smoothstep(-0.15, 0.15, level - height)
    pool *= 1.0 - trench
    wetness = np.array(p["water"], dtype=np.float32) / 255.0
    tone += (wetness * (1.0 + 0.1 * noise(rng, pixels, big, 30.0, win)[..., None]) - tone) * pool[..., None]

    # snow, in a hard winter: it lies deeper in the bowls than on the rims, and not at all in the trenches, which
    # are swept and trodden, and the craters' water is frozen, clear, or snowed over
    frozen, snow = p.get("frozen", 0.0), p.get("snow", 0.0)
    thawed = np.ones(mask.shape, dtype=np.float32)
    if snow or frozen:
      white = np.array(p["snow_colour"], dtype=np.float32) / 255.0
      lie = np.clip(snow * (1.0 - 0.45 * np.clip(cavity / 1.4, 0.0, 1.0) + 0.35 * bowl), 0.0, 0.96)
      lie *= (1.0 - 0.85 * trench) * (1.0 - 0.5 * wire) * (1.0 - pool * frozen)
      tone += (white - tone) * lie[..., None]
      ice = np.array(p["ice"], dtype=np.float32) / 255.0
      tone += (ice - tone) * (pool * frozen)[..., None]
      # the ring's ice has a generator of its own, so that the winter's draws that follow are the other seasons' (and what they share is shared); the
      # map's ground keeps drawing it from the front's, as it always has
      ice_rng = np.random.default_rng([seed, 7, 2]) if coarse else rng
      covered = pool * frozen * smoothstep(-0.1, 0.4, noise(ice_rng, pixels, big, 24.0, win))
      tone += (white - tone) * (covered * 0.85)[..., None]
      thawed = 1.0 - pool * frozen * (1.0 - 0.5 * covered)

    # the woods that stood here, broken to stumps: dark specks and pale splinters where the canopy was
    self.stumps = np.zeros(mask.shape, dtype=np.float32)
    if woods is not None:
      sticks = noise(rng, pixels, big, 3.0, win) + 0.5 * noise(rng, pixels, big, 9.0, win)
      self.stumps = (smoothstep(0.3, 0.7, woods) * smoothstep(0.9, 1.3, sticks) * self.alpha).astype(np.float32)
      tone += (np.array(p["stump"], dtype=np.float32) / 255.0 - tone) * (self.stumps * 0.8)[..., None]
      height += self.stumps * 1.2
      self.height = height

    # a ragged edge, where the preset has one: the fields show between the shell holes for some way in, not up to a line
    if p.get("ragged"):
      edge = np.random.default_rng([seed, 7, 1])
      patchy = noise(edge, pixels, big, 110.0, win) + 0.7 * noise(edge, pixels, big, 34.0, win)
      self.alpha *= smoothstep(0.0, 1.0, mask * 1.6 + p["ragged"] * patchy).astype(np.float32)
      self.alpha = np.where(mask >= p["level"], np.maximum(self.alpha, smoothstep(p["level"], 0.9, mask)), self.alpha)
    self.alpha = np.maximum.reduce([self.alpha, trench, wire]).astype(np.float32)
    self.colour = np.clip(tone, 0.0, 1.0).astype(np.float32)
    shine = p["shine"]
    specular = np.full(mask.shape, shine["earth"], dtype=np.float32)
    specular += (shine["mud"] - specular) * np.maximum(bowl, trench * 0.6)
    pools = np.minimum(shine["water"] * thawed + shine.get("ice", shine["water"]) * (1.0 - thawed), POOL_SHINE)
    specular += (pools - specular) * pool
    specular -= specular * 0.7 * wire
    self.specular = specular
    self.water = pool

  @staticmethod
  def deal(rng, front, size, pixels: int, p: dict, texel: float, coarse: bool, rivers):
    """The craters of the picture, dealt to the cells of a grid by the shelling's barrages: their middles in texels of the picture (cy, cx), radii and depths in
    units, the draw that decides which fill with water (`wet_of`), and their shapes; or None. It draws from `rng`, in order, whatever the texels, and a tile does not draw it again."""
    from .ground import at_texels, noise, resample
    sx, sy = size
    big = max(sx, sy)
    cells = max(2, int(round(sx / max(CRATER_CELL, texel if coarse else 0.0))))
    cell = sx / cells
    rate = np.clip(at_texels(np.asarray(front, dtype=np.float32), cells), 0.0, 1.0)
    barrage = np.clip(0.75 + 0.9 * noise(rng, cells, big, 260.0) + 0.5 * noise(rng, cells, big, 70.0), 0.15, 1.6)
    wet = np.zeros_like(rate) if rivers is None else resample(rivers, cells)
    weight = (rate ** 1.5) * barrage * (1.0 - 0.9 * smoothstep(0.1, 0.5, wet))
    del rate, barrage, wet
    index = np.flatnonzero(weight > 0.01)
    if not len(index):
      return None
    area = float(weight.ravel()[index].sum()) * cell * cell
    chance = weight.ravel()[index]
    chance = chance / chance.sum()
    craters = []
    for radius, cover in p["radii"]:
      count = int(round(cover * area / (np.pi * radius * radius)))
      if coarse and radius < COARSE_CRATER * texel:
        count = 0  # smaller than a texel: the earth's mottling is its colour
      if count:
        craters.append((np.full(count, radius), rng.choice(index, count, p=chance)))
    if not craters:
      craters = [(np.zeros(0), np.zeros(0, dtype=np.int64))]
    radius = np.concatenate([c[0] for c in craters])
    where = np.concatenate([c[1] for c in craters])
    order = rng.permutation(len(radius))
    radius, where = radius[order] * rng.uniform(0.8, 1.25, len(order)), where[order]
    depth = radius * rng.uniform(*p["depth"], len(order))
    pool = rng.random(len(order))  # which craters fill, by the season's share of them: see `wet_of`
    cy, cx = np.divmod(where, cells)
    shape = np.column_stack((rng.uniform(0, np.pi, len(order)), rng.uniform(1.0, 1.18, len(order)),
                             rng.integers(2, 6, len(order)), rng.uniform(0, 6.3, len(order))))
    # each crater's middle, anywhere in its cell, in texels from the middle of the first
    fall = rng.random((2, len(order)))
    cy, cx = (cy + fall[0]) * cell / texel - 0.5, (cx + fall[1]) * cell / texel - 0.5
    return cy, cx, radius, depth, pool, shape

  @staticmethod
  def wet_of(dealt, p: dict):
    """Which of the dealt craters hold water, for a season's `pools`: the larger, by the draw that each was dealt."""
    _, _, radius, _, pool, _ = dealt
    return (radius >= p["radii"][1][0]) & (pool < p["pools"])

  @staticmethod
  def craters(height, pale, level, cy, cx, radius, depth, wet, texel, shape, what="shape"):
    """Digs the craters, in order, each over the last, into `height`, in units, and notes where their spoil lies
    pale, and the level their water would stand at. A crater's middle and radius are in texels, its depth in units."""
    pixels, columns = height.shape
    radius, depth = np.asarray(radius), np.asarray(depth)

    def band(lo, hi):
      """The craters, in order, over the rows `lo` to `hi` alone: each texel gets what it would from all of them in turn."""
      for j in range(len(radius)):
        if what == "water" and not wet[j]:
          continue
        r, d = float(radius[j]), float(depth[j])
        reach = int(r * 2.2) + 2
        y, x = float(cy[j]), float(cx[j])
        y0, y1 = max(lo, int(y) - reach), min(hi, int(y) + reach + 1)
        x0, x1 = max(0, int(x) - reach), min(columns, int(x) + reach + 1)
        if y1 <= y0 or x1 <= x0:
          continue
        yy, xx = np.ogrid[y0:y1, x0:x1]
        # not quite round: a little long, turned any way, and ragged at the lip
        turn, long, lobes, phase = shape[j]
        dy, dx = yy - y, xx - x
        along, across = dx * np.cos(turn) + dy * np.sin(turn), dy * np.cos(turn) - dx * np.sin(turn)
        t = np.hypot(along / long, across * long) / r
        t = t * (1.0 + 0.09 * np.sin(lobes * np.arctan2(dy, dx) + phase))
        if what == "water":
          floor = np.where(t < 0.92, -0.55 * d, -1000.0).astype(np.float32)
          np.maximum(level[y0:y1, x0:x1], floor, out=level[y0:y1, x0:x1])
          continue
        bowl = np.where(t < 1.0, -d * np.maximum(1.0 - t * t, 0.0) ** 1.6, 0.0)
        rim = 0.38 * d * np.exp(-(((t - 1.05) / 0.2) ** 2))
        apron = 0.07 * d * np.exp(-np.maximum(t - 1.0, 0.0) / 0.6) * (t > 1.0) * (t < 2.2)
        height[y0:y1, x0:x1] += (bowl + rim + apron).astype(np.float32)
        fresh = np.exp(-((t - 1.2) / 0.5) ** 2) * (0.18 if r * texel < 12.0 else 0.4)
        np.maximum(pale[y0:y1, x0:x1], fresh.astype(np.float32), out=pale[y0:y1, x0:x1])

    # a band of rows to a thread: a texel's craters are those over it, in their order, whichever band it is in
    par.each(pixels, band, height.size, minimum=128)


def add_arguments(p):
  p.add_argument("output", help="the mask to write, a grayscale PNG")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square")
  p.add_argument("--point", type=float, nargs="+", action="append", default=[], metavar="V",
                 help="X Y HALF, a point on the front and half the width of no man's land there, 150 to 300 for 300 to "
                      "600 units (repeat; the front runs through them in order)")
  p.add_argument("--mask", metavar="PNG",
                 help="a front painted by hand, as `terrainfu xcf` makes one, in place of the points: it is written as "
                      "the output, and --terrain with --clear-woods clears its woods as they are cleared from a drawn one")
  p.add_argument("--pixels", type=int, default=2048, help="the mask's width and height, the terrain map's (default 2048)")
  p.add_argument("--fade", type=float, default=450.0, help="how far the mask fades beyond the trenches (default 450)")
  p.add_argument("--wander", type=float, default=40.0, help="how far the front strays from the line through the points")
  p.add_argument("--seed", type=int, default=1916, help="the random seed (default 1916)")
  p.add_argument("--terrain", help="a terrain map, whose woods are cleared from the front so that no tree grows there")
  p.add_argument("--clear-woods", metavar="PNG", help="where to write the terrain map without the front's woods")


EPILOG = ("Draws the mask `terrainfu ground --front` paints no man's land by, and `terrainfu chart --front` draws "
          "it on the chart by. A point is X Y HALF, as the heightmap centered on the origin has it, north (+y) up. "
          "`terrainfu mask --front` keeps grass out of it, and --terrain with --clear-woods keeps trees out.")


def run(args) -> int:
  from PIL import Image
  try:
    points = []
    for v in args.point:
      if len(v) != 3:
        raise FrontError("each --point is X Y HALF")
      points.append(v)
    if bool(points) == bool(args.mask):
      raise FrontError("the front is drawn from --point, or painted and given as --mask, one or the other")
    if args.mask:
      painted = open_image(args.mask, FrontError, "mask").convert("L")
      front = np.asarray(painted, dtype=np.float64) / 255.0
      args.pixels = painted.width
    else:
      front = draw(points, args.size, args.pixels, args.fade, args.seed, args.wander)
    if not (args.mask and os.path.abspath(args.mask) == os.path.abspath(args.output)):
      Image.fromarray(np.rint(front * 255).astype(np.uint8), "L").save(args.output, optimize=True)
    if bool(args.terrain) != bool(args.clear_woods):
      raise FrontError("--terrain and --clear-woods go together")
    if args.terrain:
      cleared = clear_woods(load_rgb(args.terrain, FrontError, dtype=np.float32), front)
      Image.fromarray(np.rint(cleared * 255).astype(np.uint8), "RGB").save(args.clear_woods, optimize=True)
  except (FrontError, OSError) as e:
    print(f"terrainfu front: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu front: wrote {args.output}, {args.pixels} x {args.pixels}, {(front > 0.5).mean():.1%} of it front",
        file=sys.stderr)
  return 0
