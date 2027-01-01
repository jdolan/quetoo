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

#include "cg_local.h"

#include "AssetView.h"

#define _Class _AssetView

/**
 * @brief The camera's pitch above the asset, at first, in degrees.
 */
#define ASSET_VIEW_PITCH 14.f

/**
 * @brief How fast the asset turns, in degrees per millisecond.
 */
#define ASSET_VIEW_TURN .025f

/**
 * @brief How far a drag of a pixel turns the asset and pitches the camera, in degrees.
 */
#define ASSET_VIEW_DRAG_YAW .4f
#define ASSET_VIEW_DRAG_PITCH .3f

/**
 * @brief The share of its distance that a step of the mouse wheel brings the camera in.
 */
#define ASSET_VIEW_ZOOM_STEP .85f

/**
 * @brief Drops the framebuffers.
 */
static void releaseFramebuffers(AssetView *self) {

  if (self->postFramebuffer) {
    Cg_ReleasePreviewFramebuffer(&self->postFramebuffer, self->imageView);
  }

  Cg_ReleasePreviewFramebuffer(&self->framebuffer, self->imageView);
}

/**
 * @brief Makes the framebuffer that the scene is tone mapped into, at the size of the scene's. It has no depth attachment, so it has
 * one sample, as the full-screen pass that draws it does.
 */
static void resizePostFramebuffer(AssetView *self, SDL_Size size) {

  Framebuffer *made = cgi.ResizeFramebuffer(self->postFramebuffer, &(GPU_FramebufferCreateInfo) {
    .size = size,
    .colorAttachments = {
      { .format = R_VIEW_COLOR_FORMAT },
    },
    .numColorTargets = 1,
  });

  // the picture of the framebuffer that it replaces goes with it
  if (made != self->postFramebuffer) {
    self->imageView->texture = release(self->imageView->texture);
    self->postFramebuffer = made;
  }
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AssetView *this = (AssetView *) self;

  releaseFramebuffers(this);

  release(this->imageView);

  super(Object, self, dealloc);
}

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((AssetView *) self, initWithFrame, NULL);
}

/**
 * @see View::render(View *, Renderer *)
 */
static void render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  AssetView *this = (AssetView *) self;

  if (this->delegate.willDraw) {
    this->delegate.willDraw(this);
  }

  const SDL_Rect viewport = $(self, viewport);

  if (!*this->name || viewport.w <= 0 || viewport.h <= 0) {
    this->imageView->texture = release(this->imageView->texture);
    return;
  }

  const SDL_Size size = MakeSize(viewport.w, viewport.h);

  Cg_ResizePreviewFramebuffer(&this->framebuffer, this->imageView, size);

  if (this->tonemap) {
    resizePostFramebuffer(this, size);
  } else if (this->postFramebuffer) {
    Cg_ReleasePreviewFramebuffer(&this->postFramebuffer, this->imageView);
  }

  RenderView *scene = &this->scene;

  cgi.InitView(scene);

  scene->ticks = this->still ? 0 : cgi.client->ticks;
  scene->viewport = MakeVec4i(viewport.x, viewport.y, viewport.w, viewport.h);
  scene->framebuffer = this->framebuffer;
  scene->postFramebuffer = this->postFramebuffer;

  if (this->turning) {
    this->yaw = fmodf(cgi.client->ticks * ASSET_VIEW_TURN, 360.f);
  }

  if ($(this, draw)) {
    Cg_PresentPreview(this->postFramebuffer ?: this->framebuffer, this->imageView);
  } else {
    this->imageView->texture = release(this->imageView->texture);
  }
}

/**
 * @see View::respondToEvent(View *, const SDL_Event *)
 * @details A drag turns the asset and pitches the camera about it, and stops it turning of itself; one with the right button, or with
 * Command held, moves what the camera looks at; and the mouse wheel brings the camera in and out.
 */
static bool respondToEvent(View *self, const SDL_Event *event) {

  AssetView *this = (AssetView *) self;

  switch (event->type) {
    case SDL_EVENT_MOUSE_BUTTON_DOWN:
      if (!this->button && (event->button.button == SDL_BUTTON_LEFT || event->button.button == SDL_BUTTON_RIGHT) &&
          $(self, didReceiveEvent, event)) {
        this->button = event->button.button;
        this->panning = this->button == SDL_BUTTON_RIGHT || (SDL_GetModState() & SDL_KMOD_GUI);
        return true;
      }
      break;

    case SDL_EVENT_MOUSE_MOTION:
      if (this->button) {
        this->turning = false;
        if (this->panning) {
          // what is under the cursor follows it
          const RenderView *scene = &this->scene;
          const float scale = 2.f * Vec3_Length(scene->origin) * tanf(Radians(scene->fov.y)) / Maxf(self->frame.h, 1.f);

          $(this, pan, Vec3_Fmaf(Vec3_Scale(scene->right, -event->motion.xrel * scale), event->motion.yrel * scale, scene->up));
        } else {
          this->yaw = fmodf(this->yaw + event->motion.xrel * ASSET_VIEW_DRAG_YAW, 360.f);
          this->pitch = Clampf(this->pitch + event->motion.yrel * ASSET_VIEW_DRAG_PITCH, -ASSET_VIEW_MAX_PITCH, ASSET_VIEW_MAX_PITCH);
        }
        return true;
      }
      break;

    case SDL_EVENT_MOUSE_BUTTON_UP:
      if (this->button && event->button.button == this->button) {
        this->button = 0;
        return true;
      }
      break;

    case SDL_EVENT_MOUSE_WHEEL:
      if ($(self, didReceiveEvent, event)) {
        this->zoom = Clampf(this->zoom * powf(ASSET_VIEW_ZOOM_STEP, event->wheel.y), ASSET_VIEW_MIN_ZOOM, ASSET_VIEW_MAX_ZOOM);
        return true;
      }
      break;

    default:
      break;
  }

  return super(View, self, respondToEvent, event);
}

/**
 * @see View::renderDeviceWillReset(View *)
 */
static void renderDeviceWillReset(View *self) {

  super(View, self, renderDeviceWillReset);

  releaseFramebuffers((AssetView *) self);
}

#pragma mark - AssetView

/**
 * @fn AssetView *AssetView::initWithFrame(AssetView *self, const SDL_Rect *frame)
 * @memberof AssetView
 */
static AssetView *initWithFrame(AssetView *self, const SDL_Rect *frame) {

  self = (AssetView *) super(View, self, initWithFrame, frame);
  if (self) {

    $(self, reset);

    self->imageView = $(alloc(ImageView), initWithFrame, NULL);
    assert(self->imageView);

    $((View *) self->imageView, addClassName, "asset");
    $((View *) self, addSubview, (View *) self->imageView);
  }

  return self;
}

/**
 * @fn bool AssetView::setAsset(AssetView *self, const char *name)
 * @memberof AssetView
 */
static bool setAsset(AssetView *self, const char *name) {

  Str_Copy(self->name, name ?: "", sizeof(self->name));
  return name != NULL;
}

/**
 * @fn void AssetView::reload(AssetView *self)
 * @memberof AssetView
 */
static void reload(AssetView *self) {

}

/**
 * @fn void AssetView::reset(AssetView *self)
 * @memberof AssetView
 */
static void reset(AssetView *self) {

  self->focus = Vec3_Zero();
  self->pitch = ASSET_VIEW_PITCH;
  self->zoom = 1.f;
}

/**
 * @fn void AssetView::look(AssetView *self, const float *values, int32_t count)
 * @memberof AssetView
 */
static void look(AssetView *self, const float *values, int32_t count) {

  if (count > 0) {
    self->turning = false;
    self->yaw = values[0];
  }

  if (count > 1) {
    self->pitch = Clampf(values[1], -ASSET_VIEW_MAX_PITCH, ASSET_VIEW_MAX_PITCH);
  }

  if (count > 2) {
    self->zoom = Clampf(values[2], ASSET_VIEW_MIN_ZOOM, ASSET_VIEW_MAX_ZOOM);
  }
}

/**
 * @fn void AssetView::pan(AssetView *self, const Vec3 move)
 * @memberof AssetView
 */
static void pan(AssetView *self, const Vec3 move) {
  self->focus = Vec3_Add(self->focus, move);
}

/**
 * @fn bool AssetView::draw(AssetView *self)
 * @memberof AssetView
 */
static bool draw(AssetView *self) {
  return false;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->render = render;
  ((ViewInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewInterface *) clazz->interface)->renderDeviceWillReset = renderDeviceWillReset;

  ((AssetViewInterface *) clazz->interface)->initWithFrame = initWithFrame;
  ((AssetViewInterface *) clazz->interface)->setAsset = setAsset;
  ((AssetViewInterface *) clazz->interface)->reload = reload;
  ((AssetViewInterface *) clazz->interface)->reset = reset;
  ((AssetViewInterface *) clazz->interface)->look = look;
  ((AssetViewInterface *) clazz->interface)->pan = pan;
  ((AssetViewInterface *) clazz->interface)->draw = draw;
}

/**
 * @fn Class *AssetView::_AssetView(void)
 * @memberof AssetView
 */
Class *_AssetView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AssetView",
      .superclass = _View(),
      .instanceSize = sizeof(AssetView),
      .interfaceSize = sizeof(AssetViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
