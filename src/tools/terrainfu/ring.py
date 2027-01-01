"""Stand the ground beyond a map's edge, the ring, as a stage of the map's pipe: `terrainfu brushes ... | ... | terrainfu ring`.

From the air a map is a square of land on a grey sea. The ring is the land past its edge, out to `--ring-size` across, made of
coarse brushes that carry a texture of their own, so that the horizon is land. It is one terrain of one grid: the map's own grid
lines, `--cell` apart, run on outward at a spacing that grows by `--growth` a cell up to `--cap`, and each cell is a quadtree of
leaves that halve where the ground departs from the heights by more than a tolerance, as `terrainfu brushes --tolerance` lays
them, but a tolerance that grows from `--tolerance NEAR` at the edge to FAR at `--far` units from it, since the eye sees
the near land finely and the far land as a haze. The cells inside the map's extent are holes, which the map's own brushes fill.
The brushes meet the map's at its grid lines' vertices, whose heights are the map's own.

Heights are the map's own inside its extent, and the ring's (`terrainfu ring-heights`) outside it. The ground is one texture over
the whole world square, `--texture` stretched over `--texture-span` pixels from the world's north-west corner to its south-east.

The map's sky box is replaced by one around the world: the sky brushes that the map holds are taken out, and one of `--sky-box`
height stood round the ring, `--wall` thick, so that nothing past it is reached. A world's limit is 32768 either way, and the walls
stand outside the ring, so `--ring-size` is less than 65536 by two walls and the room that quemap wants.

Each `--key KEY VALUE` sets a worldspawn key, as it does for `terrainfu brushes`, for those that the ring changes, as `fog_edge`, which
fades the land into the sky over the last stretch before the walls. Needs numpy, scipy and Pillow.
"""

import sys

from mapfile import FACE_LINE, MapError, SKY, add_pipe_arguments, brush_planes, brush_vertices, read_piped_map, write_map

from .brushes import TerrainError, WALL, build_terrain, grid_lines, sky_box, terrain_brushes, texture_axes

GROWTH = 1.3
CAP = 2048
NEAR, FAR = 4.0, 30.0
FAR_DISTANCE = 30000.0


def outward(last: int, spacing: int, half: int, growth: float, cap: int) -> list:
  """The grid lines from `last` out to `half`, each cell `growth` times the one before, up to `cap`; the last cell is the
  remainder, or merged into the one before it if it is under half of it."""
  out, x, step = [], last, spacing
  while True:
    step = min(cap, max(step + 1, round(step * growth)))
    if x + step >= half - step // 2:
      out.append(half)
      return out
    x += step
    out.append(x)


def world_lines(inner: list, half: int, growth: float = GROWTH, cap: int = CAP) -> list:
  """The grid lines of the whole world from the map's own, `inner`, which lie symmetrically about the origin: the map's lines kept
  where they are, and lines on outward each way."""
  if half <= inner[-1]:
    raise TerrainError("the ring must be larger than the map")
  right = outward(inner[-1], inner[-1] - inner[-2], half, growth, cap)
  left = outward(-inner[0], inner[1] - inner[0], half, growth, cap)
  return [-x for x in reversed(left)] + list(inner) + right


def boundary_profile(brushes, h: float, tolerance: float = 0.01) -> dict:
  """The height of the map's ground along each side of its extent, from the brushes that stand there.

  A side is "east" (x = h), "west", "north" (y = h) or "south"; each is a list of (s, z) along it, s the y of the east and west
  sides and the x of the others, in order. The ground's prisms, which are the ones that reach down to the lowest base, have a
  wall on the side, whose two top corners are the points: the terrain's own, with the quadtree's rounded heights in them, which
  no sample of the heightmap gives again."""
  sides = {"east": (0, 1, h), "west": (0, -1, h), "north": (1, 1, h), "south": (1, -1, h)}
  found = {side: [] for side in sides}
  for lines in brushes:
    planes = brush_planes(lines)
    hit = [side for side, (axis, sign, dist) in sides.items()
           if any(abs(p.normal[axis] - sign) < 1e-6 and abs(p.dist - dist) < tolerance for p in planes)]
    if not hit:
      continue
    corners = brush_vertices(planes)
    low = min(c[2] for c in corners)
    for side in hit:
      axis, sign, _ = sides[side]
      wall = [c for c in corners if abs(c[axis] - sign * h) < tolerance]
      found[side].append((low, wall))
  profile = {}
  for side, walls in found.items():
    if not walls:
      raise MapError(f"no brush of the map stands on its {side} edge")
    base = min(low for low, _ in walls)
    points = {}
    for low, wall in walls:
      if abs(low - base) > tolerance:
        continue  # not the ground: water, or a building
      top = [c for c in wall if c[2] > base + tolerance]
      for c in top:
        s = c[1 - sides[side][0]]
        key = round(s, 2)
        points[key] = max(points.get(key, -1e9), c[2])
    ordered = sorted(points.items())
    if len(ordered) < 2 or ordered[0][0] > -h + 1 or ordered[-1][0] < h - 1:
      raise MapError(f"the map's ground does not reach all along its {side} edge")
    profile[side] = ordered
  return profile


def show_walls(lines, h: float, texture: str, axes: str, tolerance: float = 0.01, keep: str = None) -> list:
  """The brush's faces, with any that stands on the map's edge, one of the planes x or y = +h or -h, taking `texture`, so that a step
  between the map's ground and the ring's, never more than half a unit, shows as earth and not as sky through a wall that is not drawn.
  A brush with `keep` in any of its lines, as its water has, is left as it is."""
  hits = []
  for k, line in enumerate(lines):
    match = FACE_LINE.match(line)
    if match:
      v = [float(g) for g in match.groups()[:9]]
      if any(all(abs(abs(v[a + 3 * i]) - h) < tolerance and abs(v[a + 3 * i] - v[a]) < tolerance for i in range(3)) for a in (0, 1)):
        hits.append((k, match))
  if not hits or (keep and any(keep in line for line in lines)):
    return lines
  out = list(lines)
  for k, match in hits:
    out[k] = lines[k][:match.start(10)] + f"{texture} {axes}"
  return out


class RingSample:
  """The heights of the whole world, as `terrainfu brushes` samples them: a callable of a fraction across the world, from its
  west and its south, to a fraction of `z_range`. Inside the map's extent it is the map's heightmap, outside it the ring's."""

  def __init__(self, heightmap, size: float, z_range, ring, half: float, ring_z, profile=None, courses=None):
    import numpy as np
    from PIL import Image
    Image.MAX_IMAGE_PIXELS = None
    self.np = np
    self.half, self.h = half, size / 2.0
    self.z, self.ring_z = z_range, ring_z
    self.inner = self.read(heightmap)
    self.outer = self.read(ring)
    self.profile = {side: (np.array([s for s, _ in points]), np.array([z for _, z in points])) for side, points in (profile or {}).items()}
    self.courses = list(courses or ())

  def read(self, path):
    from PIL import Image
    with Image.open(path) as image:
      peak = 65535.0 if image.mode.startswith("I;16") or image.mode == "I" else 255.0
      return self.np.asarray(image, dtype=self.np.float32) / peak

  @staticmethod
  def bilinear(pixels, fx, fy):
    """`pixels` at fractions across its area, as `load_image` reads them: the corner pixels' centres on its corners, the top
    row to the north."""
    import numpy as np
    h, w = pixels.shape
    px, py = np.clip(fx, 0.0, 1.0) * (w - 1), (1.0 - np.clip(fy, 0.0, 1.0)) * (h - 1)
    x0, y0 = np.minimum(px.astype(int), w - 1), np.minimum(py.astype(int), h - 1)
    x1, y1 = np.minimum(x0 + 1, w - 1), np.minimum(y0 + 1, h - 1)
    tx, ty = px - x0, py - y0
    top = pixels[y0, x0] * (1 - tx) + pixels[y0, x1] * tx
    bottom = pixels[y1, x0] * (1 - tx) + pixels[y1, x1] * tx
    return top * (1 - ty) + bottom * ty

  def grid(self, fx, fy):
    np = self.np
    x = (np.asarray(fx, dtype=np.float64) * 2.0 - 1.0) * self.half
    y = (np.asarray(fy, dtype=np.float64) * 2.0 - 1.0) * self.half
    x, y = np.broadcast_arrays(x, y)
    within = (np.abs(x) <= self.h + 1e-9) & (np.abs(y) <= self.h + 1e-9)
    ring = self.bilinear(self.outer, (x + self.half) / (2 * self.half), (y + self.half) / (2 * self.half))
    z = self.ring_z[0] + (self.ring_z[1] - self.ring_z[0]) * ring.astype(np.float64)
    if within.any():
      inner = self.bilinear(self.inner, (x + self.h) / (2 * self.h), (y + self.h) / (2 * self.h))
      z = np.where(within, self.z[0] + (self.z[1] - self.z[0]) * inner.astype(np.float64), z)
    # a river that leaves the map goes on, its bed cut into the ring's land, and dies into it
    for course in self.courses:
      z = np.where(within, z, z - course.carve(x, y))
    # on the map's edge, the height of the brushes that stand there
    eps = 1e-6
    for side, (s, zs) in self.profile.items():
      east_west = side in ("east", "west")
      sign = 1.0 if side in ("east", "north") else -1.0
      along, across = (y, x) if east_west else (x, y)
      on = (np.abs(across - sign * self.h) < eps) & (np.abs(along) <= self.h + eps)
      if on.any():
        z = np.where(on, np.interp(along, s, zs), z)
    return (z - self.ring_z[0]) / (self.ring_z[1] - self.ring_z[0])

  def __call__(self, fx, fy):
    return float(self.grid(fx, fy))


def ring_terrain(sample, size: int, cell: int, half: int, ring_z, base: int, near: float, far: float, far_distance: float, finest: int,
                 growth: float = GROWTH, cap: int = CAP, zones=None, grade: float = None):
  """The world's terrain, with the map's cells as holes."""
  inner = grid_lines(size, cell)
  xs = world_lines(inner, half, growth, cap)
  h = size // 2
  holes = {(i, j) for i in range(len(xs) - 1) for j in range(len(xs) - 1)
           if -h <= xs[i] and xs[i + 1] <= h and -h <= xs[j] and xs[j + 1] <= h}

  def tolerance(x, y):
    d = (max(abs(x) - h, 0.0) ** 2 + max(abs(y) - h, 0.0) ** 2) ** 0.5
    return near + (far - near) * min(1.0, d / far_distance)

  # the leaves on the map's edge have the vertices of the map's own there: where the map's edge is a straight line between the corners of a
  # leaf, the leaf is as large as the cell, and where it is not, the leaf halves until it is (or is the lattice's smallest)
  fine = [(-h, -h - 1, h, -h), (-h, h, h, h + 1), (-h - 1, -h, -h, h), (h, -h, h + 1, h)]
  straight = edge_straightness(sample.profile, h) if sample.profile else None
  # the lattice goes down to leaves of `edge` units, which only the map's edge asks for: any other leaf halves to `finest`, no further
  return build_terrain(sample, (2 * half, 2 * half), cell, ring_z, base, None, tolerance=tolerance, finest=finest,
                       shore=min(finest, cell / 8) if straight else None, lines=(xs, xs), holes=holes, fine=fine, straight=straight,
                       zones=zones, grade=grade)


def edge_straightness(profile, h: float):
  """A function of a leaf's (x0, y0, x1, y1) that stands on the map's edge: how far the map's edge strays, between the leaf's corners, from
  the straight line that the leaf has between them, in units, where the heights of its corners are the profile's, to whole units;
  0 for a leaf that does not stand on the edge. `profile` is as `RingSample` holds it, (s, z) arrays for each side."""
  import numpy as np

  def deviation(side, a, b):
    s, z = profile[side]
    z0, z1 = np.floor(np.interp(a, s, z) + 0.5), np.floor(np.interp(b, s, z) + 0.5)
    inside = (s > a) & (s < b)
    if not inside.any() or b <= a:
      return 0.0
    chord = z0 + (z1 - z0) * (s[inside] - a) / (b - a)
    return float(np.abs(z[inside] - chord).max())

  def straight(x0, y0, x1, y1):
    for side, on, a, b in (("east", abs(x0 - h) < 0.5, y0, y1), ("west", abs(x1 + h) < 0.5, y0, y1),
                           ("north", abs(y0 - h) < 0.5, x0, x1), ("south", abs(y1 + h) < 0.5, x0, x1)):
      if on and side in profile and -h - 0.5 <= a and b <= h + 0.5:
        return deviation(side, a, b)
    return 0.0

  return straight


def add_arguments(p):
  add_pipe_arguments(p)
  p.add_argument("--heightmap", required=True, help="the map's heightmap")
  p.add_argument("--size", type=int, required=True, help="the map's extent, even")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"), help="the heights of the map's heightmap")
  p.add_argument("--cell", type=int, required=True, help="the map's grid spacing, as `terrainfu brushes` took it")
  p.add_argument("--ring", required=True, help="the ring's heights, from `terrainfu ring-heights`")
  p.add_argument("--ring-size", type=int, default=64000, help="the world's extent, even (default 64000)")
  p.add_argument("--ring-z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"), help="the heights of the ring's PNG")
  p.add_argument("--growth", type=float, default=GROWTH, help=f"how much each cell is bigger than the one before it (default {GROWTH})")
  p.add_argument("--cap", type=int, default=CAP, help=f"the largest cell (default {CAP})")
  p.add_argument("--grade", type=float, help="the steepest step, as a fraction of a leaf's width, that a vertex on a larger leaf's edge may make to the ground "
                                            "beside the finer leaf: a larger leaf halves while its edge is further from the ground than that over a river's bed "
                                            "or a finer leaf (default: no limit). Over rugged land a river's few units' tolerance beside a coarse leaf is a wall")
  p.add_argument("--tolerance", type=float, nargs=2, default=(NEAR, FAR), metavar=("NEAR", "FAR"),
                 help=f"how far a leaf may stray from the ground, at the map's edge and at --far (default {NEAR:g} {FAR:g})")
  p.add_argument("--far", type=float, default=FAR_DISTANCE, help=f"the distance from the edge where the tolerance is FAR (default {FAR_DISTANCE:g})")
  p.add_argument("--finest", type=int, default=23, help="the smallest leaf, in units (default 23)")
  p.add_argument("--terrain", help="the map's terrain map: the rivers that leave the map by its borders go on over the ring, their beds cut into its land "
                                  "(there are no water brushes out there: the ground paints them)")
  from .ringlines import add_river_arguments
  add_river_arguments(p)
  p.add_argument("--base", type=int, help="the z of the brushes' bottoms (default 64 below the bottom of the ring's z range)")
  p.add_argument("--texture", required=True, help="the ring's ground: one texture over the whole world")
  p.add_argument("--texture-span", type=int, nargs=2, required=True, metavar=("WIDTH", "HEIGHT"), help="that texture's size in pixels")
  p.add_argument("--sky-box", type=int, required=True, metavar="CEILING", help="the z of the new sky box's ceiling, above the land")
  p.add_argument("--wall", type=int, default=WALL, help=f"the sky box's thickness (default {WALL})")
  p.add_argument("--key", nargs=2, action="append", default=[], metavar=("KEY", "VALUE"), help="a worldspawn key to set")


def run(args) -> int:
  try:
    import numpy as np  # noqa: F401
    entities = read_piped_map(args.input, MapError)
    if args.ring_size + 2 * args.wall > 65536:
      raise TerrainError(f"a world holds no more than 65536 across, and the walls of {args.wall} stand outside the ring's {args.ring_size}")
    half = args.ring_size // 2
    base = int(args.ring_z_range[0]) - 64 if args.base is None else args.base
    world = entities[0]
    if world.classname != "worldspawn":
      raise MapError("the first entity of the map is not its worldspawn")
    # the map's sky box goes: the brushes that are sky on every face
    kept = [lines for lines in world.brushes if not ((planes := brush_planes(lines)) and all(p.texture == SKY for p in planes))]
    gone = len(world.brushes) - len(kept)
    profile = boundary_profile(kept, args.size / 2.0)
    rivers, deep = [], None
    if args.terrain:
      from PIL import Image
      from .ringlines import describe, river_rules, river_shape, river_zones, world_courses
      arrays = {side: (np.array([s for s, _ in points]), np.array([z for _, z in points])) for side, points in profile.items()}
      with Image.open(args.terrain) as image:
        rivers, _ = world_courses(np.asarray(image.convert("RGB")), args.size, bed=lambda river: river_shape(river, arrays),
                                  **river_rules(args, args.ring_size, args.size))
      deep = river_zones(rivers)
      for river in rivers:
        print(f"terrainfu ring: {describe(river)}", file=sys.stderr)
    sample = RingSample(args.heightmap, args.size, args.z_range, args.ring, half, args.ring_z_range, profile, courses=rivers)
    terrain = ring_terrain(sample, args.size, args.cell, half, args.ring_z_range, base, args.tolerance[0], args.tolerance[1],
                           args.far, args.finest, args.growth, args.cap, zones=deep, grade=args.grade)
    span = tuple(args.texture_span)
    axes = texture_axes(terrain, 1.0, span)
    h = args.size / 2.0
    ring = [show_walls(brush.lines, h, args.texture, axes) for brush in terrain_brushes(terrain, args.texture, 1.0, span)]
    # the map's own ground that stands on its edge shows its wall to the ring's side, as the ring's shows its to the map's
    kept = [show_walls(lines, h, args.texture, axes, keep="water") for lines in kept]
    box = sky_box(terrain, args.sky_box, args.wall)
    world.brushes = kept + ring + box
    for key, value in args.key:
      if key == "classname":
        raise TerrainError("the worldspawn's classname is not a key to set")
      world.keys[key] = value
    low, high = terrain.bounds()
    # the map and its trees in blocks of a kilometre: quemap leaves the sparse land about it in larger ones
    # (unless the map's settings give one: a tall map, Grappa's, splits into more blocks than a BSP holds at a kilometre)
    if not any(key == "block_size" for key, _ in args.key):
      world.keys["block_size"] = "1024"
    write_map(entities, args.output)
  except (TerrainError, MapError, OSError, ImportError) as e:
    print(f"terrainfu ring: {e}", file=sys.stderr)
    return 1
  sizes = {}
  for leaves in terrain.quads.values():
    for leaf in leaves:
      sizes[leaf.xs[1] - leaf.xs[0]] = sizes.get(leaf.xs[1] - leaf.xs[0], 0) + 1
  print(f"terrainfu ring: {len(terrain.xs) - 1} x {len(terrain.ys) - 1} cells of the world, {len(terrain.holes)} the map's; {len(ring)} ring brushes "
        f"(and {gone} sky brushes of the map's taken out, {len(box)} put round the world); z {float(low):g} to {float(high):g}", file=sys.stderr)
  print("terrainfu ring: " + str(sum(sizes.values())) + " leaves, by width: " + ", ".join(f"{c} of {s}" for s, c in sorted(sizes.items(), reverse=True)[:14]), file=sys.stderr)
  return 0
