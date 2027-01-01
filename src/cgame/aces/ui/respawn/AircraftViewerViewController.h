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

#include "AircraftModelView.h"

/**
 * @file
 * @brief The aircraft viewer: an aircraft, filling the screen, lit as one in the open air by a sun and a sky
 * of the viewer's own, whatever level is loaded or none, which the pilot turns and looks about, in each of its
 * liveries.
 */

typedef struct AircraftViewerViewController AircraftViewerViewController;
typedef struct AircraftViewerViewControllerInterface AircraftViewerViewControllerInterface;

/**
 * @brief The AircraftViewerViewController type.
 * @details The aircraft fills the screen, and a panel at its right chooses the aircraft, its livery, the time of
 * day, and the finish of its materials. A drag turns the aircraft and pitches the camera about it; one with the
 * right button, or with Command held, moves what the camera looks at; and the mouse wheel brings the camera in
 * and out.
 * @extends ViewController
 */
struct AircraftViewerViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  AircraftViewerViewControllerInterface *interface[0];

  /**
   * @brief The aircraft.
   */
  AircraftModelView *model;

  /**
   * @brief The aircraft and livery Selects.
   */
  Select *aircraft, *livery;

  /**
   * @brief The time of day, in hours, which lights the aircraft.
   */
  Slider *time;

  /**
   * @brief The material of the models shown whose finish the Sliders set, with its tinted copies.
   */
  Select *material;

  /**
   * @brief The finish of the selected material, which is changed where it stands in memory, and written to its
   * `.mat` by the Save Button alone.
   */
  Slider *roughness, *specularity;

  /**
   * @brief The Buttons that save the materials changed; that take the pilot out of the cockpit, or seat them; that
   * move the propellers, wheels and control surfaces, or stop them where they are; that look at the whole aircraft
   * again, with those at rest; that turn it again; and that close the viewer.
   */
  Button *save, *pilot, *animate, *reset, *turn, *close;
};

/**
 * @brief The AircraftViewerViewController interface.
 */
struct AircraftViewerViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;

  /**
   * @fn void AircraftViewerViewController::setAircraft(AircraftViewerViewController *self, const char *aircraft)
   * @brief Shows the aircraft that an `aircraft` setting names, as `<aircraft>/<livery>`, in that
   * livery, or in its default if it has no such livery.
   * @memberof AircraftViewerViewController
   */
  void (*setAircraft)(AircraftViewerViewController *self, const char *aircraft);
};

/**
 * @fn Class *AircraftViewerViewController::_AircraftViewerViewController(void)
 * @brief The AircraftViewerViewController archetype.
 * @return The AircraftViewerViewController Class.
 * @memberof AircraftViewerViewController
 */
CGAME_EXPORT Class *_AircraftViewerViewController(void);
