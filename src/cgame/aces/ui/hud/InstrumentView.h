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

#include "CounterView.h"

/**
 * @file
 * @brief A captioned reading of the aircraft in view.
 */

/**
 * @brief The readings an InstrumentView shows.
 */
typedef enum {
  INSTRUMENT_AIRSPEED,
  INSTRUMENT_HEADING,
  INSTRUMENT_ALTITUDE,
  INSTRUMENT_BULLETS,
  INSTRUMENT_BOMBS,
  INSTRUMENT_FUEL,
  INSTRUMENT_RPM,
  INSTRUMENT_TEMPERATURE,
  INSTRUMENT_SCORE,
} Instrument;

typedef struct InstrumentView InstrumentView;
typedef struct InstrumentViewInterface InstrumentViewInterface;

/**
 * @brief A captioned reading of the aircraft in view: its airspeed, its heading, its altitude, or
 * what it has left to fire. Configured in JSON by `caption` and `instrument`.
 * @extends CounterView
 */
struct InstrumentView {

  /**
   * @brief The superclass.
   * @private
   */
  CounterView counterView;

  /**
   * @brief The interface type.
   * @private
   */
  InstrumentViewInterface *interface[0];

  /**
   * @brief The reading shown, by `instrument`.
   */
  Instrument instrument;
};

/**
 * @brief The InstrumentView interface.
 */
struct InstrumentViewInterface {

  /**
   * @brief The superclass interface.
   */
  CounterViewInterface counterViewInterface;
};

/**
 * @fn Class *InstrumentView::_InstrumentView(void)
 * @brief The InstrumentView archetype.
 * @return The InstrumentView Class.
 * @memberof InstrumentView
 */
CGAME_EXPORT Class *_InstrumentView(void);

/**
 * @return True if the HUD has an aircraft's instruments to read: the player's own, or those of the
 * player they chase. A free spectator has none.
 */
bool Cg_HasInstruments(const PlayerState *ps);
