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

#include "PlayerModelView.h"

#define _Class _PlayerModelView

/**
 * @brief The default of `Cg_PreparePlayerModelView`: a marine, 60 units tall about their origin, with a
 * rocket launcher, on a podium.
 */
static void Cg_PreparePlayerModelView_Common(PlayerModelView *view) {

  view->height = 60.f;
  view->middle = 0.f;

  view->weapon.model = cgi.LoadModel("models/weapons/rocketlauncher/tris");
  view->weapon.scale = 1.f;
  view->weapon.color = MakeVec4(1.f, 1.f, 1.f, 1.f);
  view->weapon.tag = "tag_weapon";

  view->platformBase.model = cgi.LoadModel("models/platform/base/tris");
  view->platformBase.scale = 1.f;
  view->platformBase.color = MakeVec4(1.f, 1.f, 1.f, 1.f);

  view->platformCenter.model = cgi.LoadModel("models/platform/center/tris");
  view->platformCenter.scale = 1.f;
  view->platformCenter.color = MakeVec4(1.f, 1.f, 1.f, 1.f);
}

CGamePreparePlayerModelViewHook Cg_PreparePlayerModelView = Cg_PreparePlayerModelView_Common;

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  PlayerModelView *this = (PlayerModelView *) self;

  Cg_ReleasePreviewFramebuffer(&this->framebuffer, this->modelView);

  release(this->modelView);
  release(this->iconView);

  super(Object, self, dealloc);
}

#pragma mark - View

/**
 * @brief Initializes the player model view by delegating to initWithFrame.
 */
static View *init(View *self) {
  return (View *) $((PlayerModelView *) self, initWithFrame, NULL);
}

/**
 * @see View::render(View *, Renderer *)
 */
static void render(View *self, Renderer *renderer) {

  // Note we don't call super here, we don't want typical control bevels etc.

  PlayerModelView *this = (PlayerModelView *) self;

  if (this->client.torso == NULL) {
    $(self, updateBindings, NULL);
  }

  if (this->client.torso) {
    $(this, animate);

    cgi.InitView(&this->view);

    this->view.type = VIEW_PLAYER_MODEL;
    this->view.ticks = cgi.client->ticks;
    this->view.ambient = Vec3_One();

    this->view.fov.x = 30.f / 2.f;

    const SDL_Rect viewport = $(self, viewport);
    this->view.viewport = MakeVec4i(viewport.x, viewport.y, viewport.w, viewport.h);

    const float x = viewport.w / tanf(Radians(30.f));
    const float y = atan2f(viewport.w, x);
    const float a = viewport.w / (float) viewport.h;

    this->view.fov.y = Degrees(y) * a / 2.f;

    // the camera looks at the figure's middle, from 180 units, or nearer as it zooms, as at a marine 60
    // units tall, scaled to the figure's height
    const float scale = this->height / 60.f;
    const Vec3 middle = MakeVec3(0.f, 0.f, this->middle);

    this->view.origin = Vec3_Fmaf(middle, scale, MakeVec3(180.f + (48.f * -this->zoom), 0.f, 32.f));

    this->view.angles = Vec3_Euler(Vec3_Subtract(middle, this->view.origin));

    Vec3_Vectors(this->view.angles, &this->view.forward, &this->view.right, &this->view.up);

    Cg_ResizePreviewFramebuffer(&this->framebuffer, this->modelView, MakeSize(viewport.w, viewport.h));

    this->view.framebuffer = this->framebuffer;

    if (this->platformBase.model) {
      cgi.AddEntity(&this->view, &this->platformBase);
    }
    if (this->platformCenter.model) {
      cgi.AddEntity(&this->view, &this->platformCenter);
    }

    this->torso.parent = cgi.AddEntity(&this->view, &this->legs);
    RenderEntity *torso = cgi.AddEntity(&this->view, &this->torso);

    this->head.parent = torso;
    cgi.AddEntity(&this->view, &this->head);

    if (this->weapon.model) {
      this->weapon.parent = torso;
      cgi.AddEntity(&this->view, &this->weapon);
    }

    const float lightX = sinf(this->view.ticks * .0125f);
    const float lightY = cosf(this->view.ticks * .0125f);

    RenderLight light = {
      .origin = Vec3_Fmaf(middle, scale, MakeVec3(40.f + lightX, lightY, 80.f)),
      .color = MakeVec3(1.f, .9f, .8f),
      .radius = 180.f * scale,
      .intensity = 2.6f,
    };

    light.bounds = Box3_FromCenterRadius(light.origin, light.radius);

    cgi.AddLight(&this->view, &light);

    cgi.DrawPlayerModelView(&this->view);

    Cg_PresentPreview(this->framebuffer, this->modelView);
  }
}

/**
 * @see View::renderDeviceWillReset(View *)
 */
static void renderDeviceWillReset(View *self) {

  super(View, self, renderDeviceWillReset);

  PlayerModelView *this = (PlayerModelView *) self;

  Cg_ReleasePreviewFramebuffer(&this->framebuffer, this->modelView);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {
  
  super(View, self, updateBindings, data);

  PlayerModelView *this = (PlayerModelView *) self;

  this->animation1.frame = this->animation2.frame = -1;

  memset(&this->client, 0, sizeof(this->client));

  Str_Format(this->info, sizeof(this->info), "-1\\newbie\\%s\\%s\\%s\\%s\\default",
         cg_skin->string, cg_shirt->string, cg_pants->string, cg_helmet->string);

  Cg_LoadClient(&this->client, this->info);

  this->legs.model = this->client.legs;
  this->legs.scale = 1.f;
  this->legs.color = MakeVec4(1.f, 1.f, 1.f, 1.f);
  memcpy(this->legs.skins, this->client.legsSkins, sizeof(this->legs.skins));
  this->legs.hasSkins = true;

  this->torso.model = this->client.torso;
  this->torso.scale = 1.f;
  this->torso.color = MakeVec4(1.f, 1.f, 1.f, 1.f);
  memcpy(this->torso.skins, this->client.torsoSkins, sizeof(this->torso.skins));
  this->torso.hasSkins = true;

  this->head.model = this->client.head;
  this->head.scale = 1.f;
  this->head.color = MakeVec4(1.f, 1.f, 1.f, 1.f);
  memcpy(this->head.skins, this->client.headSkins, sizeof(this->head.skins));
  this->head.hasSkins = true;

  this->torso.tag = "tag_torso";
  this->head.tag = "tag_head";

  Cg_PreparePlayerModelView(this);

  SDL_Surface *surface = cgi.LoadSurface(this->client.icon->media.name);
  $(this->iconView, setImageWithSurface, surface);
  SDL_DestroySurface(surface);
}

#pragma mark - Control

/**
 * @see Control::captureEvent(Control *, const SDL_Event *)
 */
static bool captureEvent(Control *self, const SDL_Event *event) {

  PlayerModelView *this = (PlayerModelView *) self;

  if (event->type == SDL_EVENT_MOUSE_MOTION && event->motion.state & SDL_BUTTON_LMASK) {

    if ($((View *) self, didReceiveEvent, event)) {
      this->yaw += event->motion.xrel;
      return true;
    }
  } else if (event->type == SDL_EVENT_MOUSE_WHEEL) {

    if ($((View *) self, didReceiveEvent, event)) {
      this->zoom = Clampf01(this->zoom + event->wheel.y * 0.0125f);
      return true;
    }
  }

  return super(Control, self, captureEvent, event);
}

#pragma mark - PlayerModelView

/**
 * @brief Selects the next animation for the given animation.
 */
static EntityAnimation nextAnimation(const EntityAnimation a) {

  switch (a) {
    case ANIM_TORSO_GESTURE:
      return ANIM_TORSO_STAND1;
    case ANIM_TORSO_STAND1:
      return ANIM_TORSO_DROP;
    case ANIM_TORSO_DROP:
      return ANIM_TORSO_RAISE;
    case ANIM_TORSO_RAISE:
      return ANIM_TORSO_ATTACK1;
    case ANIM_TORSO_ATTACK1:
      return ANIM_TORSO_STAND2;
    case ANIM_TORSO_STAND2:
      return ANIM_TORSO_GESTURE;

    case ANIM_LEGS_WALK:
      return ANIM_LEGS_RUN;
    case ANIM_LEGS_RUN:
      return ANIM_LEGS_IDLE;
    case ANIM_LEGS_IDLE:
#if G_WALKING
      return ANIM_LEGS_WALK;
#else
      return ANIM_LEGS_IDLE;
#endif

    default:
      assert(false);
      return ANIM_LEGS_WALK;
  }
}

/**
 * @brief Runs the animation, proceeding to the next in the sequence upon completion.
 */
static void animate_(const RenderMeshModel *model, ClientEntityAnimation *a, RenderEntity *e) {

  e->frame = e->oldFrame = 0;
  e->lerp = 1.f;
  e->backLerp = 0.f;

  const RenderMeshAnimation *anim = &model->animations[a->animation];

  const int32_t frameTime = 2000.f / anim->hz;
  const int32_t animationTime = anim->numFrames * frameTime;
  const int32_t elapsedTime = cgi.client->ticks - a->time;

  if (elapsedTime >= animationTime) {

    a->animation = nextAnimation(a->animation);
    a->time = cgi.client->ticks;

    animate_(model, a, e);
    return;
  }

  int32_t frame = elapsedTime / frameTime;
  frame = anim->firstFrame + frame;

  if (frame != a->frame) {
    if (a->frame == -1) {
      a->oldFrame = frame;
      a->frame = frame;
    } else {
      a->oldFrame = a->frame;
      a->frame = frame;
    }
  }

  a->lerp = (elapsedTime % frameTime) / (float) frameTime;
  a->fraction = elapsedTime / (float) animationTime;

  e->frame = a->frame;
  e->oldFrame = a->oldFrame;
  e->lerp = a->lerp;
  e->backLerp = 1.f - a->lerp;
}

/**
 * @fn void PlayerModelView::animate(PlayerModelView *self)
 * @memberof PlayerModelView
 */
static void animate(PlayerModelView *self) {

  const RenderMeshModel *model = self->torso.model->mesh;

  animate_(model, &self->animation1, &self->torso);
  animate_(model, &self->animation2, &self->legs);

  self->head.frame = 0;
  self->head.lerp = 1.f;

  self->weapon.frame = 0;
  self->weapon.lerp = 1.f;

  Vec4 tints[TINT_TOTAL] = {
    Vec4_Zero(),
    Vec4_Zero(),
    Vec4_Zero()
  };

  if (self->client.shirt.a) {
    tints[0] = self->client.shirt.vec4;
  }

  if (self->client.pants.a) {
    tints[1] = self->client.pants.vec4;
  }

  if (self->client.helmet.a) {
    tints[2] = self->client.helmet.vec4;
  }
  
  memcpy(self->legs.tints, tints, sizeof(tints));
  memcpy(self->torso.tints, tints, sizeof(tints));
  memcpy(self->head.tints, tints, sizeof(tints));

  self->legs.angles.y = self->yaw;
  self->platformCenter.angles.y = self->yaw;
  self->platformBase.angles.y = cgi.client->ticks * .0625f;
}

/**
 * @fn PlayerModelView *PlayerModelView::initWithFrame(PlayerModelView *self, const SDL_Rect *frame)
 *
 * @memberof PlayerModelView
 */
static PlayerModelView *initWithFrame(PlayerModelView *self, const SDL_Rect *frame) {

  self = (PlayerModelView *) super(Control, self, initWithFrame, frame);
  if (self) {
    self->animation1.animation = ANIM_TORSO_STAND1;
    self->animation2.animation = ANIM_LEGS_IDLE;

    self->modelView = $(alloc(ImageView), initWithFrame, NULL);
    assert(self->modelView);

    $((View *) self->modelView, addClassName, "modelView");
    $((View *) self, addSubview, (View *) self->modelView);

    self->iconView = $(alloc(ImageView), initWithFrame, NULL);
    assert(self->iconView);

    $((View *) self->iconView, addClassName, "iconView");
    $((View *) self, addSubview, (View *) self->iconView);
  }

  return self;
}

#pragma mark - Class lifecycle

/*-*
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->render = render;
  ((ViewInterface *) clazz->interface)->renderDeviceWillReset = renderDeviceWillReset;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;

  ((ControlInterface *) clazz->interface)->captureEvent = captureEvent;

  ((PlayerModelViewInterface *) clazz->interface)->animate = animate;
  ((PlayerModelViewInterface *) clazz->interface)->initWithFrame = initWithFrame;
}

/**
 * @fn Class *PlayerModelView::_PlayerModelView(void)
 * @memberof PlayerModelView
 */
Class *_PlayerModelView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "PlayerModelView",
      .superclass = _Control(),
      .instanceSize = sizeof(PlayerModelView),
      .interfaceSize = sizeof(PlayerModelViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
