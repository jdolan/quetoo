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
 * @brief The view through a level bomber's bomb sight.
 */

typedef struct BombSightView BombSightView;
typedef struct BombSightViewInterface BombSightViewInterface;

/**
 * @brief The bomb sight's lens, over the view while the pilot looks through it: the dark of the sight's
 * barrel about a round field, its glass, and its cross and the lines about it, which the camera centres
 * on where a bomb released now would fall in still air (`Cg_BombSighting`). It is aces-data's
 * pics/bombsight, the middle of which is seen, as wide as the screen's shape allows, so that its field
 * is round on any screen. Drawn under the goggles, where the oil and the wounds are, which the pilot
 * looks through it with, and under the instruments, which they read as they aim.
 * @extends View
 */
struct BombSightView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  BombSightViewInterface *interface[0];

  /**
   * @brief The lens.
   */
  ImageView *lens;
};

/**
 * @brief The BombSightView interface.
 */
struct BombSightViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *BombSightView::_BombSightView(void)
 * @brief The BombSightView archetype.
 * @return The BombSightView Class.
 * @memberof BombSightView
 */
CGAME_EXPORT Class *_BombSightView(void);
