#!/usr/bin/env python3
"""MD3 animation viewer.

Plays back a Quetoo/Quake III player model's legs -> torso -> head hierarchy
for a single named `animation.cfg` sequence, with no textures and no lighting.
With --screenshot it instead saves stills of the animation's first frame from
four sides, one row per tint set, and exits.
Useful for checking whether an animation is baked smoothly into the .md3 frames
themselves, independent of the game engine's interpolation and playback logic.
"""

import argparse
import math
import struct
from dataclasses import dataclass
from pathlib import Path

import pygame
from OpenGL.GL import (
  GL_ALPHA_TEST,
  GL_BLEND,
  GL_COLOR_BUFFER_BIT,
  GL_CULL_FACE,
  GL_DEPTH_BUFFER_BIT,
  GL_DEPTH_TEST,
  GL_FILL,
  GL_FRONT_AND_BACK,
  GL_GREATER,
  GL_LINE,
  GL_LINEAR,
  GL_MODELVIEW,
  GL_ONE_MINUS_SRC_ALPHA,
  GL_PROJECTION,
  GL_REPEAT,
  GL_RGB,
  GL_RGBA,
  GL_SRC_ALPHA,
  GL_TEXTURE_2D,
  GL_TEXTURE_MAG_FILTER,
  GL_TEXTURE_MIN_FILTER,
  GL_TEXTURE_WRAP_S,
  GL_TEXTURE_WRAP_T,
  GL_TRIANGLES,
  GL_UNSIGNED_BYTE,
  glAlphaFunc,
  glBegin,
  glBindTexture,
  glBlendFunc,
  glClear,
  glClearColor,
  glColor3f,
  glDisable,
  glDrawPixels,
  glEnable,
  glEnd,
  glGenTextures,
  glLoadIdentity,
  glMatrixMode,
  glPolygonMode,
  glReadPixels,
  glTexCoord2f,
  glTexImage2D,
  glTexParameteri,
  glVertex3f,
  glWindowPos2i,
)
from OpenGL.GLU import gluLookAt, gluPerspective
import numpy as np
from PIL import Image, ImageDraw
from md3 import Md3Model, Tag, Vec3, parse_skin, read_md3, resolve_texture
from pygame.locals import DOUBLEBUF, KEYDOWN, MOUSEBUTTONDOWN, MOUSEBUTTONUP, MOUSEMOTION, MOUSEWHEEL, OPENGL, QUIT

# Animation slots, in the exact order animation.cfg entries are parsed. This
# mirrors entity_animation_t in src/shared/shared.h.
ANIMATION_NAMES = [
  "BOTH_DEATH1", "BOTH_DEAD1", "BOTH_DEATH2", "BOTH_DEAD2", "BOTH_DEATH3", "BOTH_DEAD3",
  "TORSO_GESTURE",
  "TORSO_ATTACK1", "TORSO_ATTACK2",
  "TORSO_DROP", "TORSO_RAISE",
  "TORSO_STAND1", "TORSO_STAND2",
  "LEGS_WALKCR", "LEGS_WALK", "LEGS_RUN", "LEGS_BACK", "LEGS_SWIM",
  "LEGS_JUMP1", "LEGS_LAND1", "LEGS_JUMP2", "LEGS_LAND2",
  "LEGS_IDLE", "LEGS_IDLECR",
  "LEGS_TURN",
]
# Tint color sets cycled with 'c': (label, shirt/pants/helmet colors). None
# takes each texture's tintmap.tint_*_default colors from its .mat.
TINT_SETS = [
  ("mat defaults", None),
  ("red", [(1.0, 0.0, 0.0)] * 3),
  ("blue", [(0.0, 0.0, 1.0)] * 3),
  ("mixed", [(0.9, 0.7, 0.1), (0.2, 0.5, 0.9), (0.1, 0.8, 0.3)]),
  ("off", []),
]
# the engine's tintmapDefaults are zeroed where a .mat sets none (r_mesh_draw.c)
BLACK = (0.0, 0.0, 0.0)

# --screenshot's columns, as camera yaws: a front three-quarter, the front, the left side, the back
SCREENSHOT_YAWS = (55.0, 90.0, 0.0, -90.0)
SCREENSHOT_SIZE = (360, 640)


def frame_figure(points: list[Vec3], width: int, height: int, fov: float) -> tuple[float, float, float, float]:
  """The centre of `points` and the camera distance that holds them all in a view of `width` by `height`."""
  lo = [min(p[i] for p in points) for i in range(3)]
  hi = [max(p[i] for p in points) for i in range(3)]
  cx, cy, cz = ((a + b) / 2.0 for a, b in zip(lo, hi))
  radius = max(math.hypot(p[0] - cx, p[1] - cy) for p in points)
  half = math.tan(math.radians(fov) / 2.0)
  dist = max((hi[2] - lo[2]) / 2.0 / half, radius / (half * width / height))
  return cx, cy, cz, dist * 1.08 + radius / 2.0


ANIM_TORSO_GESTURE = ANIMATION_NAMES.index("TORSO_GESTURE")
ANIM_LEGS_WALKCR = ANIMATION_NAMES.index("LEGS_WALKCR")


@dataclass
class Animation:
  name: str
  first_frame: int
  num_frames: int
  looping_frames: int
  hz: int


def parse_animation_cfg(path: Path) -> list[Animation]:
  """Parse animation.cfg exactly as R_LoadMd3Animations does (see
  src/client/renderer/r_mesh_model_md3.c), including the trick where LEGS_*
  frame numbers are stored relative to TORSO_GESTURE and must be rebased to
  the legs model's own frame numbering."""
  animations: list[Animation] = []
  skip = 0

  for raw_line in path.read_text().splitlines():
    line = raw_line.split("//")[0].strip()
    if not line:
      continue

    tokens = line.split()
    if len(tokens) < 4 or not tokens[0].lstrip("-").isdigit():
      continue

    first_frame, num_frames, looping_frames, hz = (int(t) for t in tokens[:4])
    index = len(animations)

    if index == ANIM_LEGS_WALKCR:
      skip = first_frame - animations[ANIM_TORSO_GESTURE].first_frame
    if index >= ANIM_LEGS_WALKCR:
      first_frame -= skip

    name = ANIMATION_NAMES[index] if index < len(ANIMATION_NAMES) else f"ANIM_{index}"
    animations.append(Animation(name, first_frame, num_frames, looping_frames, hz))

  return animations


def cross(a: Vec3, b: Vec3) -> Vec3:
  return (
    a[1] * b[2] - a[2] * b[1],
    a[2] * b[0] - a[0] * b[2],
    a[0] * b[1] - a[1] * b[0],
  )


def normalize(v: Vec3) -> Vec3:
  length = math.sqrt(sum(c * c for c in v))
  return tuple(c / length for c in v) if length > 1e-9 else (0.0, 0.0, 0.0)


def apply_tag(tag: Tag, point: Vec3) -> Vec3:
  """Transforms `point` from the tag's child space into its parent space."""
  origin, axis0, axis1, axis2 = tag
  x, y, z = point
  return (
    origin[0] + x * axis0[0] + y * axis1[0] + z * axis2[0],
    origin[1] + x * axis0[1] + y * axis1[1] + z * axis2[1],
    origin[2] + x * axis0[2] + y * axis1[2] + z * axis2[2],
  )


def lerp_tag(tag_a: Tag, tag_b: Tag, frac: float) -> Tag:
  """Linearly blends two tags' origins and axes toward `tag_b` by `frac`,
  mirroring R_ApplyMeshTag's `Mat4_Mix(t2->matrix, t1->matrix, back_lerp)`
  (see src/client/renderer/r_mesh.c). Without this, only the vertices *within*
  each part get interpolated -- the rigid legs->torso->head attachment itself
  would still snap frame-to-frame, which is most of a player model's visible
  motion, so skipping it makes interpolation look like it barely does anything."""
  if frac <= 0.0:
    return tag_a

  def lerp3(a, b):
    return (a[0] + (b[0] - a[0]) * frac, a[1] + (b[1] - a[1]) * frac, a[2] + (b[2] - a[2]) * frac)

  return tuple(lerp3(a, b) for a, b in zip(tag_a, tag_b))


def upload_texture(tex_id: int, width: int, height: int, data: bytes) -> int:
  glBindTexture(GL_TEXTURE_2D, tex_id)
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR)
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR)
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_REPEAT)
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_REPEAT)
  glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, width, height, 0, GL_RGBA, GL_UNSIGNED_BYTE, data)
  return tex_id


def read_tint_defaults(mat_path: Path) -> list[tuple[float, float, float] | None]:
  """The tintmap.tint_{r,g,b}_default colors of a .mat, None where unset."""
  defaults = [None, None, None]
  if mat_path.is_file():
    for line in mat_path.read_text().splitlines():
      tokens = line.split()
      for index, channel in enumerate("rgb"):
        if tokens and tokens[0] == f"tintmap.tint_{channel}_default":
          if len(tokens) < 4:
            raise ValueError(f"{mat_path}: {tokens[0]} needs 3 components: {line.strip()}")
          defaults[index] = tuple(float(t) for t in tokens[1:4])
  return defaults


class SkinTexture:
  """A skin's diffuse map with its `<texture>_tint.png` applied on the CPU,
  as mesh_fs.glsl does on the GPU, so fixed-function GL can show tinting.
  Re-composes whenever the tintmap or .mat changes on disk."""

  def __init__(self, data_root: Path, rel_path: str, image_path: Path):
    self.image_path = image_path
    self.tint_path = data_root / f"{rel_path}_tint.png"
    self.mat_path = data_root / f"{rel_path}.mat"
    self.tex_id = int(glGenTextures(1))
    self.stamp = None
    self.diffuse = None
    self.tint = None
    self.defaults = [None, None, None]

  def _stamp(self):
    return tuple(p.stat().st_mtime_ns if p.is_file() else None for p in (self.image_path, self.tint_path, self.mat_path))

  def load(self):
    self.stamp = self._stamp()
    image = Image.open(self.image_path).convert("RGBA")
    self.diffuse = np.asarray(image).astype(np.float32) / 255.0
    self.tint = None
    if self.tint_path.is_file():
      # the engine samples both maps by UV, so a tintmap of another size still lines up
      tint = Image.open(self.tint_path).convert("RGBA").resize(image.size, Image.BILINEAR)
      self.tint = np.asarray(tint).astype(np.float32) / 255.0
    self.defaults = read_tint_defaults(self.mat_path)

  def stale(self) -> bool:
    return self._stamp() != self.stamp

  def compose(self, colors: list | None):
    """Uploads the diffuse map tinted with `colors` (None for the .mat
    defaults, empty for untinted)."""
    rgb = self.diffuse[..., :3]
    if self.tint is not None and colors != []:
      if colors is None:
        colors = [c or BLACK for c in self.defaults]
      alpha = self.tint[..., 3:4]
      rgb = rgb * (1.0 - alpha)
      for index, color in enumerate(colors):
        rgb = rgb + np.asarray(color, dtype=np.float32) * (self.tint[..., index:index + 1] * alpha)
    pixels = np.concatenate([np.clip(rgb, 0.0, 1.0), self.diffuse[..., 3:4]], axis=-1)
    height, width = pixels.shape[:2]
    upload_texture(self.tex_id, width, height, (pixels * 255.0 + 0.5).astype(np.uint8).tobytes())


def frame_for(anim: Animation, elapsed_ms: float, loop: bool = True) -> int:
  """Resolves an absolute model frame index for the given animation and elapsed
  time, mirroring Cg_AnimateClientEntity_ (see src/cgame/common/cg_client.c).

  If `loop` is set, the whole animation restarts from frame 0 once it ends,
  regardless of `looping_frames` -- handy for eyeballing a non-looping
  animation (e.g. a death) back-to-back instead of freezing on its last frame."""
  frame_duration = 1000.0 / anim.hz
  anim_duration = anim.num_frames * frame_duration

  if loop:
    elapsed_ms %= anim_duration

  if elapsed_ms >= anim_duration:
    if anim.looping_frames:
      t = elapsed_ms - anim_duration
      loop_frame = int(t // frame_duration) % anim.looping_frames
      frame = anim.num_frames - anim.looping_frames + loop_frame
    else:
      frame = anim.num_frames - 1  # hold the final frame, as a BOTH_DEAD* pose would
  else:
    frame = int(elapsed_ms // frame_duration)

  return anim.first_frame + frame


def lerp_frame_for(anim: Animation, elapsed_ms: float, loop: bool = True) -> tuple[int, int, float]:
  """Like `frame_for`, but also resolves the *next* frame and a [0, 1) blend
  fraction toward it, mirroring the old-frame/frame interpolation Quetoo's
  renderer does every draw call (see r_mesh_draw.c) instead of snapping
  frame-to-frame at animation.cfg's hz."""
  frame_duration = 1000.0 / anim.hz
  anim_duration = anim.num_frames * frame_duration

  if loop:
    elapsed_ms %= anim_duration

  if elapsed_ms >= anim_duration:
    if anim.looping_frames:
      idx = (elapsed_ms - anim_duration) / frame_duration
      loop_frame = int(idx) % anim.looping_frames
      next_loop_frame = (loop_frame + 1) % anim.looping_frames
      frac = idx - int(idx)
      frame = anim.num_frames - anim.looping_frames + loop_frame
      next_frame = anim.num_frames - anim.looping_frames + next_loop_frame
    else:
      frame = next_frame = anim.num_frames - 1  # hold the final frame
      frac = 0.0
  else:
    idx = elapsed_ms / frame_duration
    frame = int(idx)
    frac = idx - frame
    next_frame = min(frame + 1, anim.num_frames - 1)

  return anim.first_frame + frame, anim.first_frame + next_frame, frac


def draw_surfaces(model: Md3Model, frame: int, transform, color: tuple[float, float, float],
                   next_frame: int = None, frac: float = 0.0, textures: dict[str, int] = None):
  """Draws every surface of `model` at `frame` (optionally lerped toward
  `next_frame` by `frac`). If `textures` maps a surface's name to a bound GL
  texture id, that surface is drawn textured (modulated white) instead of
  flat-colored."""
  for surface in model.surfaces:
    tex_id = textures.get(surface.name) if textures else None
    if tex_id is not None:
      glEnable(GL_TEXTURE_2D)
      glBindTexture(GL_TEXTURE_2D, tex_id)
      glColor3f(1.0, 1.0, 1.0)
    else:
      glDisable(GL_TEXTURE_2D)
      glColor3f(*color)

    verts_a = surface.frames[frame]
    verts_b = surface.frames[next_frame] if next_frame is not None and frac > 0.0 else None

    glBegin(GL_TRIANGLES)
    for i0, i1, i2 in surface.triangles:
      for i in (i0, i1, i2):
        if tex_id is not None:
          s, t = surface.texcoords[i]
          glTexCoord2f(s, t)
        if verts_b is not None:
          ax, ay, az = verts_a[i]
          bx, by, bz = verts_b[i]
          v = (ax + (bx - ax) * frac, ay + (by - ay) * frac, az + (bz - az) * frac)
        else:
          v = verts_a[i]
        x, y, z = transform(v)
        glVertex3f(x, y, z)
    glEnd()

  glDisable(GL_TEXTURE_2D)


def draw_overlay(font, window_height: int, lines: list[str]):
  """Draws a translucent block of `lines` of text in the window's top-left
  corner, as an unlit 2D pixel blit (raster position in window coordinates,
  so it ignores the 3D camera/projection entirely)."""
  line_height = font.get_linesize()
  pad = 6
  surface = pygame.Surface((420, line_height * len(lines) + pad * 2), pygame.SRCALPHA)
  surface.fill((0, 0, 0, 140))
  for i, line in enumerate(lines):
    surface.blit(font.render(line, True, (235, 235, 235)), (pad, pad + i * line_height))

  data = pygame.image.tostring(surface, "RGBA", True)

  glDisable(GL_DEPTH_TEST)
  glDisable(GL_ALPHA_TEST)
  glEnable(GL_BLEND)
  glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA)
  glWindowPos2i(10, window_height - surface.get_height() - 10)
  glDrawPixels(surface.get_width(), surface.get_height(), GL_RGBA, GL_UNSIGNED_BYTE, data)
  glDisable(GL_BLEND)
  glEnable(GL_ALPHA_TEST)
  glEnable(GL_DEPTH_TEST)


def model_center(legs: Md3Model, torso: Md3Model, frame: int) -> Vec3:
  """The center of the legs' and torso's bounds at `frame`. The orbit target
  goes here so zooming closes in on the model instead of a point above it.
  The head is left out: some models build it into lower.md3 and park
  head.md3 thousands of units away via tag_head to hide it."""
  points = [v for s in legs.surfaces for v in s.frames[frame % legs.num_frames]]
  tag_torso = legs.tags[frame % legs.num_frames].get("tag_torso")
  if tag_torso:
    torso_frame = frame % torso.num_frames
    points += [apply_tag(tag_torso, v) for s in torso.surfaces for v in s.frames[torso_frame]]
  if not points:
    raise SystemExit("model has no vertices to center the camera on")
  return tuple((min(p[i] for p in points) + max(p[i] for p in points)) * 0.5 for i in range(3))


def read_frame_bounds(path: Path):
  """Yields (mins, maxs, origin, radius) for every frame in an MD3, used only
  to pick a sane camera distance."""
  data = path.read_bytes()
  hdr_fmt = "<4si64siiiiiiiii"
  (_magic, _version, _name, _flags, num_frames, _num_tags, _num_surfaces, _num_skins,
   ofs_frames, _ofs_tags, _ofs_surfaces, _ofs_end) = struct.unpack_from(hdr_fmt, data)

  frame_fmt = "<3f3f3ff16s"
  frame_size = struct.calcsize(frame_fmt)
  for f in range(num_frames):
    mins = struct.unpack_from("<3f", data, ofs_frames + f * frame_size)
    maxs = struct.unpack_from("<3f", data, ofs_frames + f * frame_size + 12)
    origin = struct.unpack_from("<3f", data, ofs_frames + f * frame_size + 24)
    radius = struct.unpack_from("<f", data, ofs_frames + f * frame_size + 36)[0]
    yield (mins, maxs, origin, radius)


def main():
  parser = argparse.ArgumentParser(description="MD3 player model animation viewer")
  parser.add_argument("model_dir", help="Directory containing lower.md3, upper.md3, head.md3 and animation.cfg")
  parser.add_argument("-a", "--anim", default="BOTH_DEATH1", help="Animation name to play (default: BOTH_DEATH1)")
  parser.add_argument("-l", "--list", action="store_true", help="List available animations and exit")
  parser.add_argument("-s", "--skin", default="default",
                       help="Name of the .skin file (without extension) to texture the model with "
                            "(default: 'default'); also toggleable in-viewer with 't'")
  parser.add_argument("--no-skin", action="store_true", help="Start untextured, with flat per-part colors")
  parser.add_argument("--no-interpolate", action="store_true",
                       help="Start snapped to whole frames instead of blending toward the next one "
                            "(also toggleable in-viewer with 'l')")
  parser.add_argument("--screenshot", type=Path, metavar="PATH",
                      help="Save stills of the animation's first frame from four sides, one row per tint set, and exit")
  args = parser.parse_args()

  model_dir = Path(args.model_dir).expanduser().resolve()

  animations = parse_animation_cfg(model_dir / "animation.cfg")
  by_name = {a.name: a for a in animations}

  if args.list:
    for a in animations:
      print(f"{a.name:14s} first_frame={a.first_frame:4d}  num_frames={a.num_frames:3d}  "
            f"looping_frames={a.looping_frames:3d}  hz={a.hz}")
    return

  if args.anim not in by_name:
    raise SystemExit(f"Unknown animation {args.anim!r}. Use --list to see available animations.")
  anim = by_name[args.anim]

  legs = read_md3(model_dir / "lower.md3")
  torso = read_md3(model_dir / "upper.md3")
  head_path = model_dir / "head.md3"
  head = read_md3(head_path) if head_path.is_file() else None

  # BOTH_* and TORSO_* frame numbers apply identically to legs.md3 and
  # upper.md3 up through TORSO_STAND2; LEGS_* animations only drive the legs,
  # with the torso held at its first standing frame.
  torso_static = ANIMATION_NAMES.index(anim.name) >= ANIM_LEGS_WALKCR if anim.name in ANIMATION_NAMES else False
  torso_stand = by_name.get("TORSO_STAND1")

  extent = max((f[3] for f in read_frame_bounds(model_dir / "lower.md3")), default=64.0)

  pygame.init()
  pygame.key.set_repeat(300, 30)  # (delay_ms, interval_ms): repeat held keys, e.g. K_LEFT/K_RIGHT frame stepping
  w, h = SCREENSHOT_SIZE if args.screenshot else (1000, 800)
  pygame.display.set_mode((w, h), DOUBLEBUF | OPENGL | (pygame.HIDDEN if args.screenshot else 0))
  font = pygame.font.SysFont(None, 20)

  glEnable(GL_DEPTH_TEST)
  # cut out texels the way a material's alpha_test .5 does; opaque skins are unaffected
  glEnable(GL_ALPHA_TEST)
  glAlphaFunc(GL_GREATER, 0.5)
  glClearColor(0.12, 0.12, 0.14, 1.0)

  glMatrixMode(GL_PROJECTION)
  glLoadIdentity()
  gluPerspective(50.0, w / h, extent * 0.02, extent * 50.0)
  glMatrixMode(GL_MODELVIEW)

  # .skin files map an MD3 surface name straight to a data-root-relative
  # texture path (no extension); one file covers all three model parts.
  textures: dict[str, int] = {}
  skin_textures: dict[str, SkinTexture | None] = {}
  skin_path = model_dir / f"{args.skin}.skin"
  if skin_path.is_file():
    data_root = model_dir.parent.parent
    for surf_name, rel_path in parse_skin(skin_path).items():
      if rel_path not in skin_textures:
        image_path = resolve_texture(data_root, rel_path)
        skin_textures[rel_path] = SkinTexture(data_root, rel_path, image_path) if image_path else None
        if image_path is None:
          print(f"warning: no texture file found for '{surf_name}': {rel_path}")
      if skin_textures[rel_path] is not None:
        textures[surf_name] = skin_textures[rel_path].tex_id
  elif not args.no_skin:
    print(f"warning: no such skin file: {skin_path}")

  cx, cy, cz = model_center(legs, torso, anim.first_frame)
  yaw, pitch, dist = -35.0, 15.0, extent * 2.5
  orbiting = False
  panning = False
  last = (0, 0)
  wireframe = False
  paused = False
  interpolate = not args.no_interpolate
  textured = bool(textures) and not args.no_skin
  tint_index = 0
  tinted = [t for t in skin_textures.values() if t and t.tint is not None]

  def refresh_textures(force: bool = False):
    nonlocal tinted
    for skin_texture in skin_textures.values():
      if skin_texture and (force or skin_texture.stale()):
        try:
          skin_texture.load()
        except (OSError, ValueError) as error:
          if skin_texture.diffuse is None:
            raise
          # tintfu may still be writing the file; keep the last good texture and retry on the next poll
          skin_texture.stamp = None
          print(f"warning: reload of {skin_texture.image_path.name} failed, keeping the previous texture: {error}")
          continue
        skin_texture.compose(TINT_SETS[tint_index][1])
    tinted = [t for t in skin_textures.values() if t and t.tint is not None]

  refresh_textures(force=True)
  last_poll = 0
  elapsed = 0.0
  anim_index = animations.index(anim)

  clock = pygame.time.Clock()
  running = True

  def set_caption():
    status = "paused" if paused else "playing"
    pygame.display.set_caption(f"md3-fu · {model_dir.name} · {args.skin} · {anim.name} · {status}")

  def switch_anim(index):
    nonlocal anim, anim_index, torso_static, elapsed
    anim_index = index % len(animations)
    anim = animations[anim_index]
    torso_static = ANIMATION_NAMES.index(anim.name) >= ANIM_LEGS_WALKCR if anim.name in ANIMATION_NAMES else False
    elapsed = 0.0
    set_caption()

  def anim_duration_ms(a):
    return a.num_frames * (1000.0 / a.hz)

  set_caption()

  # --screenshot's stills still to be taken, as (tint index, yaw), and those taken
  shots, stills = [], []
  if args.screenshot:
    rows = [i for i, (_, colors) in enumerate(TINT_SETS) if colors != []] if tinted and textured else [0]
    shots = [(i, y) for i in rows for y in SCREENSHOT_YAWS]
    paused = True

  while running:
    dt = clock.tick(60)

    for event in pygame.event.get():
      if event.type == QUIT:
        running = False
      elif event.type == KEYDOWN:
        if event.key == pygame.K_ESCAPE:
          running = False
        elif event.key == pygame.K_w:
          wireframe = not wireframe
        elif event.key == pygame.K_l:
          interpolate = not interpolate
        elif event.key == pygame.K_t:
          if textures:
            textured = not textured
        elif event.key == pygame.K_c:
          tint_index = (tint_index + (-1 if event.mod & pygame.KMOD_SHIFT else 1)) % len(TINT_SETS)
          for skin_texture in tinted:
            skin_texture.compose(TINT_SETS[tint_index][1])
        elif event.key == pygame.K_r:
          refresh_textures(force=True)
        elif event.key == pygame.K_SPACE:
          paused = not paused
          set_caption()
        elif event.key == pygame.K_TAB:
          if event.mod & pygame.KMOD_SHIFT:
            switch_anim(anim_index - 1)
          else:
            switch_anim(anim_index + 1)
        elif event.key in (pygame.K_RIGHT, pygame.K_LEFT):
          paused = True
          set_caption()
          step = anim_duration_ms(anim) / anim.num_frames
          elapsed += step if event.key == pygame.K_RIGHT else -step
          duration = anim_duration_ms(anim)
          elapsed = elapsed % duration  # animations always loop; space just pauses/resumes
          frame = frame_for(anim, elapsed)
          print(f"{anim.name}: frame {frame} ({frame - anim.first_frame + 1}/{anim.num_frames})")
      elif event.type == MOUSEBUTTONDOWN and event.button == 1:
        # cmd+drag pans, since right-drag is awkward on a trackpad
        if pygame.key.get_mods() & pygame.KMOD_META:
          panning = True
        else:
          orbiting = True
        last = event.pos
      elif event.type == MOUSEBUTTONUP and event.button == 1:
        orbiting = False
        panning = False
      elif event.type == MOUSEBUTTONDOWN and event.button == 3:
        panning = True
        last = event.pos
      elif event.type == MOUSEBUTTONUP and event.button == 3:
        panning = False
      elif event.type == MOUSEMOTION and orbiting:
        dx, dy = event.pos[0] - last[0], event.pos[1] - last[1]
        yaw += dx * 0.35
        pitch += dy * 0.35
        last = event.pos
      elif event.type == MOUSEMOTION and panning:
        # panning moves the orbit target (cx, cy, cz) within the camera's own
        # right/up plane, so panning behaves the same regardless of orbit angle.
        dx, dy = event.pos[0] - last[0], event.pos[1] - last[1]
        rt, rp = math.radians(yaw), math.radians(pitch)
        forward = (-math.cos(rp) * math.sin(rt), -math.cos(rp) * math.cos(rt), -math.sin(rp))
        world_up = (0.0, 0.0, 1.0)
        right = cross(forward, world_up)
        right = normalize(right)
        cam_up = normalize(cross(right, forward))
        pan_speed = dist * 0.0015
        cx += (-right[0] * dx + cam_up[0] * dy) * pan_speed
        cy += (-right[1] * dx + cam_up[1] * dy) * pan_speed
        cz += (-right[2] * dx + cam_up[2] * dy) * pan_speed
        last = event.pos
      elif event.type == MOUSEWHEEL:
        dist = max(extent * 0.2, dist - event.y * extent * 0.1)

    if not paused:
      elapsed += dt

    # pick up tintmaps and .mat files rebuilt by tintfu while the viewer is open
    if pygame.time.get_ticks() - last_poll > 1000:
      last_poll = pygame.time.get_ticks()
      refresh_textures()

    legs_frame, legs_next, legs_frac = lerp_frame_for(anim, elapsed)
    legs_frame, legs_next = legs_frame % legs.num_frames, legs_next % legs.num_frames
    if not interpolate:
      legs_frac = 0.0

    if torso_static and torso_stand:
      torso_frame = torso_next = torso_stand.first_frame % torso.num_frames
      torso_frac = 0.0
    else:
      torso_frame, torso_next, torso_frac = lerp_frame_for(anim, elapsed)
      torso_frame, torso_next = torso_frame % torso.num_frames, torso_next % torso.num_frames
      if not interpolate:
        torso_frac = 0.0

    tag_torso_a = legs.tags[legs_frame].get("tag_torso")
    tag_torso_b = legs.tags[legs_next].get("tag_torso")
    tag_torso = lerp_tag(tag_torso_a, tag_torso_b, legs_frac) if tag_torso_a and tag_torso_b else tag_torso_a

    tag_head = None
    if head:
      tag_head_a = torso.tags[torso_frame].get("tag_head")
      tag_head_b = torso.tags[torso_next].get("tag_head")
      tag_head = lerp_tag(tag_head_a, tag_head_b, torso_frac) if tag_head_a and tag_head_b else tag_head_a

    if shots:
      tint_index, yaw = shots[len(stills)]
      pitch = 5.0
      for skin_texture in tinted:
        skin_texture.compose(TINT_SETS[tint_index][1])

      points = [v for s in legs.surfaces for v in s.frames[legs_frame]]
      if tag_torso:
        points += [apply_tag(tag_torso, v) for s in torso.surfaces for v in s.frames[torso_frame]]
        if head and tag_head:
          points += [apply_tag(tag_torso, apply_tag(tag_head, v)) for s in head.surfaces for v in s.frames[0]]
      cx, cy, cz, dist = frame_figure(points, w, h, 50.0)

    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT)
    glLoadIdentity()

    rt, rp = math.radians(yaw), math.radians(pitch)
    ex = cx + dist * math.cos(rp) * math.sin(rt)
    ey = cy + dist * math.cos(rp) * math.cos(rt)
    ez = cz + dist * math.sin(rp)
    gluLookAt(ex, ey, ez, cx, cy, cz, 0.0, 0.0, 1.0)

    glPolygonMode(GL_FRONT_AND_BACK, GL_LINE if wireframe else GL_FILL)
    glDisable(GL_CULL_FACE)

    active_textures = textures if textured else None

    draw_surfaces(legs, legs_frame, lambda v: v, (0.45, 0.55, 0.75), legs_next, legs_frac, active_textures)

    if tag_torso:
      draw_surfaces(torso, torso_frame, lambda v: apply_tag(tag_torso, v), (0.8, 0.55, 0.25),
                    torso_next, torso_frac, active_textures)

      if head and tag_head:
        head_transform = lambda v: apply_tag(tag_torso, apply_tag(tag_head, v))
        draw_surfaces(head, 0, head_transform, (0.85, 0.85, 0.8), textures=active_textures)

    frame_in_anim = frame_for(anim, elapsed) - anim.first_frame + 1
    overlay_lines = [
      f"{model_dir.name} / {args.skin}",
      f"{anim.name}   frame {frame_in_anim}/{anim.num_frames}   {'paused' if paused else 'playing'}",
      f"interpolate [l]: {'on' if interpolate else 'off'}   "
      f"texture [t]: {'on' if textured else 'off' if textures else 'n/a'}   wireframe [w]: {'on' if wireframe else 'off'}",
      f"tint [c]: {TINT_SETS[tint_index][0] if tinted else 'n/a'}   reload [r]",
      "space: pause/play    ←/→: step frame    tab / shift+tab: next / prev anim",
      "drag: orbit    right/cmd-drag: pan    scroll: zoom    esc: quit",
    ]
    if shots:
      data = glReadPixels(0, 0, w, h, GL_RGB, GL_UNSIGNED_BYTE)
      still = Image.frombytes("RGB", (w, h), bytes(data)).transpose(Image.FLIP_TOP_BOTTOM)
      if yaw == SCREENSHOT_YAWS[0] and tinted and textured:
        ImageDraw.Draw(still).text((8, 8), TINT_SETS[tint_index][0], fill=(255, 255, 0))
      stills.append(still)
      running = len(stills) < len(shots)
      continue

    draw_overlay(font, h, overlay_lines)

    pygame.display.flip()

  pygame.quit()

  if args.screenshot:
    columns = len(SCREENSHOT_YAWS)
    sheet = Image.new("RGB", (w * columns, h * (len(stills) // columns)))
    for i, still in enumerate(stills):
      sheet.paste(still, (w * (i % columns), h * (i // columns)))
    sheet.save(args.screenshot)


if __name__ == "__main__":
  main()
