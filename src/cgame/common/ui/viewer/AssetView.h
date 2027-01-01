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

#include <ObjectivelyMVC/ImageView.h>

/**
 * @file
 * @brief A View of an asset, which its subclasses draw, to turn and look about.
 */

typedef struct AssetView AssetView;
typedef struct AssetViewInterface AssetViewInterface;

/**
 * @brief An asset's name, without its extension, as the element of a Vector of them.
 */
typedef char AssetName[MAX_QPATH];

/**
 * @brief The most that the camera pitches, in degrees, above the asset and below it, and the nearest and farthest that it comes, as
 * shares of the distance at which the asset fills the view.
 */
#define ASSET_VIEW_MAX_PITCH 89.f
#define ASSET_VIEW_MIN_ZOOM .005f
#define ASSET_VIEW_MAX_ZOOM 4.f

/**
 * @brief The AssetView delegate.
 */
typedef struct {

  /**
   * @brief The delegate self-reference.
   */
  ident self;

  /**
   * @brief Called before each frame of the view is drawn, while the last one may still be written.
   */
  void (*willDraw)(AssetView *view);
} AssetViewDelegate;

/**
 * @brief The AssetView type.
 * @extends View
 */
struct AssetView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  AssetViewInterface *interface[0];

  /**
   * @brief The name of the asset shown, or empty.
   */
  char name[MAX_QPATH];

  /**
   * @brief The delegate.
   */
  AssetViewDelegate delegate;

  /**
   * @brief The framebuffer that the scene is drawn to.
   */
  Framebuffer *framebuffer;

  /**
   * @brief The framebuffer that the scene is exposed and tone mapped into, if it is.
   */
  Framebuffer *postFramebuffer;

  /**
   * @brief Whether the scene is exposed and tone mapped as a level is.
   */
  bool tonemap;

  /**
   * @brief The scene.
   */
  RenderView scene;

  /**
   * @brief The ImageView that shows the scene.
   */
  ImageView *imageView;

  /**
   * @brief Whether the asset turns of itself. Dragging it stops it, at the yaw it had reached.
   */
  bool turning;

  /**
   * @brief Whether the scene's time stands still, so that it is drawn the same each time.
   */
  bool still;

  /**
   * @brief The asset's yaw, and the camera's pitch above it, in degrees.
   */
  float yaw, pitch;

  /**
   * @brief The camera's distance, as a share of that at which the asset fills the view.
   */
  float zoom;

  /**
   * @brief What the camera looks at and turns about, as an offset from the asset's middle, along its own axes.
   */
  Vec3 focus;

  /**
   * @brief The mouse button that is pressed on the view, or 0, and whether its drag moves what the camera looks at, rather than turns
   * the asset.
   * @private
   */
  uint8_t button;
  bool panning;
};

/**
 * @brief The AssetView interface.
 */
struct AssetViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;

  /**
   * @fn AssetView *AssetView::initWithFrame(AssetView *self, const SDL_Rect *frame)
   * @brief Initializes this AssetView with the given frame.
   * @memberof AssetView
   */
  AssetView *(*initWithFrame)(AssetView *self, const SDL_Rect *frame);

  /**
   * @fn bool AssetView::setAsset(AssetView *self, const char *name)
   * @brief Shows the asset of the name, or nothing for `NULL`.
   * @return False if there is none.
   * @memberof AssetView
   */
  bool (*setAsset)(AssetView *self, const char *name);

  /**
   * @fn void AssetView::reload(AssetView *self)
   * @brief Reads the materials of the asset shown again.
   * @memberof AssetView
   */
  void (*reload)(AssetView *self);

  /**
   * @fn void AssetView::reset(AssetView *self)
   * @brief Looks at the whole of the asset again, from where the view first did.
   * @memberof AssetView
   */
  void (*reset)(AssetView *self);

  /**
   * @fn void AssetView::look(AssetView *self, const float *values, int32_t count)
   * @brief Looks at the asset by as many values as are given: its yaw, which stops it turning, and the camera's pitch and zoom.
   * @memberof AssetView
   */
  void (*look)(AssetView *self, const float *values, int32_t count);

  /**
   * @fn void AssetView::pan(AssetView *self, const Vec3 move)
   * @brief Moves what the camera looks at, by so far in the scene.
   * @memberof AssetView
   */
  void (*pan)(AssetView *self, const Vec3 move);

  /**
   * @fn bool AssetView::draw(AssetView *self)
   * @brief Draws the scene, whose framebuffers, viewport and time are set.
   * @return False if there is nothing to draw.
   * @memberof AssetView
   */
  bool (*draw)(AssetView *self);
};

/**
 * @fn Class *AssetView::_AssetView(void)
 * @brief The AssetView archetype.
 * @return The AssetView Class.
 * @memberof AssetView
 */
CGAME_EXPORT Class *_AssetView(void);
