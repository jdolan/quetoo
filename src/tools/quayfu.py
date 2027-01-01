#!/usr/bin/env python3
"""Lay a map's dock basins, quays and dock road as layers of its layered GIMP file, for the painter to correct.

The docks (docksfu) stand on the ground by the dock water. This draws what they stand by, in layers of their own, above the painter's, which it never
changes: it takes its own out and lays them again whenever it runs.

  water-docks        the basins of the dock water (every body of it but the Thames and the channels, whose inscribed circle is at least `--basin` metres
                     across) as straight runs: the outline of each is simplified, its near-level and near-plumb runs made level and plumb, and filled, at the
                     depth of the painter's water nearest to it
  water-docks-erase  the painter's water of those basins, taken away (blend mode Erase) from the layers below, so that the layer above stands as their water
  heightmap-docks    the quay's ground, level at the height of the bank a little inland, and blending into the land beyond, so that the quay is a plateau
                     and the water lies at its foot
  quay               the quay: 12 m of it along each basin's edge is a street's ground (opaque), and the ground from there to the dock road is trodden
                     cinders (half opaque), where the painter paints no road
  roads-docks-clear  the dead-end streets of the windows that the config's `clear_roads` gives (world boxes), which the painter's streets there are cleared of (Erase): the
                     grid of cul-de-sacs that stands where a dock's quay was, so that the docks may stand there
  roads-docks        the dock road, a pixel of red wide, `--offset` metres from the dock water, which meets the streets where it crosses them

    quayfu.py MAP.xcf --config london-docks.json --span 18000 [--offset 40] [--basin 25] [--quay 12] [--preview DIR]
"""
import argparse
import math
import os
import sys
import tempfile

import numpy as np

import docksfu

LAYERS = ("water-docks", "water-docks-erase", "heightmap-docks", "quay", "roads-docks", "roads-docks-clear")
DOCK_ROAD = "roads-docks"


def basins(klass, labels, thames, metres, radius):
  """The labels of the class water that are basins: not the Thames, and with a circle of `radius` metres inscribed in them."""
  from scipy import ndimage
  wide = ndimage.distance_transform_edt(klass) * metres
  out = []
  for k in np.unique(labels[klass]):
    if k != thames and wide[labels == k].max() >= radius:
      out.append(int(k))
  return out


def straight(mask, epsilon=1.2, tilt=3.5):
  """`mask`, a body of water, as a polygon filled: its outline simplified to runs of `epsilon` pixels' tolerance, each of the runs within `tilt` degrees of level or plumb
  made so, and filled, as a boolean mask of the same shape."""
  import cv2
  found, tree = cv2.findContours(mask.astype(np.uint8), cv2.RETR_CCOMP, cv2.CHAIN_APPROX_NONE)
  scale = 4
  canvas = np.zeros((mask.shape[0] * scale, mask.shape[1] * scale), np.uint8)
  order = sorted(range(len(found)), key=lambda i: 0 if tree[0][i][3] < 0 else 1)  # outlines first, then the islands' holes
  for i in order:
    poly = cv2.approxPolyDP(found[i], epsilon, True)[:, 0, :].astype(np.float64)
    n = len(poly)
    if n >= 4:
      tx, ty = [[] for _ in range(n)], [[] for _ in range(n)]
      for k in range(n):
        a, b = poly[k], poly[(k + 1) % n]
        dx, dy = b[0] - a[0], b[1] - a[1]
        angle = math.degrees(math.atan2(abs(dy), abs(dx)))
        if angle <= tilt:  # level
          for j in (k, (k + 1) % n):
            ty[j].append((a[1] + b[1]) / 2)
        elif angle >= 90 - tilt:  # plumb
          for j in (k, (k + 1) % n):
            tx[j].append((a[0] + b[0]) / 2)
      for j in range(n):
        if tx[j]:
          poly[j, 0] = np.mean(tx[j])
        if ty[j]:
          poly[j, 1] = np.mean(ty[j])
    pts = np.round((poly + 0.5) * scale).astype(np.int32)
    cv2.fillPoly(canvas, [pts], 255 if tree[0][i][3] < 0 else 0)
  coverage = canvas.reshape(mask.shape[0], scale, mask.shape[1], scale).mean(axis=(1, 3)) / 255.0
  return coverage >= 0.45


def culdesacs(roads, span, boxes, prune):
  """The pixels of the painter's streets that are dead ends of at most `prune` pixels, in the world boxes `boxes` (x0, y0, x1, y1): the middle lines of the streets are pruned
  of their tips, that many times, as far as a junction, and what goes is the streets' pixels within a pixel of the pruned lines and not of the kept ones."""
  from scipy import ndimage
  from skimage.morphology import skeletonize
  height, width = roads.shape
  metres = span / (width - 1)
  inside = np.zeros(roads.shape, bool)
  for x0, y0, x1, y1 in boxes:
    c0, c1 = int((x0 + span / 2) / metres), int((x1 + span / 2) / metres) + 1
    r0, r1 = int((span / 2 - y1) / metres), int((span / 2 - y0) / metres) + 1
    inside[max(r0, 0):r1, max(c0, 0):c1] = True
  if not inside.any():
    return np.zeros(roads.shape, bool)
  skeleton = skeletonize(roads)
  kept = skeleton.copy()
  ones = np.ones((3, 3), int)
  for _ in range(prune):
    neighbours = ndimage.convolve(kept.astype(int), ones, mode="constant") - kept
    tips = kept & (neighbours <= 1) & inside
    if not tips.any():
      break
    kept &= ~tips
  gone = skeleton & ~kept
  near_gone = ndimage.binary_dilation(gone, structure=ones.astype(bool))
  near_kept = ndimage.binary_dilation(kept, structure=ones.astype(bool))
  return roads & near_gone & ~near_kept


def make(groups, span, config, offset, radius, quay_width):
  """The layers' pixels, a dict of name: (RGBA array, blend mode), from the rendered groups of the file, its water, roads and heightmap."""
  from scipy import ndimage
  water_alpha = groups["water"][..., 3].astype(np.float64) / np.iinfo(groups["water"].dtype).max
  height, width = water_alpha.shape
  terrain = np.zeros((height, width, 3), np.uint8)
  terrain[..., 2] = np.where(water_alpha > 0, 255, 0)
  metres = span / (width - 1)
  klass, labels, thames, _ = docksfu.class_water(terrain, span, config)
  distance = docksfu.dock_class(terrain, span, config)[0]
  roads = groups["roads"][..., 3].astype(np.float64) / np.iinfo(groups["roads"].dtype).max > 0.3

  wet = labels > 0
  basin = np.isin(labels, basins(klass, labels, thames, metres, radius)) & wet
  new = np.zeros_like(basin)
  for k in np.unique(labels[basin]):
    mask = labels == k
    rows, cols = np.nonzero(mask)
    r0, r1, c0, c1 = max(rows.min() - 6, 0), min(rows.max() + 7, height), max(cols.min() - 6, 0), min(cols.max() + 7, width)
    new[r0:r1, c0:c1] |= straight(mask[r0:r1, c0:c1])
  new &= ~((wet & ~basin))  # the Thames and the channels keep their own pixels

  # the depth of the painter's water nearest to each pixel of the new
  depth = np.zeros((height, width))
  _, near = ndimage.distance_transform_edt(~basin, return_indices=True)
  depth = np.where(basin, water_alpha, water_alpha[near[0], near[1]])
  depth = np.maximum(depth, 1.0 / 255.0)
  fill = np.zeros((height, width, 4), np.uint8)
  fill[new] = (0, 0, 255, 0)
  fill[..., 3] = np.where(new, np.round(depth * 255), 0).astype(np.uint8)
  erase = np.zeros((height, width, 4), np.uint8)
  erase[basin] = (0, 0, 0, 255)

  # the quay: land within `quay_width` of the new water, and the cinders from there to the dock road
  away = ndimage.distance_transform_edt(~new) * metres
  other = wet & ~basin
  strip = (away <= quay_width) & ~new & ~other
  cinders = (distance <= offset) & (away > quay_width) & ~new & ~other & ~roads & (distance < 1e5)
  quay = np.zeros((height, width, 4), np.uint8)
  quay[..., :3] = 128
  quay[..., 3] = np.where(strip, 255, np.where(cinders, 128, 0)).astype(np.uint8)

  # the quay's level: the ground as the painter left it a little inland, and a blend into the rest
  gray = groups["heightmap"][..., :3].astype(np.float64).mean(axis=-1) * groups["heightmap"][..., 3].astype(np.float64)
  top = np.iinfo(groups["heightmap"].dtype).max
  gray = gray / (top * top)
  ring = (away > quay_width + 4) & (away <= quay_width + 16) & ~new & ~wet
  level = gray
  if ring.any():
    _, inland = ndimage.distance_transform_edt(~ring, return_indices=True)
    level = gray[inland[0], inland[1]]
  level = ndimage.uniform_filter(level, 5)
  level = np.clip(level, gray - 1.5 / 200.0, gray + 1.5 / 200.0)  # the quay is level, but no higher or lower than the land it was
  plateau = strip | (basin & ~new)  # and the painter's water that the straight outline gives back to the land
  weight = np.where(plateau, 1.0, np.clip(1.0 - (away - quay_width) / 18.0, 0.0, 1.0) * (away <= quay_width + 18.0))
  weight = np.where(new | other, 0.0, weight)
  weight = ndimage.gaussian_filter(weight, 1.0)
  near_basin = away <= quay_width + 18.0
  weight = np.where(near_basin, weight, 0.0)
  levelled = np.zeros((height, width, 4), np.uint8)
  grey8 = np.round(np.clip(level, 0, 1) * 255).astype(np.uint8)
  levelled[..., :3] = grey8[..., None]
  levelled[..., 3] = np.round(weight * 255).astype(np.uint8)

  cleared = np.zeros((height, width, 4), np.uint8)
  cul = culdesacs(roads, span, config.get("clear_roads", []), config.get("prune", 45))
  cleared[cul] = (0, 0, 0, 255)
  road = np.zeros((height, width, 4), np.uint8)
  line = (np.abs(distance - offset) <= metres * 0.6) & ~wet & (distance < 1e5)
  marks, _ = ndimage.label(line, structure=np.ones((3, 3)))
  sizes = np.bincount(marks.ravel())
  line &= (sizes[marks] >= 12) & (marks > 0)
  road[line] = (255, 0, 0, 255)
  return {"water-docks": (fill, "normal"), "water-docks-erase": (erase, "erase"), "roads-docks-clear": (cleared, "erase"), "heightmap-docks": (levelled, "normal"), "quay": (quay, "normal"),
          DOCK_ROAD: (road, "normal")}


def main(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  p.add_argument("xcf")
  p.add_argument("--config", required=True, help="the map's docks config, as docksfu.read_class reads it")
  p.add_argument("--span", type=float, required=True, help="the map's width in metres")
  p.add_argument("--offset", type=float, default=40.0, help="the dock road's distance from the water in metres (default 40)")
  p.add_argument("--basin", type=float, default=25.0, help="the inscribed radius in metres that makes a body of water a basin (default 25)")
  p.add_argument("--quay", type=float, default=12.0, help="the width of the quay's paving in metres (default 12)")
  p.add_argument("--preview", metavar="DIR", help="write the layers as PNGs in this directory and do not touch the .xcf")
  a = p.parse_args(argv)
  from terrainfu import xcf
  config = docksfu.read_class(a.config)
  with tempfile.TemporaryDirectory() as work:
    stripped = os.path.join(work, "stripped.xcf")
    xcf.add_layers(a.xcf, stripped, [], directory=work, remove=list(LAYERS))
    sizes, _ = xcf.render(stripped, work, water16=True)
    groups = {g: xcf.load(work, g, sizes[g]) for g in ("water", "roads", "heightmap")}
    layers = make(groups, a.span, config, a.offset, a.basin, a.quay)
    for name, (rgba, _) in layers.items():
      print(f"quayfu: {name}: {int((rgba[..., 3] > 0).sum())} pixels", file=sys.stderr)
    if a.preview:
      from PIL import Image
      os.makedirs(a.preview, exist_ok=True)
      for name, (rgba, _) in layers.items():
        Image.fromarray(rgba).save(os.path.join(a.preview, name + ".png"))
      return 0
    order = [DOCK_ROAD, "quay", "heightmap-docks", "water-docks", "water-docks-erase"]
    xcf.add_layers(stripped, a.xcf, [(n, layers[n][0], layers[n][1]) for n in order], directory=work, remove=[])
  return 0


if __name__ == "__main__":
  sys.exit(main())
