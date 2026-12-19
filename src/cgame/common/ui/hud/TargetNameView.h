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

#include "OverlayText.h"

/**
 * @file
 * @brief The name of the player under the crosshair, for half a second after.
 */

typedef struct TargetNameView TargetNameView;
typedef struct TargetNameViewInterface TargetNameViewInterface;

/**
 * @brief The name of the player under the crosshair, for half a second after. In team play it
 * is drawn in the team's color, in place of the colors of the player's own name.
 * @extends OverlayText
 */
struct TargetNameView {

  /**
   * @brief The superclass.
   */
  OverlayText overlayText;

  /**
   * @brief The interface type.
   * @protected
   */
  TargetNameViewInterface *interface[0];

  /**
   * @brief True while the name is drawn in a team's color, which is `tint`.
   * @private
   */
  bool tinted;
  SDL_Color tint;
};

struct TargetNameViewInterface {

  /**
   * @brief The superclass interface.
   */
  OverlayTextInterface overlayTextInterface;

  /**
   * @fn bool TargetNameView::colorForTeam(const TargetNameView *self, const CGameTeamInfo *team, SDL_Color *color)
   * @brief Resolves the color of the name of a player of the team.
   * @details The default is the team's color. A HUD MAY color it otherwise, such as by whether the
   * team is the viewer's, or return false, leaving the name's color to its stylesheet.
   * @param self The TargetNameView.
   * @param team The team.
   * @param color The name's color, set when this returns true.
   * @return True to color the name, false to leave its color to the stylesheet.
   * @memberof TargetNameView
   */
  bool (*colorForTeam)(const TargetNameView *self, const CGameTeamInfo *team, SDL_Color *color);
};

CGAME_EXPORT Class *_TargetNameView(void);
