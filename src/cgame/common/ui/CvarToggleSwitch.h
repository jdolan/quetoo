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

#include <ObjectivelyMVC/ToggleSwitch.h>

/**
 * @brief The default `CheckboxDelegate` callback for `CvarToggleSwitch`.
 * @details Call this from custom `CheckboxDelegate` callbacks to preserve `CvarToggleSwitch` functionality.
 */
CGAME_EXPORT void cvarToggleSwitchDidToggle(Checkbox *checkbox);

/**
 * @file
 * @brief A ToggleSwitch bound to a Cvar, which it sets to 1 while it is on and 0 while it is off.
 */

typedef struct CvarToggleSwitch CvarToggleSwitch;
typedef struct CvarToggleSwitchInterface CvarToggleSwitchInterface;

/**
 * @brief The CvarToggleSwitch type.
 * @extends ToggleSwitch
 */
struct CvarToggleSwitch {

  /**
   * @brief The superclass.
   * @private
   */
  ToggleSwitch toggleSwitch;

  /**
   * @brief The interface type.
   * @private
   */
  CvarToggleSwitchInterface *interface[0];

  /**
   * @brief The variable.
   */
  Cvar *var;
};

/**
 * @brief The CvarToggleSwitch interface.
 */
struct CvarToggleSwitchInterface {

  /**
   * @brief The superclass interface.
   */
  ToggleSwitchInterface toggleSwitchInterface;

  /**
   * @fn CvarToggleSwitch *CvarToggleSwitch::initWithVariable(CvarToggleSwitch *self, Cvar *var)
   * @brief Initializes this CvarToggleSwitch with the given variable.
   * @param var The variable.
   * @return The initialized CvarToggleSwitch, or `NULL` on error.
   * @memberof CvarToggleSwitch
   */
  CvarToggleSwitch *(*initWithVariable)(CvarToggleSwitch *self, Cvar *var);
};

/**
 * @fn Class *CvarToggleSwitch::_CvarToggleSwitch(void)
 * @brief The CvarToggleSwitch archetype.
 * @return The CvarToggleSwitch Class.
 * @memberof CvarToggleSwitch
 */
CGAME_EXPORT Class *_CvarToggleSwitch(void);
