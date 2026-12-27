/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *
 * See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#pragma once

#include "cg_aces.h"

#include "CapsView.h"
#include "MarkersView.h"

/**
 * @file
 * @brief The chart: the level's, with its places, its balloons, its artillery and its aircraft on it.
 */

typedef struct ChartView ChartView;
typedef struct ChartViewInterface ChartViewInterface;

/**
 * @brief The chart: the level's, `charts/<map>/chart.jpg`, which `terrainfu chart` draws, and on it
 * the level's places, named, its aerodromes with their teams' marks, and its balloons, its artillery,
 * each piece named beneath its icon if it has a name, and its aircraft, the player's own in white and the
 * rest in the colors of friend or foe, each aircraft turned to its heading. Its labels and its icons are
 * drawn at their own size, which its stylesheet sets, so that they read at any zoom. Other aircraft, the
 * balloons and the artillery are shown only where the server allows the markers.
 *
 * In flight, it stands at the foot of the left of the screen, above the instruments, in the chart's own
 * proportion and as tall as cg_chartSize's share of the screen, as translucent as cg_chartAlpha makes it,
 * and follows the aircraft at the range that cg_chartZoom picks. It is hidden in flight when the level
 * has no chart, or the server forbids it.
 *
 * On the spawn menu, configured in JSON as `fullscreen`, it fills its bounds, and the pointer drags it and
 * its wheel zooms it. In team play, it offers the places to spawn at, the teams' aerodromes, on the ground
 * and aloft, which the pointer chooses, and which choose the pilot's team. Where the level has
 * no chart, or the pilot is in flight and the server forbids it, it is a blank sheet, of the level's extent, on which
 * the places to spawn at stand alone.
 * @extends View
 */
struct ChartView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  ChartViewInterface *interface[0];

  /**
   * @brief True if it fills the screen and the pointer moves it, as on the spawn menu.
   */
  bool fullscreen;

  /**
   * @brief The sheet, the rectangle the chart is drawn in, which holds the chart, and the icons and
   * the labels over it; and the chart, which draws the region of the image that the sheet shows.
   */
  View *sheet;
  ImageView *chart;

  /**
   * @brief The combat air patrols, over the chart and under the icons and the labels, across the sheet.
   */
  CapsView *caps;

  /**
   * @brief What the blank sheet says where the match has turned the chart off.
   */
  Text *notice;

  /**
   * @brief The level the chart was loaded for, by its BSP's name, whether there is a chart, and the world
   * rectangle it spans, from its least x and y to its most.
   */
  char level[MAX_QPATH];
  bool loaded;
  float bounds[4];

  /**
   * @brief The world point at the middle of the sheet, the range of its height, in metres, the widest
   * range at which the chart still fills the sheet, and its scale, in points to a metre, as it was last
   * drawn; and whether the pointer is pressed on it, and how far it has moved since, in points.
   */
  float x, y, range, fill, scale;
  bool pressed;
  float moved;

  /**
   * @brief The places to spawn at, on the spawn menu, as they were last drawn, by their icons and their
   * labels, which the pointer chooses among.
   */
  const CGameSpawnPlace *spawnPlaces[MAX_AERODROMES];
  View *spawnIcons[MAX_AERODROMES];
  View *spawnLabels[MAX_AERODROMES];
  int32_t numSpawnPlaces;

  /**
   * @brief The planes of the scripted flights that the player may take over, on the spawn menu, as they were last
   * drawn, by their icons and their clients' numbers, which a press on the chart names.
   */
  View *claimIcons[CG_MAX_MARKERS];
  int32_t claimClients[CG_MAX_MARKERS];
  int32_t numClaims;

  /**
   * @brief The icons and the labels, all made at once, which are taken in order, as many as are needed,
   * each frame.
   */
  ImageView *icons[CG_MAX_MARKERS];
  Label *labels[CG_MAX_MARKERS];
  int32_t numIcons, numLabels;

  /**
   * @brief The colors of friend and foe, from the stylesheet.
   */
  CGameTeamColors teamColors;
};

/**
 * @brief The ChartView interface.
 */
struct ChartViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *ChartView::_ChartView(void)
 * @brief The ChartView archetype.
 * @return The ChartView Class.
 * @memberof ChartView
 */
CGAME_EXPORT Class *_ChartView(void);

/**
 * @brief Shows or hides the chart in flight, which the server may forbid.
 */
void Cg_Chart_f(void);

/**
 * @brief Zooms the chart in flight in, toward 2.5 km, or out, toward the whole chart, by a step.
 */
void Cg_ChartZoomIn_f(void);
void Cg_ChartZoomOut_f(void);
