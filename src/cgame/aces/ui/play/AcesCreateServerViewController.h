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

#include "cg_types.h"

#include <ObjectivelyMVC.h>

#include "AcesMapListCollectionView.h"
#include "AiCollectionView.h"

/**
 * @file
 * @brief The aces Create ViewController.
 */

typedef struct AcesCreateServerViewController AcesCreateServerViewController;
typedef struct AcesCreateServerViewControllerInterface AcesCreateServerViewControllerInterface;

/**
 * @brief A bot of the roster, `ai.lst`, as aces's Create tab shows it.
 */
typedef struct {

  /**
   * @brief The bot's name.
   */
  char name[MAX_QPATH];

  /**
   * @brief The title of the aircraft that the bot flies first.
   */
  char aircraft[MAX_QPATH];

  /**
   * @brief True if the bot flew for the Central Powers, else for the Entente.
   */
  bool centralPowers;
} AcesBotInfo;

/**
 * @brief The AcesCreateServerViewController type.
 * @details aces's Create tab: the server, its limits and the realism that it allows; the maps and
 * scenarios that it plays, of one map or of all; the bots, a row for each team; and the time, the
 * season and the weather, which outrank each scenario's.
 * @extends ViewController
 */
struct AcesCreateServerViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesCreateServerViewControllerInterface *interface[0];

  /**
   * @brief The number of bots.
   */
  TextView *aiCount;

  /**
   * @brief The bots of the Entente, and of the Central Powers.
   */
  AiCollectionView *entente, *centralPowers;

  /**
   * @brief The map whose scenarios the map list shows, or all.
   */
  Select *map;

  /**
   * @brief The maps that `map` offers, as `maps/<map>.bsp`, which its options' values borrow.
   */
  PointerArray *maps;

  /**
   * @brief The maps and scenarios.
   */
  AcesMapListCollectionView *mapList;

  /**
   * @brief The Create button.
   */
  Button *create;

  /**
   * @brief The bots of the roster.
   */
  AcesBotInfo *bots;

  /**
   * @brief The number of bots of the roster.
   */
  size_t numBots;
};

/**
 * @brief The AcesCreateServerViewController interface.
 */
struct AcesCreateServerViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;
};

/**
 * @fn Class *AcesCreateServerViewController::_AcesCreateServerViewController(void)
 * @brief The AcesCreateServerViewController archetype.
 * @return The AcesCreateServerViewController Class.
 * @memberof AcesCreateServerViewController
 */
CGAME_EXPORT Class *_AcesCreateServerViewController(void);
