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
 * @brief A View that turns a preview of an aircraft, as PlayerModelView turns a player model.
 */

typedef struct AircraftModelView AircraftModelView;
typedef struct AircraftModelViewInterface AircraftModelViewInterface;

/**
 * @brief The most that the camera pitches, in degrees, above the aircraft and below it, and the nearest and
 * farthest that it comes, as shares of the distance at which the aircraft fills the view.
 */
#define AIRCRAFT_MODEL_VIEW_MAX_PITCH 85.f
#define AIRCRAFT_MODEL_VIEW_MIN_ZOOM .25f
#define AIRCRAFT_MODEL_VIEW_MAX_ZOOM 4.f

/**
 * @brief The AircraftModelView delegate.
 */
typedef struct {

  /**
   * @brief The delegate self-reference.
   */
  ident self;

  /**
   * @brief Called when the view is clicked, and not dragged.
   * @param view The AircraftModelView.
   */
  void (*didClick)(AircraftModelView *view);
} AircraftModelViewDelegate;

/**
 * @brief The AircraftModelView type.
 * @extends View
 */
struct AircraftModelView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  AircraftModelViewInterface *interface[0];

  /**
   * @brief The index of the aircraft shown, or -1 for none.
   */
  int32_t aircraft;

  /**
   * @brief The livery the aircraft wears, by its name, which is the default if the aircraft has no
   * such livery.
   */
  char livery[MAX_QPATH];

  /**
   * @brief The framebuffer to which the aircraft is rendered.
   */
  Framebuffer *framebuffer;

  /**
   * @brief The view to populate and pass to DrawPlayerModelView.
   */
  RenderView scene;

  /**
   * @brief The ImageView presenting the rendered preview.
   */
  ImageView *modelView;

  /**
   * @brief The delegate.
   */
  AircraftModelViewDelegate delegate;

  /**
   * @brief Whether the aircraft is lit as one in the open air of the world is, where a world is
   * loaded: by its sun, its sky and its ambient light, and exposed and tone mapped as the world is.
   * Else, and without a world, it is lit as in a studio, by lights of the preview's own.
   */
  bool worldLighting;

  /**
   * @brief Whether the aircraft turns of itself. Dragging it stops it, at the yaw it had reached.
   */
  bool turning;

  /**
   * @brief The aircraft's yaw, and the camera's pitch above it, in degrees: those that dragging the
   * view turns it to.
   */
  float yaw, pitch;

  /**
   * @brief The camera's distance, as a share of that at which the aircraft fills the view, which the
   * mouse wheel steps.
   */
  float zoom;

  /**
   * @brief The framebuffer that the scene is exposed and tone mapped into, under the world's lighting.
   */
  Framebuffer *postFramebuffer;

  /**
   * @brief Whether the mouse, pressed on the view, drags it, and how far it has dragged it, in pixels.
   * @private
   */
  bool dragging;
  float dragged;
};

/**
 * @brief The AircraftModelView interface.
 */
struct AircraftModelViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;

  /**
   * @fn AircraftModelView *AircraftModelView::initWithFrame(AircraftModelView *self, const SDL_Rect *frame)
   * @brief Initializes this AircraftModelView with the given frame.
   * @memberof AircraftModelView
   */
  AircraftModelView *(*initWithFrame)(AircraftModelView *self, const SDL_Rect *frame);

  /**
   * @fn void AircraftModelView::setAircraft(AircraftModelView *self, const char *aircraft)
   * @brief Shows the aircraft that an `aircraft` setting names, as `<aircraft>/<livery>`, in that
   * livery, with its crew, or nothing for none.
   * @memberof AircraftModelView
   */
  void (*setAircraft)(AircraftModelView *self, const char *aircraft);
};

/**
 * @fn Class *AircraftModelView::_AircraftModelView(void)
 * @brief The AircraftModelView archetype.
 * @return The AircraftModelView Class.
 * @memberof AircraftModelView
 */
CGAME_EXPORT Class *_AircraftModelView(void);
