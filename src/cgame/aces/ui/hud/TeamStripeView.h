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

/**
 * @file
 * @brief A stripe along the foot of a team's score card, in the color of friend or foe.
 */

typedef struct TeamStripeView TeamStripeView;
typedef struct TeamStripeViewInterface TeamStripeViewInterface;

/**
 * @brief A stripe along the foot of a team's score card, in the friendly color for the player's own
 * team and the enemy's for the other, as Cg_TeamColor resolves it. Its size and its place are the
 * stylesheet's. Configured in JSON by `team`, from 1, or 0, the default, for the team of the player in
 * view. Hidden when that team does not play, or for a spectator, who flies for neither.
 * @extends View
 */
struct TeamStripeView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  TeamStripeViewInterface *interface[0];

  /**
   * @brief The team, from 1, or 0 for the team of the player in view.
   */
  int32_t team;

  /**
   * @brief The colors of friend and foe, from the stylesheet, and the stripe's.
   */
  CGameTeamColors teamColors;
  SDL_Color color;
};

/**
 * @brief The TeamStripeView interface.
 */
struct TeamStripeViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *TeamStripeView::_TeamStripeView(void)
 * @brief The TeamStripeView archetype.
 * @return The TeamStripeView Class.
 * @memberof TeamStripeView
 */
CGAME_EXPORT Class *_TeamStripeView(void);
