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

#include "PracticeViewController.h"

/**
 * @file
 * @brief The aces Campaign ViewController.
 */

typedef struct AcesCampaignViewController AcesCampaignViewController;
typedef struct AcesCampaignViewControllerInterface AcesCampaignViewControllerInterface;

/**
 * @brief The AcesCampaignViewController type.
 * @details Quetoo's practice ladders, as aces's campaign. A ladder is a nation, and its tiers are the years
 * of the war, 1915 to 1918, each a row of its missions, which open one after another as they are won. It
 * opens on the first mission that the player has not won.
 * @extends PracticeViewController
 */
struct AcesCampaignViewController {

  /**
   * @brief The superclass.
   * @private
   */
  PracticeViewController practiceViewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesCampaignViewControllerInterface *interface[0];
};

/**
 * @brief The AcesCampaignViewController interface.
 */
struct AcesCampaignViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  PracticeViewControllerInterface practiceViewControllerInterface;
};

/**
 * @fn Class *AcesCampaignViewController::_AcesCampaignViewController(void)
 * @brief The AcesCampaignViewController archetype.
 * @return The AcesCampaignViewController Class.
 * @memberof AcesCampaignViewController
 */
CGAME_EXPORT Class *_AcesCampaignViewController(void);
