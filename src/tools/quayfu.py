#!/usr/bin/env python3
"""Lay a map's dock road as a layer of its layered GIMP file, for the painter to correct.

The docks (docksfu) stand on the ground within reach of the dock water. Their buildings keep a margin off every painted road, and nothing
joins them to the city's streets. This draws a side road along the class water at `--offset` metres from it, a pixel of the terrain map's
red wide, as the streets of the back are, in a layer named `roads-docks`. It is a road of its group (`terrainfu xcf` takes every layer of
`roads*` that does not end in `-aerodromes`), so the ground is painted with it and the docks and the terraces keep off it. It meets the
streets where it crosses them, and stops where the class does not reach. The layer is the painter's from then on: run again, it replaces
its own.

    quayfu.py MAP.xcf --terrain london-terrain.png --config london-docks.json --span 18000 [--offset 40] [--preview PNG]
"""
import argparse
import sys
import tempfile

import numpy as np

import docksfu

LAYER = "roads-docks"


def ring(terrain, span, config, offset, least=12):
  """The pixels of the dock road: a line a pixel wide, `offset` metres from the class water, on dry ground that the class reaches, but for the
  fragments of less than `least` pixels."""
  from scipy import ndimage
  distance = docksfu.dock_class(terrain, span, config)[0]
  metres = span / (terrain.shape[1] - 1)
  water = terrain[..., 2] > 127
  line = (np.abs(distance - offset) <= metres * 0.6) & ~water & (distance < 1e5)
  labels, _ = ndimage.label(line, structure=np.ones((3, 3)))
  sizes = np.bincount(labels.ravel())
  return line & (sizes[labels] >= least) & (labels > 0)


def main(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  p.add_argument("xcf")
  p.add_argument("--terrain", required=True, help="the terrain map that the .xcf's images make, <map>-terrain.png")
  p.add_argument("--config", required=True, help="the map's docks config, as docksfu.read_class reads it")
  p.add_argument("--span", type=float, required=True, help="the map's width in metres")
  p.add_argument("--offset", type=float, default=40.0, help="the road's distance from the water in metres (default 40)")
  p.add_argument("--preview", help="write the road as a PNG over the terrain map's and do not touch the .xcf")
  a = p.parse_args(argv)
  from PIL import Image
  terrain = np.array(Image.open(a.terrain).convert("RGB"))
  road = ring(terrain, a.span, docksfu.read_class(a.config), a.offset)
  print(f"quayfu: a road of {int(road.sum())} pixels, {int(road.sum() * (a.span / (terrain.shape[1] - 1)))} m", file=sys.stderr)
  if a.preview:
    shown = terrain.copy()
    shown[road] = (255, 255, 0)
    Image.fromarray(shown).save(a.preview)
    return 0
  from terrainfu import xcf
  rgba = np.zeros(terrain.shape[:2] + (4,), np.uint8)
  rgba[road] = (255, 0, 0, 255)
  with tempfile.TemporaryDirectory() as work:
    xcf.add_layers(a.xcf, a.xcf, [(LAYER, rgba)], directory=work, remove=[LAYER])
  return 0


if __name__ == "__main__":
  sys.exit(main())
