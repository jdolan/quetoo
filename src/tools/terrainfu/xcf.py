"""Make a map's source images from its layered GIMP file, so that the .xcf is the one place the map is painted.

A map's sources are a heightmap, a terrain map, a city mask and the front's mask: `terrainfu brushes`, `ground`,
`chart`, `mask` and sceneryfu read them. The artist paints them as layers of one .xcf, and this makes them from it.
A layer belongs to a group by the start of its name, so `heightmap` and `heightmap2` are both the heightmap's, and
a group is the layers of it that are visible, stacked as GIMP stacks them, with their blend modes, opacity and live
filters: a blurred layer is blurred. A group must have a layer.

  forest*      the woods, the terrain map's green, wherever the layer is painted
  roads*       the roads, its red
  water*       the rivers and lakes, its blue
  city*        the city, its mask, which sceneryfu fills with houses
  front*       the front, a grayscale mask, as `terrainfu front` makes
  heightmap*   the heightmap, the stack of layers read as gray: white is the highest ground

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

# runs inside GIMP, which has no other way to be told what to do than its environment
GIMP_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
gi.require_version("Gegl", "0.4")
from gi.repository import Gegl, Gimp, Gio

source, out = os.environ["TERRAINFU_XCF"], os.environ["TERRAINFU_OUT"]
groups = os.environ["TERRAINFU_GROUPS"].split(",")
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(source))
names = [layer.get_name() for layer in image.get_layers()]
with open(os.path.join(out, "layers.txt"), "w") as f:
  f.write("\n".join(names))
for group in groups:
  copy = image.duplicate()
  members = 0
  for layer in copy.get_layers():
    member = layer.get_name().lower().startswith(group)
    layer.set_visible(member)
    members += member
  if not members:
    continue
  merged = copy.merge_visible_layers(Gimp.MergeType.CLIP_TO_IMAGE)
  buffer = merged.get_buffer()
  rect = buffer.get_extent()
  data = buffer.get(rect, 1.0, "R'G'B'A u8", Gegl.AbyssPolicy.NONE)
  with open(os.path.join(out, group + ".rgba"), "wb") as f:
    f.write(bytes(data))
  with open(os.path.join(out, group + ".size"), "w") as f:
    f.write("%d %d" % (rect.width, rect.height))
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
  raise SystemExit("terrainfu xcf: GIMP 3 is not installed, which it needs to render the .xcf's layers: "
                   "install it from gimp.org, or name its gimp-console in the GIMP environment variable")


def render(xcf: str, directory: str, timeout: int = 900) -> dict:
  """Has GIMP render each group of the .xcf's layers into `directory`, as raw RGBA, and returns the groups' sizes."""
  script = os.path.join(directory, "render.py")
  with open(script, "w") as f:
    f.write(GIMP_SCRIPT)
  env = dict(os.environ, TERRAINFU_XCF=os.path.abspath(xcf), TERRAINFU_OUT=directory, TERRAINFU_GROUPS=",".join(GROUPS))
  command = [find_gimp(), "-i", "--batch-interpreter=python-fu-eval", "-b", f"exec(open({script!r}).read())",
             "-b", "(gimp-quit 0)"]
  done = os.path.join(directory, "done")
  for name in os.listdir(directory):  # a kept directory's last run is not this one's
    if name == "done" or name.endswith((".size", ".rgba")):
      os.remove(os.path.join(directory, name))
  # python-fu-eval reports "returned no return values" even when its script ran, and GIMP may then stay running as a
  # background process, so the script's own mark says it did, and GIMP is stopped once it is there
  gimp = subprocess.Popen(command, env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
  try:
    waited = 0.0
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
    raise SystemExit(f"terrainfu xcf: GIMP did not finish in {timeout} s" if waited >= timeout else
                     "terrainfu xcf: GIMP did not render the layers: is the file a GIMP 3 .xcf, and GIMP 3 the one found?")
  with open(os.path.join(directory, "layers.txt")) as f:
    for layer in f.read().split("\n"):
      if not layer.lower().startswith(GROUPS):
        print(f"terrainfu xcf: the layer {layer!r} is in no group, and is not used", file=sys.stderr)
  sizes = {}
  for group in GROUPS:
    path = os.path.join(directory, group + ".size")
    if not os.path.exists(path):
      raise SystemExit(f"terrainfu xcf: the .xcf has no layer named {group}*, which the map needs")
    with open(path) as f:
      sizes[group] = tuple(int(n) for n in f.read().split())
  return sizes


def load(directory: str, group: str, size: tuple):
  import numpy as np
  with open(os.path.join(directory, group + ".rgba"), "rb") as f:
    return np.frombuffer(f.read(), np.uint8).reshape(size[1], size[0], 4)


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


def images(groups: dict, heightmap_pixels: int, sigma: float) -> dict:
  """Makes the sources' images from the rendered groups, each an RGBA array: {file suffix: PIL image}."""
  import numpy as np
  from PIL import Image

  def mask(group):
    return groups[group][..., 3] >= 128

  roads, woods, water, city = mask("roads"), mask("forest"), mask("water"), mask("city")
  terrain = np.zeros(roads.shape + (3,), np.uint8)
  terrain[..., 0][roads] = 255
  terrain[..., 1][woods] = 255
  terrain[..., 2][water] = 255

  # the stack as gray, over black where it is not painted
  rgba = groups["heightmap"].astype(np.float64)
  height = (rgba[..., :3].mean(axis=-1) / 255.0) * (rgba[..., 3] / 255.0)
  if heightmap_pixels and heightmap_pixels != height.shape[0]:
    # the mean of each block, which has more levels than the 8 bits it was painted in
    step = height.shape[0] / heightmap_pixels
    if step != int(step) or height.shape[0] != height.shape[1]:
      raise SystemExit(f"terrainfu xcf: the heightmap's {height.shape[1]} x {height.shape[0]} pixels do not divide into "
                       f"{heightmap_pixels} square")
    step = int(step)
    height = height.reshape(heightmap_pixels, step, heightmap_pixels, step).mean(axis=(1, 3))
  height = np.clip(smooth(height, sigma), 0.0, 1.0)

  front = groups["front"].astype(np.float64)
  front = np.clip(front[..., :3].mean(axis=-1) * front[..., 3] / 255.0, 0, 255).round().astype(np.uint8)

  return {
    "heightmap": Image.fromarray(np.round(height * 65535).astype(np.uint16)),
    "terrain": Image.fromarray(terrain, "RGB"),
    "city": Image.fromarray(np.where(city, 255, 0).astype(np.uint8), "L"),
    "front": Image.fromarray(front, "L"),
  }


def add_arguments(p):
  p.add_argument("xcf", help="the layered GIMP file")
  p.add_argument("output", help="the directory to write the images into")
  p.add_argument("--name", help="the map's name, which starts each image's (default: the file's)")
  p.add_argument("--heightmap-pixels", type=int, default=2048,
                 help="the heightmap's width and height, the mean of the painted pixels (default 2048; 0 keeps them)")
  p.add_argument("--smooth", type=float, default=1.0,
                 help="blurs the heightmap by this many of its pixels, closing the steps of its 8 bits (default 1)")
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
    sizes = render(args.xcf, directory)
    groups = {group: load(directory, group, sizes[group]) for group in GROUPS}
    made = images(groups, args.heightmap_pixels, args.smooth)
    for suffix, image in made.items():
      path = os.path.join(args.output, f"{name}-{suffix}.png")
      image.save(path, optimize=True)
      print(f"terrainfu xcf: wrote {path}, {image.width} x {image.height}", file=sys.stderr)
  finally:
    if not args.keep:
      shutil.rmtree(directory, ignore_errors=True)
  return 0
