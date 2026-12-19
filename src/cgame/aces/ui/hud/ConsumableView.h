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

#include "GaugeView.h"
#include "InstrumentView.h"

/**
 * @file
 * @brief A card of what the aircraft in view has left to fire, to drop or to burn.
 */

typedef struct ConsumableView ConsumableView;
typedef struct ConsumableViewInterface ConsumableViewInterface;

/**
 * @brief A card of what the aircraft in view has left to fire, to drop or to burn: its bullets, its
 * bombs or its fuel. Configured in JSON as an InstrumentView, and by `gauge`, which adds a bar of how
 * much of the aircraft's full load is left. While it holds none, as an aircraft that carries no bombs
 * does, the card is classed `empty`, and the stylesheet dims it.
 * @extends InstrumentView
 */
struct ConsumableView {

  /**
   * @brief The superclass.
   * @private
   */
  InstrumentView instrumentView;

  /**
   * @brief The interface type.
   * @private
   */
  ConsumableViewInterface *interface[0];

  /**
   * @brief The bar of how much is left, or NULL for a consumable that is only counted.
   */
  GaugeView *gauge;
};

/**
 * @brief The ConsumableView interface.
 */
struct ConsumableViewInterface {

  /**
   * @brief The superclass interface.
   */
  InstrumentViewInterface instrumentViewInterface;
};

/**
 * @fn Class *ConsumableView::_ConsumableView(void)
 * @brief The ConsumableView archetype.
 * @return The ConsumableView Class.
 * @memberof ConsumableView
 */
CGAME_EXPORT Class *_ConsumableView(void);
