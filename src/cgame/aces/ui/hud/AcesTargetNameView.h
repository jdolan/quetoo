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

#include "TargetNameView.h"

/**
 * @file
 * @brief The name of the pilot under the gunsight, in the color of friend or foe.
 */

typedef struct AcesTargetNameView AcesTargetNameView;
typedef struct AcesTargetNameViewInterface AcesTargetNameViewInterface;

/**
 * @brief The name of the pilot under the gunsight, in the color of friend or foe, as Cg_ClientColor
 * resolves the pilot, and not their team's, nor their own: a team has no color of its own in aces.
 * Without teams, every other pilot is an enemy. A free spectator sees the name in the stylesheet's
 * color. Configured in JSON as a TargetNameView.
 * @extends TargetNameView
 */
struct AcesTargetNameView {

  /**
   * @brief The superclass.
   * @private
   */
  TargetNameView targetNameView;

  /**
   * @brief The interface type.
   * @private
   */
  AcesTargetNameViewInterface *interface[0];

  /**
   * @brief The colors of friend and foe, from the stylesheet.
   */
  CGameTeamColors teamColors;
};

/**
 * @brief The AcesTargetNameView interface.
 */
struct AcesTargetNameViewInterface {

  /**
   * @brief The superclass interface.
   */
  TargetNameViewInterface targetNameViewInterface;
};

/**
 * @fn Class *AcesTargetNameView::_AcesTargetNameView(void)
 * @brief The AcesTargetNameView archetype.
 * @return The AcesTargetNameView Class.
 * @memberof AcesTargetNameView
 */
CGAME_EXPORT Class *_AcesTargetNameView(void);
