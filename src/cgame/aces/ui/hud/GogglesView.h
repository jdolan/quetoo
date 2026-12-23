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
#include "cg_aces_goggles.h"

/**
 * @file
 * @brief What the pilot sees their flight through: the red of their wounds, and the oil that a damaged
 * engine throws onto their goggles.
 */

/**
 * @brief The layers of oil, and the paintings of each, pics/oil/<layer>-<n>, one spatter to each
 * painting, which may all be on the goggles at once.
 */
#define GOGGLES_OIL_LAYERS 3
#define GOGGLES_OIL_PAINTINGS 3
#define GOGGLES_SPATTERS (GOGGLES_OIL_LAYERS * GOGGLES_OIL_PAINTINGS)

typedef struct GogglesView GogglesView;
typedef struct GogglesViewInterface GogglesViewInterface;

/**
 * @brief What the pilot sees their flight through. Their wounds redden the edges of the view, and a
 * grievous one hazes the whole of it, as deeply as the wounds have taken the stick from them, and
 * never less while they fly: the red deepens with each wound, and lifts only as they fly again. A
 * spectator sees the wounds of the pilot they chase. And our damaged engine throws oil onto our goggles,
 * which lands in spatters, oftener and thicker the worse it is damaged, and which the wind wipes away,
 * faster the faster we fly: in the cockpit only, where the goggles are. The curves are
 * `cg_aces_goggles.h`'s, and the spatters its paintings. Governed by `cg_drawBlend` and
 * `cg_drawBlendDamage`, as `BlendView` is, and filling the HUD, as it does.
 * @extends View
 */
struct GogglesView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  GogglesViewInterface *interface[0];

  /**
   * @brief The spatters of oil, each a painting of one layer, which land at random; when
   * each landed, or 0 for none on the goggles, and how thickly; how far the view is zoomed in on its
   * painting, and where across and down it the region seen lies, as `Cg_OilRegion` takes them.
   */
  ImageView *oil[GOGGLES_SPATTERS];
  uint32_t oilTime[GOGGLES_SPATTERS];
  float oilThickness[GOGGLES_SPATTERS];
  float oilZoom[GOGGLES_SPATTERS];
  Vec2 oilPlace[GOGGLES_SPATTERS];

  /**
   * @brief When the next spatter lands, or 0 while the engine throws none.
   */
  uint32_t nextOil;

  /**
   * @brief The red haze over the whole view, and the red about its edges.
   */
  ImageView *haze, *wound;

  /**
   * @brief Whose flight is seen: our own, as -1 less our client's number, or the chased pilot's, as
   * their entity's number; the deepest wound of it, and the wound as it is drawn, which deepens to
   * it; and when it was last drawn.
   */
  int32_t seen;
  float deepest, drawn;
  uint32_t time;
};

/**
 * @brief The GogglesView interface.
 */
struct GogglesViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *GogglesView::_GogglesView(void)
 * @brief The GogglesView archetype.
 * @return The GogglesView Class.
 * @memberof GogglesView
 */
CGAME_EXPORT Class *_GogglesView(void);
