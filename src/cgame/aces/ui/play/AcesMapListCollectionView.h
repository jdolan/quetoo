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

#include "MapListCollectionView.h"

/**
 * @file
 * @brief The aces map list.
 */

typedef struct AcesMapListCollectionView AcesMapListCollectionView;
typedef struct AcesMapListCollectionViewInterface AcesMapListCollectionViewInterface;

/**
 * @brief The AcesMapListCollectionView type.
 * @details Quetoo's map list, as aces's Create tab shows it: the scenarios of one map, or of every
 * map, each map's by the date that it is set in, and the map as it was built after them. The
 * selection is kept by map and scenario, as the maps load and as the map shown changes.
 * @extends MapListCollectionView
 */
struct AcesMapListCollectionView {

  /**
   * @brief The superclass.
   * @private
   */
  MapListCollectionView mapListCollectionView;

  /**
   * @brief The interface type.
   * @private
   */
  AcesMapListCollectionViewInterface *interface[0];

  /**
   * @brief The map shown, as `maps/<map>.bsp`, or empty for every map.
   */
  char map[MAX_QPATH];

  /**
   * @brief The maps and scenarios shown, in order: borrowed MapListItemInfo, which the MapList keeps.
   * @private
   */
  PointerArray *shown;

  /**
   * @brief The number of maps and scenarios that had loaded when `shown` was built.
   * @private
   */
  size_t loaded;
};

/**
 * @brief The AcesMapListCollectionView interface.
 */
struct AcesMapListCollectionViewInterface {

  /**
   * @brief The superclass interface.
   */
  MapListCollectionViewInterface mapListCollectionViewInterface;

  /**
   * @fn void AcesMapListCollectionView::setMap(AcesMapListCollectionView *self, const char *map)
   * @brief Shows the scenarios of `map` alone, or of every map.
   * @param self The AcesMapListCollectionView.
   * @param map The map, as `maps/<map>.bsp`, or `NULL` for every map.
   * @memberof AcesMapListCollectionView
   */
  void (*setMap)(AcesMapListCollectionView *self, const char *map);
};

/**
 * @fn Class *AcesMapListCollectionView::_AcesMapListCollectionView(void)
 * @brief The AcesMapListCollectionView archetype.
 * @return The AcesMapListCollectionView Class.
 * @memberof AcesMapListCollectionView
 */
CGAME_EXPORT Class *_AcesMapListCollectionView(void);
