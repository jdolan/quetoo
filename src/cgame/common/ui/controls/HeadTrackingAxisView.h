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

#include <ObjectivelyMVC/Checkbox.h>
#include <ObjectivelyMVC/Slider.h>
#include <ObjectivelyMVC/StackView.h>

#include "cg_types.h"

/**
 * @file
 * @brief A slider for the magnitude of a head tracking scalar, and a checkbox that makes it negative.
 */

typedef struct HeadTrackingAxisView HeadTrackingAxisView;
typedef struct HeadTrackingAxisViewInterface HeadTrackingAxisViewInterface;

/**
 * @brief A head tracking scalar's Slider, from 0 to 3, which shows the absolute value of its
 * variable, and an Invert Checkbox, which makes the variable negative.
 * @details Moving the slider keeps the variable's sign, and toggling Invert keeps its magnitude.
 * A variable of 0 has no sign, so the checkbox keeps what it had.
 * @extends StackView
 */
struct HeadTrackingAxisView {

  /**
   * @brief The superclass.
   */
  StackView stackView;

  /**
   * @brief The interface.
   * @protected
   */
  HeadTrackingAxisViewInterface *interface[0];

  /**
   * @brief The variable, bound by `"var"` in a layout.
   */
  Cvar *var;

  /**
   * @brief The variable's absolute value.
   */
  Slider *magnitude;

  /**
   * @brief Whether the variable is negative.
   */
  Checkbox *invert;

  /**
   * @brief True while the view reads the variable, so that its controls do not write it back.
   */
  bool refreshing;
};

/**
 * @brief The HeadTrackingAxisView interface.
 */
struct HeadTrackingAxisViewInterface {

  /**
   * @brief The superclass interface.
   */
  StackViewInterface stackViewInterface;

  /**
   * @fn HeadTrackingAxisView *HeadTrackingAxisView::initWithVariable(HeadTrackingAxisView *self, Cvar *var)
   * @brief Initializes this view with the given variable.
   * @param var The variable.
   * @return The initialized HeadTrackingAxisView, or `NULL` on error.
   * @memberof HeadTrackingAxisView
   */
  HeadTrackingAxisView *(*initWithVariable)(HeadTrackingAxisView *self, Cvar *var);
};

/**
 * @fn Class *HeadTrackingAxisView::_HeadTrackingAxisView(void)
 * @brief The HeadTrackingAxisView archetype.
 * @return The HeadTrackingAxisView Class.
 * @memberof HeadTrackingAxisView
 */
CGAME_EXPORT Class *_HeadTrackingAxisView(void);
