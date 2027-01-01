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

#include "ModelView.h"

#define _Class _ModelView

/**
 * @brief The player that the viewer shows, in the skin named, or the default.
 */
static CGameClientInfo player;

/**
 * @brief Adds a part of the player.
 */
static RenderEntity *Cg_PopulatePlayer_part(RenderView *scene, RenderEntity *e, const RenderModel *model, RenderMaterial **skins) {

  e->model = model;
  e->scale = 1.f;
  e->lerp = 1.f;
  e->color = Vec4_One();
  e->hasSkins = true;
  memcpy(e->skins, skins, sizeof(e->skins));

  return cgi.AddEntity(scene, e);
}

/**
 * @brief `Populate` for a player: their legs, torso and head, as they stand.
 */
static void Cg_PopulatePlayer(ModelView *view, const Vec3 origin, const Vec3 angles) {

  RenderView *scene = &view->assetView.scene;

  // the torso has the legs' animations too
  const RenderMeshAnimation *animations = player.torso->mesh->animations;

  const int32_t legsFrame = animations[ANIM_LEGS_IDLE].firstFrame;
  const int32_t torsoFrame = animations[ANIM_TORSO_STAND1].firstFrame;

  RenderEntity legs = { .origin = origin, .angles = angles, .frame = legsFrame, .oldFrame = legsFrame };
  RenderEntity torso = { .tag = "tag_torso", .frame = torsoFrame, .oldFrame = torsoFrame };
  RenderEntity head = { .tag = "tag_head" };

  torso.parent = Cg_PopulatePlayer_part(scene, &legs, player.legs, player.legsSkins);
  head.parent = Cg_PopulatePlayer_part(scene, &torso, player.torso, player.torsoSkins);
  Cg_PopulatePlayer_part(scene, &head, player.head, player.headSkins);
}

/**
 * @return The height of a tag of the model, in the frame.
 */
static float Cg_PreparePlayer_tag(const RenderModel *model, const char *name, int32_t frame) {

  const RenderMeshTag *tag = model->mesh->tags + frame * model->mesh->numTags;
  for (int32_t i = 0; i < model->mesh->numTags; i++, tag++) {
    if (!Str_Compare(tag->name, name)) {
      return Mat4_Transform(tag->matrix, Vec3_Zero()).z;
    }
  }

  return 0.f;
}

/**
 * @brief The default of `Cg_PrepareModelView`, which puts a player together, and shows any other model as it is.
 */
static void Cg_PrepareModelView_Common(ModelView *view, View *controls) {

  // a player's folder, or a skin in it, but not one of their parts by its own name
  if (!Str_HasPrefix(view->path, "players/") || !Str_HasSuffix(view->path, "/lower") || Str_HasSuffix(view->assetView.name, "/lower")) {
    return;
  }

  char model[MAX_QPATH];
  Str_Copy(model, view->path + strlen("players/"), sizeof(model));
  *strchr(model, '/') = '\0';

  memset(&player, 0, sizeof(player));
  Cg_LoadClient(&player, va("-1\\player\\%s/%s\\default\\default\\default\\-1", model, *view->skin ? view->skin : DEFAULT_PLAYER_SKIN));

  // to the top of their head, which may be above the bounds that they move by
  const RenderMeshAnimation *animations = player.torso->mesh->animations;
  const float top = Cg_PreparePlayer_tag(player.legs, "tag_torso", animations[ANIM_LEGS_IDLE].firstFrame)
                  + Cg_PreparePlayer_tag(player.torso, "tag_head", animations[ANIM_TORSO_STAND1].firstFrame)
                  + player.head->bounds.maxs.z;

  view->bounds = player.legs->bounds;
  view->bounds.maxs.z = Maxf(view->bounds.maxs.z, top);
  view->Populate = Cg_PopulatePlayer;
}

CGamePrepareModelViewHook Cg_PrepareModelView = Cg_PrepareModelView_Common;

/**
 * @brief Half the view's vertical angle, in degrees.
 */
#define MODEL_VIEW_FOV 12.f

/**
 * @brief The studio's ambient light, as a map's worldspawn ambient.
 */
#define MODEL_VIEW_AMBIENT .08f

/**
 * @brief The daylight's ambient light, as maps have it, so that a model looks as it does in the world.
 */
#define MODEL_VIEW_DAYLIGHT_AMBIENT .05f

/**
 * @brief The hour that the daylight begins at: a morning's, when the sun lights a model's side.
 */
#define MODEL_VIEW_HOUR 10.f

/**
 * @brief The near clipping plane, as a share of the camera's distance, where that is nearer than a view's own.
 */
#define MODEL_VIEW_NEAR .1f

/**
 * @brief The default `Populate`.
 */
static void populate(ModelView *self, const Vec3 origin, const Vec3 angles) {

  RenderEntity e = {
    .model = cgi.LoadModel(self->path),
    .origin = origin,
    .angles = angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
  };

  if (*self->skin) {
    char dir[MAX_QPATH];
    Dirname(self->path, dir);

    CGameModelSkin skin;
    if (Cg_LoadModelSkin(va("%s%s.skin", dir, self->skin), &skin)) {
      Cg_ApplyModelSkin(&skin, &e);
    }
  }

  cgi.AddEntity(&self->assetView.scene, &e);
}

/**
 * @brief Lights the scene as the open air is, by a sun, which casts the model's own shadows upon it, and a sky.
 */
static void addDaylight(const ModelView *self, RenderView *scene) {

  const CGameDaylight daylight = Cg_ClearDaylight(self->hour);

  scene->flags = VIEW_FLAG_OPEN_SKY;
  scene->ambient = Vec3_Scale(daylight.ambient, MODEL_VIEW_DAYLIGHT_AMBIENT);

  scene->skyTint = daylight.sky;
  scene->sunGlow = daylight.glow;
  scene->sunDirection = daylight.direction;

  cgi.AddLight(scene, &(const RenderLight) {
    .flags = R_LIGHT_DIRECTIONAL,
    .direction = Vec3_Negate(daylight.direction),
    .color = Vec3_Multiply(MakeVec3(1.f, .95f, .85f), daylight.color),
    .intensity = daylight.intensity,
  });
}

/**
 * @brief Lights the scene as a studio is.
 */
static void addStudio(RenderView *scene, float distance) {

  scene->flags = VIEW_FLAG_NONE;

  // the shaders amplify ambient by the sky, (2 + sky)^2, so a map's is small: cappy's is 0.05. A
  // full ambient washed a model out; this is a map's, a little brighter for the absent world's
  // bounce, and the lights shape it
  scene->ambient = Vec3_Scale(Vec3_One(), MODEL_VIEW_AMBIENT);

  // the sun, as cappy's `light_sun` shines, high to the right and in front. It casts no shadow
  // here: the key light below casts the studio's
  cgi.AddLight(scene, &(const RenderLight) {
    .flags = R_LIGHT_DIRECTIONAL | R_LIGHT_NO_SHADOW,
    .direction = Vec3_Normalize(MakeVec3(-.5f, -.7f, -.8f)),
    .color = MakeVec3(1.f, .95f, .85f),
    .intensity = 1.f,
  });

  // a soft key light where the sun is, which alone casts shadows, so that the wings of an aircraft shade
  // its fuselage; a cool fill from low on the left, to open the shadows; and a rim from behind, to lift
  // the model's edges from the background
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

#pragma mark - AssetView

/**
 * @see AssetView::initWithFrame(AssetView *, const SDL_Rect *)
 */
static AssetView *initWithFrame(AssetView *self, const SDL_Rect *frame) {

  self = super(AssetView, self, initWithFrame, frame);
  if (self) {
    self->turning = true;

    ((ModelView *) self)->hour = MODEL_VIEW_HOUR;
  }

  return self;
}

/**
 * @see AssetView::setAsset(AssetView *, const char *)
 */
static bool setAsset(AssetView *self, const char *name) {

  ModelView *this = (ModelView *) self;

  char shown[MAX_QPATH];
  Str_Copy(shown, this->path, sizeof(shown));

  *this->path = *this->skin = '\0';
  this->Populate = populate;
  this->Reset = NULL;

  super(AssetView, self, setAsset, NULL);

  if (name == NULL) {
    return false;
  }

  if (!Cg_FindModel(name, this->path, sizeof(this->path))) {

    // or one that a skin beside it dresses
    char dir[MAX_QPATH];
    Dirname(name, dir);

    if (!cgi.StatFile(va("%s.skin", Cg_ModelAsset(name)), NULL) || Str_Length(dir) < 2) {
      return false;
    }

    dir[Str_Length(dir) - 1] = '\0';
    if (!Cg_FindModel(dir, this->path, sizeof(this->path))) {
      return false;
    }

    Str_Copy(this->skin, Basename(name), sizeof(this->skin));
  }

  const RenderModel *model = cgi.LoadModel(this->path);
  if (model == NULL) {
    return false;
  }

  this->bounds = model->bounds;

  // another model's parts are elsewhere, but another skin's are where they were
  if (Str_Compare(shown, this->path)) {
    $(self, reset);
  }

  return super(AssetView, self, setAsset, name);
}

/**
 * @see AssetView::reload(AssetView *)
 * @details What the scene last drew wears is read again, which is what `Populate` added, too. The models' own files are not.
 */
static void reload(AssetView *self) {

  Vector *reloaded = $(alloc(Vector), initWithSize, sizeof(const RenderMaterial *));

  for (int32_t i = 0; i < self->scene.numEntities; i++) {
    const RenderEntity *e = &self->scene.entities[i];

    if (!e->model || !e->model->mesh) {
      continue;
    }

    const RenderMeshFace *face = e->model->mesh->faces;
    for (int32_t j = 0; j < e->model->mesh->numFaces; j++, face++) {
      const RenderMaterial *material = e->hasSkins ? e->skins[j] : face->material;
      if (material == NULL) {
        continue;
      }

      bool done = false;
      for (size_t k = 0; k < reloaded->count && !done; k++) {
        done = VectorValue(reloaded, const RenderMaterial *, k) == material;
      }

      if (!done) {
        $(reloaded, add, &material);
        cgi.ReloadMaterial(material->def->name, material->def->context);
      }
    }
  }

  release(reloaded);
}

/**
 * @see AssetView::reset(AssetView *)
 */
static void reset(AssetView *self) {

  super(AssetView, self, reset);

  ModelView *this = (ModelView *) self;

  if (this->Reset) {
    this->Reset(this);
  }
}

/**
 * @see AssetView::pan(AssetView *, const Vec3)
 * @details The camera looks no farther from the model's middle than it reaches.
 */
static void pan(AssetView *self, const Vec3 move) {

  const Box3 bounds = ((ModelView *) self)->bounds;

  Vec3 forward, right, up;
  Vec3_Vectors(MakeVec3(0.f, self->yaw, 0.f), &forward, &right, &up);

  const Vec3 center = Box3_Center(bounds);
  const Vec3 to = Vec3_Add(Vec3_Add(center, self->focus),
                           MakeVec3(Vec3_Dot(move, forward), -Vec3_Dot(move, right), Vec3_Dot(move, up)));

  self->focus = Vec3_Subtract(Box3_ClampPoint(bounds, to), center);
}

/**
 * @see AssetView::draw(AssetView *)
 */
static bool draw(AssetView *self) {

  ModelView *this = (ModelView *) self;

  // the model is fetched each frame, because media are reaped when a level loads
  if (!cgi.LoadModel(this->path)) {
    return false;
  }

  RenderView *scene = &self->scene;

  scene->type = VIEW_PLAYER_MODEL;

  // fov.y is the half angle, and fov.x the same at the viewport's aspect
  const float tanY = tanf(Radians(MODEL_VIEW_FOV));
  const float tanX = tanY * scene->viewport.z / (float) scene->viewport.w;

  scene->fov.y = MODEL_VIEW_FOV;
  scene->fov.x = Degrees(atanf(tanX));

  // the model turns about the middle of its bounds, or what the view was dragged to, which is where
  // the camera looks, and the camera stands as far back as its widest reach asks, so that a small model and
  // a large one both fill the view
  const Vec3 center = Vec3_Add(Box3_Center(this->bounds), self->focus);
  const Vec3 half = Vec3_Scale(Box3_Size(this->bounds), .5f);

  const float pitchCos = cosf(Radians(self->pitch));
  const float pitchSin = sinf(Radians(self->pitch));

  const float reach = sqrtf(half.x * half.x + half.y * half.y);
  const float height = half.z * pitchCos + reach * fabsf(pitchSin);

  const float distance = (Maxf(reach / tanX, height / tanY) + reach * .5f) * self->zoom;

  scene->nearDistance = Minf(NEAR_DIST, distance * MODEL_VIEW_NEAR);

  scene->origin = MakeVec3(distance * pitchCos, 0.f, distance * pitchSin);
  scene->angles = Vec3_Euler(Vec3_Negate(scene->origin));

  Vec3_Vectors(scene->angles, &scene->forward, &scene->right, &scene->up);

  const Vec3 angles = MakeVec3(0.f, self->yaw, 0.f);

  // a point of the model is its origin, along x toward its front, y toward its left, and z up
  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  Vec3 origin = Vec3_Scale(forward, -center.x);
  origin = Vec3_Fmaf(origin, center.y, right);
  origin = Vec3_Fmaf(origin, -center.z, up);

  if (self->tonemap) {
    addDaylight(this, scene);
  } else {
    addStudio(scene, distance);
  }

  this->Populate(this, origin, angles);

  cgi.DrawPlayerModelView(scene);

  return true;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((AssetViewInterface *) clazz->interface)->initWithFrame = initWithFrame;
  ((AssetViewInterface *) clazz->interface)->setAsset = setAsset;
  ((AssetViewInterface *) clazz->interface)->reload = reload;
  ((AssetViewInterface *) clazz->interface)->reset = reset;
  ((AssetViewInterface *) clazz->interface)->pan = pan;
  ((AssetViewInterface *) clazz->interface)->draw = draw;
}

/**
 * @fn Class *ModelView::_ModelView(void)
 * @memberof ModelView
 */
Class *_ModelView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "ModelView",
      .superclass = _AssetView(),
      .instanceSize = sizeof(ModelView),
      .interfaceSize = sizeof(ModelViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
