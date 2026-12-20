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
#include <ObjectivelyMVC/Label.h>
#include <ObjectivelyMVC/Select.h>
#include <ObjectivelyMVC/StackView.h>

#include "cg_types.h"

/**
 * @file
 * @brief A row that binds an axis of a joystick or gamepad.
 */

typedef struct JoystickAxisView JoystickAxisView;
typedef struct JoystickAxisViewInterface JoystickAxisViewInterface;

/**
 * @brief A row that binds an axis of a joystick or gamepad: its name, its position as it moves,
 * the function it is bound to, and whether it reads the other way.
 * @extends StackView
 */
struct JoystickAxisView {

  /**
   * @brief The superclass.
   */
  StackView stackView;

  /**
   * @brief The interface.
   * @protected
   */
  JoystickAxisViewInterface *interface[0];

  /**
   * @brief The device's SDL instance, which its events name.
   */
  SDL_JoystickID id;

  /**
   * @brief True if the device is a gamepad, whose events are SDL's gamepad events.
   */
  bool gamepad;

  /**
   * @brief The axis's index, which its events name.
   */
  int32_t index;

  /**
   * @brief The name the device's axes are bound by.
   */
  char device[MAX_QPATH];

  /**
   * @brief The name the axis is bound by.
   */
  char axis[MAX_QPATH];

  /**
   * @brief The axis's name.
   */
  Label *name;

  /**
   * @brief The meter's track, along which a bar from its centre shows the axis's position.
   */
  View *meter;

  /**
   * @brief The axis's reading.
   */
  Label *reading;

  /**
   * @brief The axis's position along its travel, from -1 at one end to 1 at the other.
   */
  float position;

  /**
   * @brief The color of the meter's bar.
   */
  SDL_Color meterColor;

  /**
   * @brief The function the axis is bound to, or none.
   */
  Select *function;

  /**
   * @brief Whether the axis reads the other way.
   */
  Checkbox *invert;

  /**
   * @brief True while the axis is calibrated: moved through its whole travel, whose ends it
   * records.
   */
  bool calibrating;

  /**
   * @brief The raw readings at the ends of the axis's travel, as last calibrated, which a binding
   * made later takes; or both 0.
   */
  float min, max;
};

/**
 * @brief The JoystickAxisView interface.
 */
struct JoystickAxisViewInterface {

  /**
   * @brief The superclass interface.
   */
  StackViewInterface stackViewInterface;

  /**
   * @fn JoystickAxisView *JoystickAxisView::initWithAxis(JoystickAxisView *self, const ClientJoystickInfo *info, int32_t index)
   * @brief Initializes this view with the axis at `index` of the device that `info` describes.
   * @return The initialized JoystickAxisView, or `NULL` on error.
   * @memberof JoystickAxisView
   */
  JoystickAxisView *(*initWithAxis)(JoystickAxisView *self, const ClientJoystickInfo *info, int32_t index);

  /**
   * @fn void JoystickAxisView::beginCalibration(JoystickAxisView *self)
   * @brief Begins recording the ends of the axis's travel, as it is moved through it.
   * @memberof JoystickAxisView
   */
  void (*beginCalibration)(JoystickAxisView *self);

  /**
   * @fn void JoystickAxisView::endCalibration(JoystickAxisView *self)
   * @brief Ends recording, and calibrates the axis's binding by the ends it reached, if it was
   * moved across enough of its travel to tell.
   * @memberof JoystickAxisView
   */
  void (*endCalibration)(JoystickAxisView *self);
};

/**
 * @fn Class *JoystickAxisView::_JoystickAxisView(void)
 * @brief The JoystickAxisView archetype.
 * @return The JoystickAxisView Class.
 * @memberof JoystickAxisView
 */
CGAME_EXPORT Class *_JoystickAxisView(void);
