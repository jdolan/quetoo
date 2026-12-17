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

/**
 * @file
 * @brief The panel along the foot of the screen that the instruments sit in.
 */

typedef struct InstrumentPanelView InstrumentPanelView;
typedef struct InstrumentPanelViewInterface InstrumentPanelViewInterface;

/**
 * @brief The panel along the foot of the screen that the instruments sit in: dark, and of no team's
 * color, so that they read against any sky. Hidden while there is no aircraft to read. What it holds is the HUD's JSON, and how it looks its stylesheet.
 * @extends View
 */
struct InstrumentPanelView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  InstrumentPanelViewInterface *interface[0];
};

/**
 * @brief The InstrumentPanelView interface.
 */
struct InstrumentPanelViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *InstrumentPanelView::_InstrumentPanelView(void)
 * @brief The InstrumentPanelView archetype.
 * @return The InstrumentPanelView Class.
 * @memberof InstrumentPanelView
 */
CGAME_EXPORT Class *_InstrumentPanelView(void);
