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

#include "TeamScoreView.h"
#include "TeamStripeView.h"

/**
 * @file
 * @brief A team's score on its card, for aces.
 */

typedef struct AcesTeamScoreView AcesTeamScoreView;
typedef struct AcesTeamScoreViewInterface AcesTeamScoreViewInterface;

/**
 * @brief A team's score on its card: the team's name over its score, in the stylesheet's colors, which
 * read against any sky; beneath it, the text the server gives it, which is the team's objectives where the level plays for them; and a stripe along the card's foot, friendly or the enemy's to the player in
 * view. Configured in JSON as a TeamScoreView.
 * @extends TeamScoreView
 */
struct AcesTeamScoreView {

  /**
   * @brief The superclass.
   * @private
   */
  TeamScoreView teamScoreView;

  /**
   * @brief The interface type.
   * @private
   */
  AcesTeamScoreViewInterface *interface[0];

  /**
   * @brief The text beneath the team's number, from its entry in `CS_TEAM_STATE`, as the server wrote it:
   * its objectives where the level plays for them, and hidden where it gives none.
   */
  Text *objectives;

  /**
   * @brief The stripe of friend or foe.
   */
  TeamStripeView *stripe;
};

/**
 * @brief The AcesTeamScoreView interface.
 */
struct AcesTeamScoreViewInterface {

  /**
   * @brief The superclass interface.
   */
  TeamScoreViewInterface teamScoreViewInterface;
};

/**
 * @fn Class *AcesTeamScoreView::_AcesTeamScoreView(void)
 * @brief The AcesTeamScoreView archetype.
 * @return The AcesTeamScoreView Class.
 * @memberof AcesTeamScoreView
 */
CGAME_EXPORT Class *_AcesTeamScoreView(void);
