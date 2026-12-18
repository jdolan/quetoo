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

#include <ObjectivelyMVC/CollectionView.h>

#include "MapList.h"

/**
 * @file
 * @brief The MapListCollectionView type.
 */

typedef struct MapListCollectionView MapListCollectionView;
typedef struct MapListCollectionViewInterface MapListCollectionViewInterface;

/**
 * @brief The MapListCollectionView type.
 * @extends CollectionView
 */
struct MapListCollectionView {

  /**
   * @brief The superclass.
   * @private
   */
  CollectionView collectionView;

  /**
   * @brief The interface type.
   * @private
   */
  MapListCollectionViewInterface *interface[0];

  /**
   * @brief The discovered maps, shared with any in-flight background loader.
   */
  MapList *maps;
};

/**
 * @brief The MapListCollectionView interface.
 */
struct MapListCollectionViewInterface {

  /**
   * @brief The superclass interface.
   */
  CollectionViewInterface collectionViewInterface;

  /**
   * @fn MapListCollectionView *MapListCollectionView::initWithFrame(MapListCollectionView *self, const SDL_Rect *frame)
   * @brief Initializes this MapListCollectionView with the specified frame and style.
   * @param frame The frame.
   * @return The initialized MapListCollectionView, or `NULL` on error.
   * @memberof MapListCollectionView
   */
  MapListCollectionView *(*initWithFrame)(MapListCollectionView *self, const SDL_Rect *frame);

  /**
   * @fn PointerArray *MapListCollectionView::selectedMaps(const MapListCollectionView *self)
   * @return A PointerArray of selected MapListItemInfo pointers.
   * @memberof MapListCollectionView
   */
  PointerArray *(*selectedMaps)(const MapListCollectionView *self);
};

/**
 * @brief Reads a map's title and games from its BSP, and, if given a scenario, the scenario's title.
 * @param path The Quake path of the map's BSP.
 * @param scenario The scenario's name, or `NULL` or empty for the map as it was built.
 * @param info The info to fill.
 * @return True if the map loaded.
 */
bool Cg_LoadMapListItemInfo(const char *path, const char *scenario, MapListItemInfo *info);

/**
 * @fn Class *MapListCollectionView::_MapListCollectionView(void)
 * @brief The MapListCollectionView archetype.
 * @return The MapListCollectionView Class.
 * @memberof MapListCollectionView
 */
CGAME_EXPORT Class *_MapListCollectionView(void);

