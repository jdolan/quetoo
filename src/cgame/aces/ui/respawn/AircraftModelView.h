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
#define AIRCRAFT_MODEL_VIEW_MAX_PITCH 89.f
#define AIRCRAFT_MODEL_VIEW_MIN_ZOOM .005f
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

  /**
   * @brief Called once the view's scene is made and before it is drawn, when its entities may still be changed.
   * @param view The AircraftModelView.
   */
  void (*willRender)(AircraftModelView *view);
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
   * @brief Whether the aircraft is lit as one in the open air is, by a sun and a sky of the view's own, whatever
   * level is loaded or none, and exposed and tone mapped as a level is. Else it is lit as in a studio.
   */
  bool daylight;

  /**
   * @brief The daylight: the time of day, in hours; how far the sun is turned about the aircraft from where that
   * has it, in degrees; and the strengths of the sun's light and of the sky's, each as a multiple.
   */
  float hour, sunYaw, sunlight, skylight;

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
   * @brief What the camera looks at and turns about, as an offset from the middle of the aircraft, in metres along
   * its own axes: forward, left and up. Dragging the view with the right button, or with Command held, moves it.
   */
  Vec3 focus;

  /**
   * @brief Whether the pilot is out of the aircraft, and its cockpit is shown as they see it, with the parts that
   * are drawn for them alone.
   */
  bool cockpit;

  /**
   * @brief Whether the propellers, and the rotary engines that turn with them, stand still, but as the
   * aircraft is animated.
   */
  bool still;

  /**
   * @brief Whether the aircraft is animated: its propellers and wheels turn slowly, and its control surfaces
   * move through their ranges. Once it is not, they stay where they are until the view is reset.
   */
  bool animating;

  /**
   * @brief For how long the aircraft has been animated, in milliseconds, and when the view was last drawn.
   * @private
   */
  uint32_t animated, ticks;

  /**
   * @brief The framebuffer that the scene is exposed and tone mapped into, under the world's lighting.
   */
  Framebuffer *postFramebuffer;

  /**
   * @brief The mouse button that is pressed on the view, or 0; whether its drag moves what the camera looks at,
   * rather than turns the aircraft; and how far it has dragged it, in pixels.
   * @private
   */
  uint8_t button;
  bool panning;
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
   * @fn void AircraftModelView::reset(AircraftModelView *self)
   * @brief Looks at the whole of the aircraft again, from where the view first did, with its moving parts at rest.
   * @memberof AircraftModelView
   */
  void (*reset)(AircraftModelView *self);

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
