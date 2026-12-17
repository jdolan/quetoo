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
 * @brief How fast the aircraft and its propellers turn, in degrees per millisecond.
 */
#define PREVIEW_TURN .025f
#define PREVIEW_PROPELLER .9f

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AircraftModelView *this = (AircraftModelView *) self;

  cgi.DestroyFramebuffer(this->framebuffer);
  this->framebuffer = NULL;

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
 * @brief Drops the framebuffer, and the picture of it.
 */
static void releaseFramebuffer(AircraftModelView *self) {

  self->modelView->texture = release(self->modelView->texture);

  cgi.DestroyFramebuffer(self->framebuffer);
  self->framebuffer = NULL;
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

  if (this->framebuffer && (this->framebufferSize.w != viewport.w || this->framebufferSize.h != viewport.h)) {
    releaseFramebuffer(this);
  }

  if (this->framebuffer == NULL) {
    this->framebufferSize = MakeSize(viewport.w, viewport.h);

    this->framebuffer = cgi.CreateFramebuffer(&(GPU_FramebufferCreateInfo) {
      .size = this->framebufferSize,
      .colorAttachments = {
        { .format = SDL_GPU_TEXTUREFORMAT_R11G11B10_UFLOAT, .clearColor = { .031f, .082f, .102f, 1.f } },
        { .format = SDL_GPU_TEXTUREFORMAT_R32_FLOAT, .clearColor = { DEPTH_FAR, DEPTH_FAR, DEPTH_FAR, 1.f }, .doubleBuffered = true },
      },
      .numColorTargets = 2,
      .depthAttachment = { .format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT, .clearDepth = DEPTH_FAR },
    });
  }

  RenderView *scene = &this->scene;

  cgi.InitView(scene);

  scene->type = VIEW_PLAYER_MODEL;
  scene->ticks = cgi.client->ticks;
  // the shaders amplify ambient by the sky, (2 + sky)^2, so a map's is small: cappy's is 0.05. A full
  // ambient washed the aircraft out; this is a map's, a little brighter for the absent world's bounce,
  // and the preview's lights shape it
  scene->ambient = Vec3_Scale(Vec3_One(), PREVIEW_AMBIENT);
  scene->viewport = MakeVec4i(viewport.x, viewport.y, viewport.w, viewport.h);
  scene->framebuffer = this->framebuffer;

  // fov.y is the half angle, and fov.x the same at the viewport's aspect
  const float tanY = tanf(Radians(PREVIEW_FOV));
  const float tanX = tanY * viewport.w / (float) viewport.h;

  scene->fov.y = PREVIEW_FOV;
  scene->fov.x = Degrees(atanf(tanX));

  // the aircraft turns about the middle of its bounds, which is where the camera looks, and the
  // camera stands as far back as its widest reach asks, so that a biplane and a bomber both fill
  // the view
  const Box3 bounds = Cg_AircraftPreviewBounds(this->aircraft);
  const Vec3 center = Box3_Center(bounds);
  const Vec3 half = Vec3_Scale(Box3_Size(bounds), .5f);

  const float pitchCos = cosf(Radians(PREVIEW_PITCH));
  const float pitchSin = sinf(Radians(PREVIEW_PITCH));

  const float reach = sqrtf(half.x * half.x + half.y * half.y);
  const float height = half.z * pitchCos + reach * pitchSin;

  const float distance = Maxf(reach / tanX, height / tanY) + reach * .5f;

  scene->origin = MakeVec3(distance * pitchCos, 0.f, distance * pitchSin);
  scene->angles = Vec3_Euler(Vec3_Negate(scene->origin));

  Vec3_Vectors(scene->angles, &scene->forward, &scene->right, &scene->up);

  const Vec3 angles = MakeVec3(0.f, fmodf(cgi.client->ticks * PREVIEW_TURN, 360.f), 0.f);

  // a point of the model is its origin, along x toward the nose, y toward the left wing, and z up
  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  Vec3 origin = Vec3_Scale(forward, -center.x);
  origin = Vec3_Fmaf(origin, center.y, right);
  origin = Vec3_Fmaf(origin, -center.z, up);

  Cg_AddAircraftPreview(scene, this->aircraft, this->livery, origin, angles,
                        fmodf(cgi.client->ticks * PREVIEW_PROPELLER, 360.f));

  // a soft key light, high to the right and in front, which alone casts shadows; a cool fill from low
  // on the left, to open the shadows; and a rim from behind, to lift the wings' edges from the dark
  const RenderLight lights[] = {
    {
      .origin = MakeVec3(distance * .5f, distance * .7f, distance * .8f),
      .color = MakeVec3(1.f, .93f, .85f),
      .radius = distance * 3.f,
      .intensity = .66f,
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

  cgi.DrawPlayerModelView(scene);

  Texture *texture = $(this->framebuffer, resolveColorTexture, 0);
  if (this->modelView->texture != texture) {
    this->modelView->texture = release(this->modelView->texture);
    this->modelView->texture = retain(texture);
  }
}

/**
 * @see View::renderDeviceWillReset(View *)
 */
static void renderDeviceWillReset(View *self) {

  super(View, self, renderDeviceWillReset);

  releaseFramebuffer((AircraftModelView *) self);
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

    self->modelView = $(alloc(ImageView), initWithFrame, NULL);
    assert(self->modelView);

    $((View *) self->modelView, addClassName, "modelView");
    $((View *) self, addSubview, (View *) self->modelView);
  }

  return self;
}

/**
 * @fn void AircraftModelView::setAircraft(AircraftModelView *self, const char *skin)
 * @memberof AircraftModelView
 */
static void setAircraft(AircraftModelView *self, const char *skin) {

  self->aircraft = -1;
  *self->livery = '\0';

  if (!skin || !*skin) {
    return;
  }

  const char *slash = strchr(skin, '/');
  const size_t length = slash ? (size_t) (slash - skin) : strlen(skin);

  if (slash) {
    Str_Copy(self->livery, slash + 1, sizeof(self->livery));
  }

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const char *name = Pm_Aircraft(i)->name;
    if (strlen(name) == length && !Str_CaseCompareN(skin, name, length)) {
      self->aircraft = i;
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
  ((ViewInterface *) clazz->interface)->renderDeviceWillReset = renderDeviceWillReset;

  ((AircraftModelViewInterface *) clazz->interface)->initWithFrame = initWithFrame;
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
