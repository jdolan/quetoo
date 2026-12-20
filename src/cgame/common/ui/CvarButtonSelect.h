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

#include <ObjectivelyMVC/ButtonSelect.h>

/**
 * @file
 * @brief A ButtonSelect bound to a Cvar.
 */

typedef struct CvarButtonSelect CvarButtonSelect;
typedef struct CvarButtonSelectInterface CvarButtonSelectInterface;

/**
 * @brief The CvarButtonSelect type.
 * @details It selects the Option whose value is the variable's, and sets the variable to the value
 * of the Option the user selects. An Option's value is an integer, or a string where
 * `expectsStringValue` is set, in which case an Option with no value stands for its own title.
 * @extends ButtonSelect
 */
struct CvarButtonSelect {

  /**
   * @brief The superclass.
   * @private
   */
  ButtonSelect buttonSelect;

  /**
   * @brief The interface type.
   * @private
   */
  CvarButtonSelectInterface *interface[0];

  /**
   * @brief The variable.
   */
  Cvar *var;

  /**
   * @brief True if the variable takes a string value, false for an integer.
   */
  bool expectsStringValue;
};

/**
 * @brief The CvarButtonSelect interface.
 */
struct CvarButtonSelectInterface {

  /**
   * @brief The superclass interface.
   */
  ButtonSelectInterface buttonSelectInterface;

  /**
   * @fn CvarButtonSelect *CvarButtonSelect::initWithVariable(CvarButtonSelect *self, Cvar *var)
   * @brief Initializes this CvarButtonSelect with the given variable.
   * @param var The variable.
   * @return The initialized CvarButtonSelect, or `NULL` on error.
   * @memberof CvarButtonSelect
   */
  CvarButtonSelect *(*initWithVariable)(CvarButtonSelect *self, Cvar *var);
};

/**
 * @fn Class *CvarButtonSelect::_CvarButtonSelect(void)
 * @brief The CvarButtonSelect archetype.
 * @return The CvarButtonSelect Class.
 * @memberof CvarButtonSelect
 */
CGAME_EXPORT Class *_CvarButtonSelect(void);
