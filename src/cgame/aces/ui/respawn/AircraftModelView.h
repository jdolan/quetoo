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
   * @brief The framebuffer to which the aircraft is rendered, and its size.
   */
  Framebuffer *framebuffer;
  SDL_Size framebufferSize;

  /**
   * @brief The view to populate and pass to DrawPlayerModelView.
   */
  RenderView scene;

  /**
   * @brief The ImageView presenting the rendered preview.
   */
  ImageView *modelView;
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
   * @fn void AircraftModelView::setAircraft(AircraftModelView *self, const char *skin)
   * @brief Shows the aircraft a skin names, as `<aircraft>/<livery>`, in that livery, or nothing for none.
   * @memberof AircraftModelView
   */
  void (*setAircraft)(AircraftModelView *self, const char *skin);
};

/**
 * @fn Class *AircraftModelView::_AircraftModelView(void)
 * @brief The AircraftModelView archetype.
 * @return The AircraftModelView Class.
 * @memberof AircraftModelView
 */
CGAME_EXPORT Class *_AircraftModelView(void);

/**
 * @brief Loads an aircraft's media on demand, and returns its model, or `NULL`. Defined in the
 * aces client game, which owns the aircraft's media.
 */
const RenderModel *Cg_LoadAircraftModel(int32_t index);

/**
 * @return The aircraft's bounds at rest, in its model's space: its airframe's, its parts', its
 * wings and tail among them, and its propellers' at their hubs. Defined in the aces client game.
 */
Box3 Cg_AircraftPreviewBounds(int32_t index);

/**
 * @brief Adds an aircraft at rest to a view, in the livery, with its propellers turned to the angle.
 */
void Cg_AddAircraftPreview(RenderView *view, int32_t index, const char *livery, const Vec3 origin, const Vec3 angles, float propeller);

/**
 * @brief Finds the liveries an aircraft has: its `default`, and then each `.skin` file in its
 * directory, by name, in order. Defined in the aces client game, which owns the aircraft's media.
 * @param names Receives the names.
 * @param max The most names that `names` holds.
 * @return The number of names, which is none for an aircraft that is not known.
 */
int32_t Cg_EnumerateLiveries(int32_t index, char (*names)[MAX_QPATH], int32_t max);
