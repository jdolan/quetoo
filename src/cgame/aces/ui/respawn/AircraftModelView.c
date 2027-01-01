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
#include "bg_flight.h"
#include "cg_aces.h"

#include "AircraftModelView.h"

#define _Class _AircraftModelView

/**
 * @brief The camera's pitch above the aircraft, and its half angle of view, in degrees.
 */
#define PREVIEW_PITCH 14.f
#define PREVIEW_FOV 12.f

/**
 * @brief The preview's ambient light, as a map's worldspawn ambient.
 */
#define PREVIEW_AMBIENT .08f

/**
 * @brief The preview's daylight: the ambient light and the strength of the sun that the maps have, so that an
 * aircraft looks as it does in the world.
 */
#define PREVIEW_DAYLIGHT_AMBIENT .05f
#define PREVIEW_DAYLIGHT_SUN 1.f

/**
 * @brief The hour that the preview's daylight begins at: a morning's, when the sun lights an aircraft's side.
 */
#define PREVIEW_HOUR 10.f

/**
 * @brief How fast the aircraft and its propellers turn, in degrees per millisecond.
 */
#define PREVIEW_TURN .025f
#define PREVIEW_PROPELLER .5f    // under 10 degrees a frame at 60, so that no rotary seems to run backward

/**
 * @brief How fast the propellers and wheels of an aircraft that is animated turn, in degrees per millisecond, and
 * how long each control takes through its range and back, in milliseconds. The controls' differ, so that a part
 * that moves with the wrong one shows.
 */
#define PREVIEW_ANIMATE_TURN .045f
#define PREVIEW_ANIMATE_ELEVATOR 5000.f
#define PREVIEW_ANIMATE_AILERON 6000.f
#define PREVIEW_ANIMATE_RUDDER 7000.f

/**
 * @brief How far a drag of a pixel turns the aircraft and pitches the camera, in degrees.
 */
#define PREVIEW_DRAG_YAW .4f
#define PREVIEW_DRAG_PITCH .3f

/**
 * @brief How far a press may drag, in pixels, and still be a click.
 */
#define PREVIEW_CLICK_DRAG 4.f

/**
 * @brief The share of its distance that a step of the mouse wheel brings the camera in.
 */
#define PREVIEW_ZOOM_STEP .85f

/**
 * @brief The near clipping plane, as a share of the camera's distance, where that is nearer than a view's own.
 */
#define PREVIEW_NEAR .1f

/**
 * @brief Drops the framebuffer that the scene is tone mapped into.
 */
static void releasePostFramebuffer(AircraftModelView *self) {

  if (self->postFramebuffer) {
    Cg_ReleasePreviewFramebuffer(&self->postFramebuffer, self->modelView);
  }
}

/**
 * @brief Makes the framebuffer that the scene is tone mapped into, at the size of the scene's. It has
 * no depth attachment, so it has one sample, as the full-screen pass that draws it does.
 */
static void resizePostFramebuffer(AircraftModelView *self, SDL_Size size) {

  Framebuffer *made = cgi.ResizeFramebuffer(self->postFramebuffer, &(GPU_FramebufferCreateInfo) {
    .size = size,
    .colorAttachments = {
      { .format = R_VIEW_COLOR_FORMAT },
    },
    .numColorTargets = 1,
  });

  // the picture of the framebuffer that it replaces goes with it
  if (made != self->postFramebuffer) {
    self->modelView->texture = release(self->modelView->texture);
    self->postFramebuffer = made;
  }
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AircraftModelView *this = (AircraftModelView *) self;

  releasePostFramebuffer(this);
  Cg_ReleasePreviewFramebuffer(&this->framebuffer, this->modelView);

  release(this->modelView);

  super(Object, self, dealloc);
}

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((AircraftModelView *) self, initWithFrame, NULL);
}

/**
 * @see View::render(View *, Renderer *)
 */
static void render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  AircraftModelView *this = (AircraftModelView *) self;

  // the model is fetched each frame, because the level's media are reaped when it changes
  const RenderModel *model = Cg_LoadAircraftModel(this->aircraft);
  const SDL_Rect viewport = $(self, viewport);

  if (!model || viewport.w <= 0 || viewport.h <= 0) {
    this->modelView->texture = release(this->modelView->texture);
    return;
  }

  const SDL_Size size = MakeSize(viewport.w, viewport.h);

  Cg_ResizePreviewFramebuffer(&this->framebuffer, this->modelView, size);

  if (this->daylight) {
    resizePostFramebuffer(this, size);
  } else {
    releasePostFramebuffer(this);
  }

  RenderView *scene = &this->scene;

  cgi.InitView(scene);

  scene->type = VIEW_PLAYER_MODEL;
  scene->ticks = cgi.client->ticks;
  scene->viewport = MakeVec4i(viewport.x, viewport.y, viewport.w, viewport.h);
  scene->framebuffer = this->framebuffer;

  if (this->daylight) {
    const CGameDaylight daylight = Cg_ClearDaylight(this->hour);

    scene->flags = VIEW_FLAG_OPEN_SKY;
    scene->postFramebuffer = this->postFramebuffer;
    scene->ambient = Vec3_Scale(daylight.ambient, PREVIEW_DAYLIGHT_AMBIENT * this->skylight);

    const float yaw = Radians(this->sunYaw), c = cosf(yaw), s = sinf(yaw);
    const Vec3 toSun = MakeVec3(daylight.direction.x * c - daylight.direction.y * s,
                                daylight.direction.x * s + daylight.direction.y * c, daylight.direction.z);

    scene->skyTint = daylight.sky;
    scene->sunGlow = daylight.glow;
    scene->sunDirection = toSun;

    // it casts the aircraft's own shadows upon it
    cgi.AddLight(scene, &(const RenderLight) {
      .flags = R_LIGHT_DIRECTIONAL,
      .direction = Vec3_Negate(toSun),
      .color = Vec3_Multiply(MakeVec3(1.f, .95f, .85f), daylight.color),
      .intensity = daylight.intensity * PREVIEW_DAYLIGHT_SUN * this->sunlight,
    });
  } else {
    scene->flags = VIEW_FLAG_NONE;
    scene->postFramebuffer = NULL;
    // the shaders amplify ambient by the sky, (2 + sky)^2, so a map's is small: cappy's is 0.05. A
    // full ambient washed the aircraft out; this is a map's, a little brighter for the absent world's
    // bounce, and the preview's lights shape it
    scene->ambient = Vec3_Scale(Vec3_One(), PREVIEW_AMBIENT);
  }

  // fov.y is the half angle, and fov.x the same at the viewport's aspect
  const float tanY = tanf(Radians(PREVIEW_FOV));
  const float tanX = tanY * viewport.w / (float) viewport.h;

  scene->fov.y = PREVIEW_FOV;
  scene->fov.x = Degrees(atanf(tanX));

  // the aircraft turns about the middle of its bounds, or what the view was dragged to, which is where
  // the camera looks, and the camera stands as far back as its widest reach asks, so that a biplane and
  // a bomber both fill the view
  const Box3 bounds = Cg_AircraftPreviewBounds(this->aircraft);
  const Vec3 center = Vec3_Add(Box3_Center(bounds), this->focus);
  const Vec3 half = Vec3_Scale(Box3_Size(bounds), .5f);

  const float pitchCos = cosf(Radians(this->pitch));
  const float pitchSin = sinf(Radians(this->pitch));

  const float reach = sqrtf(half.x * half.x + half.y * half.y);
  const float height = half.z * pitchCos + reach * fabsf(pitchSin);

  const float distance = (Maxf(reach / tanX, height / tanY) + reach * .5f) * this->zoom;

  scene->nearDistance = Minf(NEAR_DIST, distance * PREVIEW_NEAR);

  scene->origin = MakeVec3(distance * pitchCos, 0.f, distance * pitchSin);
  scene->angles = Vec3_Euler(Vec3_Negate(scene->origin));

  Vec3_Vectors(scene->angles, &scene->forward, &scene->right, &scene->up);

  if (this->turning) {
    this->yaw = fmodf(cgi.client->ticks * PREVIEW_TURN, 360.f);
  }

  const Vec3 angles = MakeVec3(0.f, this->yaw, 0.f);

  // a point of the model is its origin, along x toward the nose, y toward the left wing, and z up
  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  Vec3 origin = Vec3_Scale(forward, -center.x);
  origin = Vec3_Fmaf(origin, center.y, right);
  origin = Vec3_Fmaf(origin, -center.z, up);

  if (this->animating) {
    this->animated += cgi.client->ticks - this->ticks;
  }
  this->ticks = cgi.client->ticks;

  const float turn = fmodf(this->animated * PREVIEW_ANIMATE_TURN, 360.f);

  const float deflections[CG_NUM_DEFLECTIONS] = {
    [CG_DEFLECTION_ELEVATOR] = sinf(2.f * (float) M_PI * this->animated / PREVIEW_ANIMATE_ELEVATOR),
    [CG_DEFLECTION_AILERON] = sinf(2.f * (float) M_PI * this->animated / PREVIEW_ANIMATE_AILERON),
    [CG_DEFLECTION_RUDDER] = sinf(2.f * (float) M_PI * this->animated / PREVIEW_ANIMATE_RUDDER),
  };

  Cg_AddAircraftPreview(scene, this->aircraft, this->livery, this->cockpit, origin, angles,
                        this->still ? turn : fmodf(cgi.client->ticks * PREVIEW_PROPELLER, 360.f), turn, deflections);

  if (!this->daylight) {

    // the sun, as cappy's `light_sun` shines, high to the right and in front. It casts no shadow
    // here: the key light below casts the studio's
    cgi.AddLight(scene, &(const RenderLight) {
      .flags = R_LIGHT_DIRECTIONAL | R_LIGHT_NO_SHADOW,
      .direction = Vec3_Normalize(MakeVec3(-.5f, -.7f, -.8f)),
      .color = MakeVec3(1.f, .95f, .85f),
      .intensity = 1.f,
    });

    // a soft key light where the sun is, which alone casts shadows, so that the wings shade the
    // fuselage; a cool fill from low on the left, to open the shadows; and a rim from behind, to lift
    // the wings' edges from the background
    const RenderLight lights[] = {
      {
        .origin = MakeVec3(distance * .5f, distance * .7f, distance * .8f),
        .color = MakeVec3(1.f, .95f, .85f),
        .radius = distance * 3.f,
        .intensity = .33f,
      },
      {
        .origin = MakeVec3(distance * .6f, -distance * .9f, distance * .2f),
        .color = MakeVec3(.75f, .85f, 1.f),
        .radius = distance * 3.f,
        .intensity = .5f,
        .flags = R_LIGHT_NO_SHADOW,
      },
      {
        .origin = MakeVec3(-distance * .9f, distance * .2f, distance * .6f),
        .color = MakeVec3(1.f, 1.f, 1.f),
        .radius = distance * 3.f,
        .intensity = .33f,
        .flags = R_LIGHT_NO_SHADOW,
      },
    };

    for (size_t i = 0; i < lengthof(lights); i++) {
      RenderLight light = lights[i];
      light.bounds = Box3_FromCenterRadius(light.origin, light.radius);
      cgi.AddLight(scene, &light);
    }
  }

  if (this->delegate.willRender) {
    this->delegate.willRender(this);
  }

  cgi.DrawPlayerModelView(scene);

  Cg_PresentPreview(this->daylight ? this->postFramebuffer : this->framebuffer, this->modelView);
}

/**
 * @brief Moves what the camera looks at by a drag of so many points, so that what is under the cursor follows it,
 * and no farther than the aircraft reaches.
 */
static void pan(AircraftModelView *self, float x, float y) {

  const RenderView *scene = &self->scene;
  const Box3 bounds = Cg_AircraftPreviewBounds(self->aircraft);

  const float scale = 2.f * Vec3_Length(scene->origin) * tanf(Radians(PREVIEW_FOV)) / Maxf(((View *) self)->frame.h, 1.f);

  const Vec3 move = Vec3_Fmaf(Vec3_Scale(scene->right, -x * scale), y * scale, scene->up);

  Vec3 forward, right, up;
  Vec3_Vectors(MakeVec3(0.f, self->yaw, 0.f), &forward, &right, &up);

  const Vec3 center = Box3_Center(bounds);
  const Vec3 to = Vec3_Add(Vec3_Add(center, self->focus),
                           MakeVec3(Vec3_Dot(move, forward), -Vec3_Dot(move, right), Vec3_Dot(move, up)));

  self->focus = Vec3_Subtract(Box3_ClampPoint(bounds, to), center);
}

/**
 * @see View::respondToEvent(View *, const SDL_Event *)
 * @details A drag turns the aircraft and pitches the camera about it, and stops it turning of itself; one with the
 * right button, or with Command held, moves what the camera looks at; the mouse wheel brings the camera in and
 * out; and a press that does not drag is a click.
 */
static bool respondToEvent(View *self, const SDL_Event *event) {

  AircraftModelView *this = (AircraftModelView *) self;

  switch (event->type) {
    case SDL_EVENT_MOUSE_BUTTON_DOWN:
      if (!this->button && (event->button.button == SDL_BUTTON_LEFT || event->button.button == SDL_BUTTON_RIGHT) &&
          $(self, didReceiveEvent, event)) {
        this->button = event->button.button;
        this->panning = this->button == SDL_BUTTON_RIGHT || (SDL_GetModState() & SDL_KMOD_GUI);
        this->dragged = 0.f;
        return true;
      }
      break;

    case SDL_EVENT_MOUSE_MOTION:
      if (this->button) {
        this->dragged += fabsf(event->motion.xrel) + fabsf(event->motion.yrel);
        if (this->dragged > PREVIEW_CLICK_DRAG && this->panning) {
          this->turning = false;
          pan(this, event->motion.xrel, event->motion.yrel);
        } else if (this->dragged > PREVIEW_CLICK_DRAG) {
          this->turning = false;
          this->yaw = fmodf(this->yaw + event->motion.xrel * PREVIEW_DRAG_YAW, 360.f);
          this->pitch = Clampf(this->pitch + event->motion.yrel * PREVIEW_DRAG_PITCH, -AIRCRAFT_MODEL_VIEW_MAX_PITCH, AIRCRAFT_MODEL_VIEW_MAX_PITCH);
        }
        return true;
      }
      break;

    case SDL_EVENT_MOUSE_BUTTON_UP:
      if (this->button && event->button.button == this->button) {
        this->button = 0;
        if (this->dragged <= PREVIEW_CLICK_DRAG && !this->panning && this->delegate.didClick) {
          this->delegate.didClick(this);
        }
        return true;
      }
      break;

    case SDL_EVENT_MOUSE_WHEEL:
      if ($(self, didReceiveEvent, event)) {
        this->zoom = Clampf(this->zoom * powf(PREVIEW_ZOOM_STEP, event->wheel.y), AIRCRAFT_MODEL_VIEW_MIN_ZOOM, AIRCRAFT_MODEL_VIEW_MAX_ZOOM);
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

  AircraftModelView *this = (AircraftModelView *) self;

  releasePostFramebuffer(this);
  Cg_ReleasePreviewFramebuffer(&this->framebuffer, this->modelView);
}

#pragma mark - AircraftModelView

/**
 * @fn AircraftModelView *AircraftModelView::initWithFrame(AircraftModelView *self, const SDL_Rect *frame)
 * @memberof AircraftModelView
 */
static AircraftModelView *initWithFrame(AircraftModelView *self, const SDL_Rect *frame) {

  self = (AircraftModelView *) super(View, self, initWithFrame, frame);
  if (self) {
    self->aircraft = -1;

    self->turning = true;
    self->hour = PREVIEW_HOUR;
    self->sunlight = self->skylight = 1.f;

    $(self, reset);

    self->modelView = $(alloc(ImageView), initWithFrame, NULL);
    assert(self->modelView);

    $((View *) self->modelView, addClassName, "modelView");
    $((View *) self, addSubview, (View *) self->modelView);
  }

  return self;
}

/**
 * @fn void AircraftModelView::reset(AircraftModelView *self)
 * @memberof AircraftModelView
 */
static void reset(AircraftModelView *self) {

  self->focus = Vec3_Zero();
  self->pitch = PREVIEW_PITCH;
  self->zoom = 1.f;
  self->animated = 0;
}

/**
 * @fn void AircraftModelView::setAircraft(AircraftModelView *self, const char *aircraft)
 * @memberof AircraftModelView
 */
static void setAircraft(AircraftModelView *self, const char *aircraft) {

  const int32_t shown = self->aircraft;

  self->aircraft = -1;
  *self->livery = '\0';

  if (!aircraft || !*aircraft) {
    return;
  }

  const char *slash = strchr(aircraft, '/');
  const size_t length = slash ? (size_t) (slash - aircraft) : strlen(aircraft);

  if (slash) {
    Str_Copy(self->livery, slash + 1, sizeof(self->livery));
  }

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const char *name = Pm_Aircraft(i)->name;
    if (strlen(name) == length && !Str_CaseCompareN(aircraft, name, length)) {
      self->aircraft = i;

      // another aircraft's cockpit is elsewhere, but its livery's is where it was
      if (i != shown) {
        $(self, reset);
      }
      return;
    }
  }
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

  ((AircraftModelViewInterface *) clazz->interface)->initWithFrame = initWithFrame;
  ((AircraftModelViewInterface *) clazz->interface)->reset = reset;
  ((AircraftModelViewInterface *) clazz->interface)->setAircraft = setAircraft;
}

/**
 * @fn Class *AircraftModelView::_AircraftModelView(void)
 * @memberof AircraftModelView
 */
Class *_AircraftModelView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AircraftModelView",
      .superclass = _View(),
      .instanceSize = sizeof(AircraftModelView),
      .interfaceSize = sizeof(AircraftModelViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
