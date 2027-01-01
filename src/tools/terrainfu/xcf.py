"""Make a map's source images from its layered GIMP file, so that the .xcf is the one place the map is painted.

A map's sources are a heightmap, a terrain map, a city mask and the front's mask: `terrainfu brushes`, `ground`,
`chart`, `mask` and sceneryfu read them. The artist paints them as layers of one .xcf, and this makes them from it.
A layer belongs to a group by the start of its name, so `heightmap` and `heightmap2` are both the heightmap's, and
a group is the layers of it that are visible, stacked as GIMP stacks them, with their blend modes, opacity and live
filters: a blurred layer is blurred. A group must have a layer. Each is painted over transparency, and is where it is
painted; the colour it is painted in is no matter, but for the heightmap's:

  forest*      the woods, the terrain map's green, as thick as the layer is opaque: faintly painted, a few trees
  roads*       the roads, its red, as opaque as they are painted
  water*       the rivers and lakes, its blue, as opaque as they are painted
  city*        the city, its mask, which sceneryfu fills with houses, wherever it is painted over half opaque
  front*       the front, the shelled ground as it shows from the air, wherever it is painted over half opaque, which
               the mask fades out beyond, as `terrainfu front` draws one
  heightmap*   the heightmap, the stack of layers read as gray: white is the highest ground
  rails*       the railways, drawn as the line of each one's middle, two pixels wide or so, wherever it is painted over half
               opaque (a map need not have one): it is the source of `terrainfu railnet --drawn`, which lays the trains' rails
               along it, and it is written as `<map>-rails.png`, and the woods are cleared from under it as from a road. The
               layer is what a railway is, and it is read as it is painted

  quay*        a quay's ground (a map need not have one), written as `<map>-quay.png`, as opaque as it is painted: the ground is painted as a street's where it
               is over three quarters, and as trodden cinders where it is from a quarter to three. `terrainfu brushes --quay` lays the leaves
               of the ground along it fine, so that a basin's edge stands as a wall
  bridges*     the bridges, a stroke painted from one bank to the other wherever a road or a railway is carried over water, one connected
               stroke to each (a map need not have one): it is written as `<map>-bridges.png`, as opaque as it is painted, which
               `terrainfu bridges --strokes` reads the decks from. Nothing else of the map is changed by it

A layer of `roads*` or `forest*` whose name ends in `-aerodromes` is the road that `terrainfu aerodromes` lays to each
aerodrome, or the trees along it. It is a road, or woods, as any other of its group, but for this: it is left out of
`<map>-houses.png`, the terrain map as it is without such layers, which `sceneryfu` reads instead of the terrain map,
because it stands its farms along every road's edge at random, and one road more would move every one of them, and the map
and its pk3 would be baked again for nothing. The woods are cleared from under such a road, and a texel beyond its edges.
`<map>-houses.png` is written only when the file has such a layer. This is the one exception to a layer belonging to a
group by the start of its name, kept in one place: `APART`, below.

`terrainfu pack` makes such a file from a map's images, the other way, each layer in its colour: forest green, roads
red, the city yellow, water blue and the front brown, over the gray heightmap.

GIMP renders the groups: GIMP 3 must be installed, and a live filter, which the file holds beside a layer's pixels,
is out of reach of any other reader. It is found as `gimp-console-3.*` on the PATH, or in /Applications/GIMP.app, or
by the GIMP environment variable. It takes a minute or two for a map of 4096 pixels. The images it writes are
committed beside the .xcf, so that the map builds without GIMP, and are made again only when the .xcf changes.
"""

import os
import shutil
import signal
import subprocess
import sys
import tempfile
import time
from glob import glob

GROUPS = ("forest", "roads", "water", "city", "front", "heightmap")
# groups that a map may lack: a map without railways has no layer of them
OPTIONAL = ("rails", "bridges", "quay", "heightmap-rails", "heightmap-roads")
# a layer of one of these groups whose name ends in APART is the aerodromes' roads and the trees along them, which the terrain
# map has and the houses image does not: they are rendered as groups of their own, `roads-aerodromes` and `forest-aerodromes`
APART = "-aerodromes"
APART_OF = ("roads", "forest")
APART_GROUPS = tuple(group + APART for group in APART_OF)

# runs inside GIMP, which has no other way to be told what to do than its environment. The heightmap is read in 16
# bits, which an 8 bit file fills exactly; the masks in 8, and the layer `water` too in 16 where its opacity is the depth (a depth of a fraction of a level of 8 bits is still water)
GIMP_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
gi.require_version("Gegl", "0.4")
from gi.repository import Gegl, Gimp, Gio

source, out = os.environ["TERRAINFU_XCF"], os.environ["TERRAINFU_OUT"]
groups = os.environ["TERRAINFU_GROUPS"].split(",")
apart = os.environ["TERRAINFU_APART"]
apart_of = os.environ["TERRAINFU_APART_OF"].split(",")
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(source))
names = [layer.get_name() for layer in image.get_layers()]
with open(os.path.join(out, "layers.txt"), "w") as f:
  f.write("\n".join(names))
with open(os.path.join(out, "precision.txt"), "w") as f:
  f.write(str(image.get_precision()))
for group in groups:
  # `roads` is the layers of `roads*` that do not end in `-aerodromes`, and `roads-aerodromes` those that do
  by_end = group.endswith(apart) and group[:-len(apart)] in apart_of
  prefix = group[:-len(apart)] if by_end else group
  copy = image.duplicate()
  members = 0
  for layer in copy.get_layers():
    name = layer.get_name().lower()
    member = name.startswith(prefix) and (prefix not in apart_of or name.endswith(apart) == by_end)
    layer.set_visible(member)
    members += member
  if not members:
    continue
  merged = copy.merge_visible_layers(Gimp.MergeType.CLIP_TO_IMAGE)
  buffer = merged.get_buffer()
  rect = buffer.get_extent()
  bits = 16 if group == "heightmap" or (group == "water" and os.environ.get("TERRAINFU_WATER16")) else 8
  data = buffer.get(rect, 1.0, "R'G'B'A u%d" % bits, Gegl.AbyssPolicy.NONE)
  with open(os.path.join(out, group + ".rgba"), "wb") as f:
    f.write(bytes(data))
  with open(os.path.join(out, group + ".size"), "w") as f:
    f.write("%d %d %d" % (rect.width, rect.height, bits))
  copy.delete()
with open(os.path.join(out, "done"), "w") as f:
  f.write("done")
Gimp.quit()
'''


def find_gimp() -> str:
  """The GIMP console program: $GIMP, or gimp-console-3.* on the PATH, or the app's on macOS."""
  if os.environ.get("GIMP"):
    return os.environ["GIMP"]
  for name in ("gimp-console-3.2", "gimp-console-3.0", "gimp-console-3", "gimp-console"):
    found = shutil.which(name)
    if found:
      return found
  for pattern in ("/Applications/GIMP.app/Contents/MacOS/gimp-console-3*", "/Applications/GIMP*.app/Contents/MacOS/gimp-console-3*"):
    found = sorted(path for path in glob(pattern) if not path.endswith(".dSYM"))
    if found:
      return found[-1]
  raise SystemExit("terrainfu: GIMP 3 is not installed, which reads and writes the .xcf's layers: install it from "
                   "gimp.org, or name its gimp-console in the GIMP environment variable")


def run_gimp(script: str, env: dict, directory: str, timeout: int = 900) -> None:
  """Runs a Python script in GIMP's console, which writes `directory`/done when it has finished. `env` is added to
  the environment, which is all the script is told."""
  path = os.path.join(directory, "gimp-script.py")
  with open(path, "w") as f:
    f.write(script)
  command = [find_gimp(), "-i", "--batch-interpreter=python-fu-eval", "-b", f"exec(open({path!r}).read())",
             "-b", "(gimp-quit 0)"]
  done = os.path.join(directory, "done")
  if os.path.exists(done):  # a kept directory's last run is not this one's
    os.remove(done)
  # python-fu-eval reports "returned no return values" even when its script ran, and GIMP may then stay running as a
  # background process, so the script's own mark says it did, and GIMP is stopped once it is there
  gimp = subprocess.Popen(command, env=dict(os.environ, **env), stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                          start_new_session=True)
  waited = 0.0
  try:
    while waited < timeout and gimp.poll() is None and not os.path.exists(done):
      time.sleep(0.5)
      waited += 0.5
    if gimp.poll() is None and os.path.exists(done):
      try:
        gimp.wait(timeout=10)
      except subprocess.TimeoutExpired:
        pass
  finally:
    if gimp.poll() is None:
      os.killpg(gimp.pid, signal.SIGTERM)
      try:
        gimp.wait(timeout=10)
      except subprocess.TimeoutExpired:
        os.killpg(gimp.pid, signal.SIGKILL)
  if not os.path.exists(done):
    raise SystemExit(f"terrainfu: GIMP did not finish in {timeout} s" if waited >= timeout else
                     "terrainfu: GIMP did not run the script: is the file a GIMP 3 .xcf, and GIMP 3 the one found?")


class XcfError(ValueError):
  pass


# runs inside GIMP, told by a JSON file what to do (see `add_layers`): loads the file, takes out the layers asked, runs the caller's own
# step, lays the new layers in, and saves. It writes `error` where it stops, and `done` in the end, as `run_gimp` waits for
ADD_SCRIPT = r"""
import json
import os
import gi
gi.require_version("Gimp", "3.0")
gi.require_version("Gegl", "0.4")
from gi.repository import Gegl, Gimp, Gio

spec = json.load(open(os.environ["TERRAINFU_SPEC"]))
work = spec["work"]


def named(name, patterns):
  for pattern in patterns:
    head, star, tail = pattern.lower().partition("*")
    if (name == head) if not star else (len(name) >= len(head) + len(tail) and name.startswith(head) and name.endswith(tail)):
      return True
  return False


def edit():
  image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(spec["source"]))
  w, h = image.get_width(), image.get_height()
  if spec["layers"] and (w, h) != tuple(spec["pixels"]):
    return f"the image is {w} x {h} pixels, not {spec['pixels'][0]} x {spec['pixels'][1]}"
  for layer in image.get_layers():
    if named(layer.get_name().lower(), spec["remove"]):
      image.remove_layer(layer)
  if spec["also"]:
    scope = dict(globals(), image=image, w=w, h=h, error=None, extra=spec["extra"])
    exec(spec["also"], scope)
    if scope["error"]:
      return scope["error"]
  # listed top first: each goes in at the same place, so the last in is the top
  for name, raw, mode in reversed(spec["layers"]):
    layer = Gimp.Layer.new(image, name, w, h, Gimp.ImageType.RGBA_IMAGE, 100.0, getattr(Gimp.LayerMode, mode.upper()))
    image.insert_layer(layer, None, spec["position"])
    buffer = layer.get_buffer()
    buffer.set(Gegl.Rectangle.new(0, 0, w, h), "R'G'B'A u8", open(os.path.join(work, raw), "rb").read())
    buffer.flush()
  Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, Gio.File.new_for_path(spec["output"]), None)
  return None


error = edit()
if error:
  open(os.path.join(work, "error"), "w").write(error)
open(os.path.join(work, "done"), "w").write("done")
Gimp.quit()
"""


def add_layers(source: str, output: str, layers=(), directory: str = None, remove=(), position: int = 0, also: str = "", extra=None,
               timeout: int = 1800) -> None:
  """Writes the .xcf `output`, which may be `source`, as `source` with `layers` laid in it and the layers named in `remove` taken out, by
  one pass of GIMP, and every other layer as it was.

  `layers` is a list of (name, RGBA array of the image's size, 8 bits) or with a layer mode's name as a third, as "erase", which takes away what it
  covers of the layers below it in its group, the first of them the top one, which go in at `position`, the number
  of layers above them, 0 being above all the others. `remove` is names, each matching the layers of that name whatever the case, or of
  the start and end that it gives about one `*`, as `roads*-aerodromes`: a pass names what it replaces, and a layer of the name of one it lays
  stays unless it is named. `also` is a GIMP Python script, which a pass has for itself: it runs after the layers
  are taken out and before the new ones go in, with `image`, `w`, `h`, `work` (`directory`), `extra` (the dictionary the caller gives, of JSON),
  GIMP's own `Gimp`, `Gegl` and `Gio`, and `os` in scope, and sets `error` to a message to stop without saving. It raises XcfError for
  that, and for an array that is not the image's size. `directory` is where the pass keeps its files, and the script's `work`: `render`'s
  files, the caller's own `mask.raw`."""
  import json
  import numpy as np
  names = []
  shape = np.shape(layers[0][1]) if layers else (0, 0, 4)
  modes = {}
  for index, item in enumerate(layers):
    name, rgba = item[:2]
    modes[name] = item[2] if len(item) > 2 else "normal"
    rgba = np.ascontiguousarray(rgba, dtype=np.uint8)
    if rgba.ndim != 3 or rgba.shape[2] != 4 or rgba.shape != shape:
      raise XcfError(f"the layer {name} is not an RGBA image of the size of the first")
    rgba.tofile(os.path.join(directory, f"layer{index}.raw"))
    names.append((name, f"layer{index}.raw", modes[name]))
  for stale in ("error", "done"):  # a kept directory's last run is not this one's
    if os.path.exists(os.path.join(directory, stale)):
      os.remove(os.path.join(directory, stale))
  spec = dict(work=directory, source=os.path.abspath(source), output=os.path.abspath(output), layers=names, remove=list(remove),
              position=position, also=also, extra=extra or {},
              pixels=[shape[1], shape[0]])
  path = os.path.join(directory, "add-layers.json")
  with open(path, "w") as f:
    json.dump(spec, f)
  run_gimp(ADD_SCRIPT, dict(TERRAINFU_SPEC=path), directory, timeout)
  if os.path.exists(os.path.join(directory, "error")):
    with open(os.path.join(directory, "error")) as f:
      raise XcfError(f.read())


def render(xcf: str, directory: str, timeout: int = 900, water16: bool = False) -> tuple:
  """Has GIMP render each group of the .xcf's layers into `directory`, as raw RGBA, and returns the groups' sizes and
  the bits of the file's channels, 8 or more."""
  for name in os.listdir(directory):  # a kept directory's last run is not this one's
    if name.endswith((".size", ".rgba")):
      os.remove(os.path.join(directory, name))
  run_gimp(GIMP_SCRIPT, dict(TERRAINFU_XCF=os.path.abspath(xcf), TERRAINFU_OUT=directory,
                             TERRAINFU_GROUPS=",".join(GROUPS + OPTIONAL + APART_GROUPS), TERRAINFU_APART=APART,
                             TERRAINFU_APART_OF=",".join(APART_OF), **({"TERRAINFU_WATER16": "1"} if water16 else {})), directory, timeout)
  with open(os.path.join(directory, "layers.txt")) as f:
    for layer in f.read().split("\n"):
      if not layer.lower().startswith(GROUPS + OPTIONAL):
        print(f"terrainfu xcf: the layer {layer!r} is in no group, and is not used", file=sys.stderr)
  with open(os.path.join(directory, "precision.txt")) as f:
    bits = 8 if "U8" in f.read().upper() else 16
  sizes = {}
  for group in GROUPS + OPTIONAL + APART_GROUPS:
    path = os.path.join(directory, group + ".size")
    if not os.path.exists(path):
      if group in APART_GROUPS or group in OPTIONAL:
        continue
      raise SystemExit(f"terrainfu xcf: the .xcf has no layer named {group}*, which the map needs")
    with open(path) as f:
      sizes[group] = tuple(int(n) for n in f.read().split())
  return sizes, bits


def load(directory: str, group: str, size: tuple):
  """A rendered group, as an array of RGBA of 8 or 16 bits, as `size`, its width, height and bits, says."""
  import numpy as np
  width, height, bits = size if len(size) == 3 else (*size, 8)
  with open(os.path.join(directory, group + ".rgba"), "rb") as f:
    return np.frombuffer(f.read(), np.uint16 if bits == 16 else np.uint8).reshape(height, width, 4)


def smooth(values, sigma: float):
  """Blurs a float image by a Gaussian of `sigma` pixels, which closes the steps that 8 bits leave in a slope."""
  import numpy as np
  if sigma <= 0:
    return values
  radius = max(1, int(sigma * 3))
  kernel = np.exp(-0.5 * (np.arange(-radius, radius + 1) / sigma) ** 2)
  kernel /= kernel.sum()
  padded = np.pad(values, radius, mode="edge")
  padded = np.apply_along_axis(lambda row: np.convolve(row, kernel, mode="valid"), 1, padded)
  return np.apply_along_axis(lambda col: np.convolve(col, kernel, mode="valid"), 0, padded)[:values.shape[0], :values.shape[1]]


SHORE_SIGMA = 0.9  # the pixels over which a layered map's water softens at its banks


def images(groups: dict, heightmap_pixels: int, sigma: float, size: float, fade: float = 450.0, rails=None, grade=None, water_depth: bool = False) -> dict:
  """Makes the sources' images from the rendered groups, each an RGBA array of 8 or 16 bits: {file suffix: PIL
  image}. `size` is the terrain's extent, square, in units, over which the front fades by `fade` units. `rails`, the lines of the
  map's railway (`terrainfu/rails.py`), have the woods cleared from under them, as a road's are, a texel to each side, in the terrain
  map and not in the houses image. A file's own `rails` layer is the railway, and `rails` is not read then: what is drawn there is cleared
  from the woods, and it is written as a mask, `rails`, wherever it is painted over half opaque, if it is painted anywhere.
  `grade`, a dict of `lines` (the rails', as `railgrade.grade` takes them) and `z_range` (the heightmap's black and white), has the heightmap
  graded along the rails as `terrainfu railgrade` says, before anything is made from it, and the woods and hedges cleared from its footprint, the
  slopes as well as the bed; the report is put in `grade["report"]`. A heightmap without it is made as it was."""
  import numpy as np
  from PIL import Image
  from .front import from_band

  def opacity(group):
    rgba = groups[group]
    return rgba[..., 3].astype(np.float64) / np.iinfo(rgba.dtype).max

  # the terrain map's channels are as opaque as their layers, so that thin woods, and a road's soft edge, keep their
  # levels; the city and the front are where they are painted over half
  terrain = np.stack([np.round(opacity(g) * 255) for g in ("roads", "forest", "water")], axis=-1).astype(np.uint8)
  depth_picture = None
  if water_depth:
    # the layer `water`'s opacity is the water's depth, as a fraction of the map's, wherever there is water. The terrain map's blue is the water's coverage: the wet pixels,
    # those with any opacity, smoothed a little so that a bank is soft, as it is painted in the old files, and held to half or more on a wet pixel and under half on a dry one,
    # so that the wet set is the layers' to the pixel, and a stream a pixel wide stays. The depth is a picture of its own, in the blue that the depth formula gives
    # (`toolcommon.depth_blue`), which `terrainfu brushes --water-depth-map` reads back
    from scipy.ndimage import gaussian_filter
    from toolcommon import depth_blue
    wet = opacity("water") > 0
    soft = gaussian_filter(wet.astype(np.float64), SHORE_SIGMA)
    coverage = np.where(wet, np.maximum(soft, 129 / 255), np.minimum(soft, 126 / 255))
    terrain[..., 2] = np.round(coverage * 255).astype(np.uint8)
    depth_picture = Image.fromarray(np.round(depth_blue(opacity("water")) * 255).astype(np.uint8), "L")
  houses = None
  roads, forest = (group + APART for group in APART_OF)
  if roads in groups or forest in groups:
    # the map as it was without them is kept for sceneryfu, which stands the houses and farms by the roads' edges, and by
    # its woods
    houses = terrain
    terrain = terrain.copy()
  if roads in groups:
    # these are roads, red, and no tree stands on one or a texel from its edge
    from scipy.ndimage import maximum_filter
    laid = opacity(roads)
    clear = np.clip(maximum_filter(laid, size=3) * 2.0, 0.0, 1.0)
    terrain[..., 0] = np.maximum(houses[..., 0], np.round(laid * 255).astype(np.uint8))
    terrain[..., 1] = np.round(houses[..., 1] * (1.0 - clear)).astype(np.uint8)
  if forest in groups:
    # and the trees that line them stand where they are laid, as the woods do
    terrain[..., 1] = np.maximum(terrain[..., 1], np.round(opacity(forest) * 255).astype(np.uint8))
  drawn = None
  if "rails" in groups:
    drawn = opacity("rails") >= 0.5
    if drawn.any():
      # the layer is the railway, and the line that is laid is its: what it clears is the layer's, and not the last rails'
      rails = drawn
    else:
      drawn = None
  if rails is not None and (not isinstance(rails, list) or rails):
    # a railway is cut through a wood as wide as a road, and no tree stands on it or a texel from its edge; it is never written in
    # red, which is the roads'
    from scipy.ndimage import maximum_filter
    from .rails import GRASS_KEEP, raster
    clear = np.clip(maximum_filter(raster(rails, size, terrain.shape[0], GRASS_KEEP), size=3) * 2.0, 0.0, 1.0)
    terrain[..., 1] = np.round(terrain[..., 1] * (1.0 - clear)).astype(np.uint8)
  city = opacity("city") >= 0.5
  front = from_band(opacity("front") >= 0.5, size, fade)

  # the stack as gray, over black where it is not painted
  rgba = groups["heightmap"].astype(np.float64) / np.iinfo(groups["heightmap"].dtype).max
  height = rgba[..., :3].mean(axis=-1) * rgba[..., 3]
  if heightmap_pixels and heightmap_pixels != height.shape[0]:
    # the mean of each block, which has more levels than the 8 bits it was painted in
    step = height.shape[0] / heightmap_pixels
    if step != int(step) or height.shape[0] != height.shape[1]:
      raise SystemExit(f"terrainfu xcf: the heightmap's {height.shape[1]} x {height.shape[0]} pixels do not divide into "
                       f"{heightmap_pixels} square")
    step = int(step)
    height = height.reshape(heightmap_pixels, step, heightmap_pixels, step).mean(axis=(1, 3))
  height = np.clip(smooth(height, sigma), 0.0, 1.0)
  if grade is not None:
    from . import railgrade
    low, high = grade["z_range"]
    graded, footprint, grade["report"] = railgrade.apply(low + (high - low) * height, size, grade["lines"], terrain[..., 0] > 127)
    # only the pixels that were moved take their new heights, so that the rest of the heightmap is what it was, bit for bit
    moved = graded != low + (high - low) * height
    height = np.where(moved, (graded - low) / (high - low), height)
    wide = np.asarray(Image.fromarray(footprint.astype(np.uint8) * 255).resize((terrain.shape[1], terrain.shape[0]), Image.NEAREST)) > 127
    terrain[..., 1] = np.where(wide, 0, terrain[..., 1])
    grade["footprint"] = footprint

  # the railway's earthworks and the roads' (a cutting at a viaduct's end, a ramp), which the layers hold: the footprint is where they move the ground and a pixel about it, as
  # `railgrade` makes it, and the woods are cleared from it
  touched = None
  for earthworks in ("heightmap-rails", "heightmap-roads"):
    # a layer that holds nothing still gives a footprint, empty: the map's build asks for the picture where the layer is in the file
    if earthworks in groups:
      touched = opacity(earthworks) > 0 if touched is None else touched | (opacity(earthworks) > 0)
  if touched is not None:
    from scipy.ndimage import binary_dilation
    footprint = binary_dilation(touched, structure=np.ones((3, 3), dtype=bool))
    terrain[..., 1] = np.where(footprint, 0, terrain[..., 1])
    made_grade = np.where(footprint, 255, 0).astype(np.uint8)
  else:
    made_grade = None
  made = {
    "heightmap": Image.fromarray(np.round(height * 65535).astype(np.uint16)),
    "terrain": Image.fromarray(terrain, "RGB"),
    "city": Image.fromarray(np.where(city, 255, 0).astype(np.uint8), "L"),
    "front": Image.fromarray(np.round(front * 255).astype(np.uint8), "L"),
  }
  if depth_picture is not None:
    made["water-depth"] = depth_picture
  if houses is not None:
    made["houses"] = Image.fromarray(houses, "RGB")
  if drawn is not None:
    made["rails"] = Image.fromarray(np.where(drawn, 255, 0).astype(np.uint8), "L")
  if "quay" in groups and (opacity("quay") > 0).any():
    made["quay"] = Image.fromarray(np.round(opacity("quay") * 255).astype(np.uint8), "L")
  if "bridges" in groups and (opacity("bridges") >= 0.5).any():
    made["bridges"] = Image.fromarray(np.round(opacity("bridges") * 255).astype(np.uint8), "L")
  if made_grade is not None and grade is None:
    made["grade"] = Image.fromarray(made_grade, "L")
  if grade is not None:
    # what the grading moved, and the ring about it, at the heightmap's pixels: the brushes lay it in fine leaves (`terrainfu brushes --rail-footprint`)
    made["grade"] = Image.fromarray(np.where(grade["footprint"], 255, 0).astype(np.uint8), "L")
  return made


def add_arguments(p):
  p.add_argument("xcf", help="the layered GIMP file")
  p.add_argument("output", help="the directory to write the images into")
  p.add_argument("--water-depth", action="store_true",
                 help="the layer `water`'s opacity is the depth of the water, as a fraction of the map's `terrainfu brushes --water-depth`: the terrain map's blue is then the water's "
                      "coverage, soft at its banks, and the depth is the picture `water-depth`")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units, over which the "
                                                           "front's mask fades")
  p.add_argument("--name", help="the map's name, which starts each image's (default: the file's)")
  p.add_argument("--heightmap-pixels", type=int, default=2048,
                 help="the heightmap's width and height, the mean of the painted pixels (default 2048; 0 keeps them)")
  p.add_argument("--smooth", type=float,
                 help="blurs the heightmap by this many of its pixels, closing the steps of an 8 bit file (default 1 "
                      "for one of 8 bits, 0 for one of 16 or more)")
  p.add_argument("--fade", type=float, default=450.0,
                 help="how far the front's mask fades across its painted edges, as `terrainfu front --fade` (default 450)")
  p.add_argument("--rails", metavar="FILE", help="the railway, the corners of its `_rails.ent` or its mask over the same extent: its lines "
                                                 "have the woods of the terrain map cleared from under them, as wide as a road's")
  p.add_argument("--grade-rails", action="store_true",
                 help="grades the heightmap along the rails of --rails (a `_rails.ent`) by the least cutting and banking that holds the rule, "
                      "as `terrainfu railgrade` does, and clears the woods from the slopes too; it needs --z-range")
  p.add_argument("--z-range", type=float, nargs=2, metavar=("LOW", "HIGH"), help="the z of the heightmap's black and white, for --grade-rails")
  p.add_argument("--keep", metavar="DIR", help="keeps GIMP's raw layers in this directory, for a look")


def run(args) -> int:
  name = args.name or os.path.splitext(os.path.basename(args.xcf))[0]
  if not os.path.isfile(args.xcf):
    print(f"terrainfu xcf: no such file: {args.xcf}", file=sys.stderr)
    return 1
  os.makedirs(args.output, exist_ok=True)
  directory = args.keep or tempfile.mkdtemp(prefix="terrainfu-xcf-")
  os.makedirs(directory, exist_ok=True)
  try:
    sizes, bits = render(args.xcf, directory, water16=args.water_depth)
    groups = {group: load(directory, group, size) for group, size in sizes.items()}
    sigma = args.smooth if args.smooth is not None else (1.0 if bits == 8 else 0.0)
    rails = None
    if args.rails:
      from .rails import read as read_rails
      try:
        rails = read_rails(args.rails, args.size)
      except ValueError as e:
        print(f"terrainfu xcf: {e}", file=sys.stderr)
        return 1
    grade = None
    if args.grade_rails:
      if not args.rails or not args.rails.endswith(".ent") or not args.z_range or args.z_range[1] <= args.z_range[0]:
        print("terrainfu xcf: --grade-rails needs the rails, --rails a `_rails.ent`, and --z-range LOW HIGH", file=sys.stderr)
        return 1
      grade = {"lines": rails, "z_range": tuple(args.z_range)}
    from .terrainmap import TerrainMapError
    try:
      made = images(groups, args.heightmap_pixels, sigma, args.size, args.fade, rails, grade, args.water_depth)
    except TerrainMapError as e:
      print(f"terrainfu xcf: {e}", file=sys.stderr)
      return 1
    if grade is not None:
      from .railgrade import describe
      for text in describe(grade["report"], "xcf"):
        print(text, file=sys.stderr)
    for suffix, image in made.items():
      path = os.path.join(args.output, f"{name}-{suffix}.png")
      image.save(path, optimize=True)
      print(f"terrainfu xcf: wrote {path}, {image.width} x {image.height}", file=sys.stderr)
  finally:
    if not args.keep:
      shutil.rmtree(directory, ignore_errors=True)
  return 0
