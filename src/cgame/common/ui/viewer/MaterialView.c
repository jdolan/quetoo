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

#include "MaterialView.h"

#define _Class _MaterialView

/**
 * @brief Half the square's side, as the renderer draws it.
 */
#define MATERIAL_VIEW_EXTENT 128.f

/**
 * @brief Half the view's vertical field of view, in degrees, and the distance at which the square fills its height.
 */
#define MATERIAL_VIEW_FOV 22.5f
#define MATERIAL_VIEW_DISTANCE 320.f

/**
 * @brief The light's distance from the square's middle, and its radius.
 */
#define MATERIAL_VIEW_LIGHT_DISTANCE 192.f
#define MATERIAL_VIEW_LIGHT_RADIUS 512.f

/**
 * @return The direction from the square's middle at the yaw, toward its right, and the pitch, toward its top, in degrees.
 */
static Vec3 direction(float yaw, float pitch) {
  return MakeVec3(sinf(Radians(yaw)) * cosf(Radians(pitch)),
                  -cosf(Radians(yaw)) * cosf(Radians(pitch)),
                  sinf(Radians(pitch)));
}

#pragma mark - AssetView

/**
 * @see AssetView::initWithFrame(AssetView *, const SDL_Rect *)
 */
static AssetView *initWithFrame(AssetView *self, const SDL_Rect *frame) {

  self = super(AssetView, self, initWithFrame, frame);
  if (self) {

    self->tonemap = true;

    MaterialView *this = (MaterialView *) self;

    this->lightYaw = cg_viewMaterialLightYaw->value;
    this->lightPitch = cg_viewMaterialLightPitch->value;
  }

  return self;
}

/**
 * @see AssetView::setAsset(AssetView *, const char *)
 * @details A material that is loaded, as a level's may be, is read again.
 */
static bool setAsset(AssetView *self, const char *name) {

  super(AssetView, self, setAsset, name);

  if (name == NULL) {
    return false;
  }

  const RenderMaterial *material = cgi.ReloadMaterial(name, ASSET_CONTEXT_TEXTURES);

  return material && *material->def->diffusemap.path;
}

/**
 * @see AssetView::reload(AssetView *)
 */
static void reload(AssetView *self) {

  if (*self->name) {
    cgi.ReloadMaterial(self->name, ASSET_CONTEXT_TEXTURES);
  }
}

/**
 * @see AssetView::reset(AssetView *)
 */
static void reset(AssetView *self) {

  super(AssetView, self, reset);

  self->yaw = self->pitch = 0.f;
}

/**
 * @see AssetView::pan(AssetView *, const Vec3)
 */
static void pan(AssetView *self, const Vec3 move) {

  self->focus.x = Clampf(self->focus.x + move.x, -MATERIAL_VIEW_EXTENT, MATERIAL_VIEW_EXTENT);
  self->focus.z = Clampf(self->focus.z + move.z, -MATERIAL_VIEW_EXTENT, MATERIAL_VIEW_EXTENT);
}

/**
 * @see AssetView::draw(AssetView *)
 */
static bool draw(AssetView *self) {

  const MaterialView *this = (MaterialView *) self;

  // the material is fetched each frame, because media are reaped when a level loads
  RenderMaterial *material = cgi.LoadMaterial(self->name, ASSET_CONTEXT_TEXTURES);
  if (material == NULL) {
    return false;
  }

  RenderView *scene = &self->scene;

  const float ambient = cg_viewMaterialAmbient->value;
  scene->ambient = MakeVec3(ambient, ambient, ambient);

  scene->fov.y = MATERIAL_VIEW_FOV;
  scene->fov.x = Degrees(atanf(tanf(Radians(scene->fov.y)) * scene->viewport.z / (float) scene->viewport.w));

  // the square turns as a model does, so the camera goes about it the other way, and stays before it
  const Vec3 dir = direction(Clampf(-remainderf(self->yaw, 360.f), -ASSET_VIEW_MAX_PITCH, ASSET_VIEW_MAX_PITCH), self->pitch);

  scene->origin = Vec3_Fmaf(self->focus, MATERIAL_VIEW_DISTANCE * self->zoom, dir);
  scene->angles = Vec3_Euler(Vec3_Negate(dir));
  Vec3_Vectors(scene->angles, &scene->forward, &scene->right, &scene->up);

  const Vec3 origin = Vec3_Scale(direction(this->lightYaw, this->lightPitch), MATERIAL_VIEW_LIGHT_DISTANCE);

  cgi.AddLight(scene, &(const RenderLight) {
    .flags = R_LIGHT_NO_SHADOW,
    .origin = origin,
    .color = Vec3_One(),
    .radius = MATERIAL_VIEW_LIGHT_RADIUS,
    .intensity = cg_viewMaterialLightIntensity->value,
    .bounds = Box3_FromCenterRadius(origin, MATERIAL_VIEW_LIGHT_RADIUS),
  });

  cgi.DrawMaterialView(scene, material, Maxf(cg_viewMaterialScale->value, .01f), cg_viewMaterialSky->string);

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
 * @fn Class *MaterialView::_MaterialView(void)
 * @memberof MaterialView
 */
Class *_MaterialView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "MaterialView",
      .superclass = _AssetView(),
      .instanceSize = sizeof(MaterialView),
      .interfaceSize = sizeof(MaterialViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
