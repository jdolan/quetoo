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

#include "TargetNameView.h"

#define _Class _TargetNameView

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return super(View, self, init);
}

#pragma mark - OverlayText

/**
 * @see OverlayText::textForFrame(OverlayText *, const ClientFrame *)
 */
static const char *textForFrame(OverlayText *self, const ClientFrame *frame) {

  static uint32_t time;
  static char name[MAX_INFO_STRING_VALUE];
  static const CGameClientInfo *target;

  if (!cg_drawTargetName->integer) {
    return NULL;
  }

  if (time > cgi.client->unclampedTime) {
    time = 0;
  }

  const Vec3 pos = Vec3_Fmaf(cgi.view->origin, MAX_WORLD_DIST, cgi.view->forward);

  const CollisionTrace tr = cgi.Trace(cgi.view->origin, pos, Box3_Zero(), NULL, CONTENTS_MASK_CLIP_PROJECTILE);
  if (tr.fraction < 1.f) {

    const ClientEntity *ent = tr.ent;

    // a corpse is not someone to name: it cannot be spoken to, teamed with, or shot at to any
    // purpose, and naming it reads as though they were still standing where they fell
    if (ent->current.model1 == MODEL_CLIENT && !(ent->current.effects & EF_CORPSE)) {
      target = Cg_ClientInfo(ent);
      time = cgi.client->unclampedTime;
    }
  }

  if (!target || cgi.client->unclampedTime - time > 500) {
    return NULL;
  }

  TargetNameView *this = (TargetNameView *) self;
  View *view = (View *) self;

  // the color is a style attribute: it is the one thing here that changes with the target
  SDL_Color tint;
  const bool tinted = $(this, colorForClient, target, &tint);

  if (tinted) {

    if (!this->tinted || memcmp(&tint, &this->tint, sizeof(tint))) {
      this->tinted = true;
      this->tint = tint;

      $(view->style, addColorAttribute, "color", &tint);
      $(view, invalidateStyle);
    }
  } else if (this->tinted) {
    this->tinted = false;

    $(view->style, removeAttribute, "color");
    $(view, invalidateStyle);
  }

  // a name in a color of its team, or of whatever colorForClient gave it, is not in its own
  if (tinted) {
    char *plain = MVC_StripColorEscapes(target->name);
    Str_Copy(name, plain, sizeof(name));
    free(plain);
  } else {
    Str_Copy(name, target->name, sizeof(name));
  }

  return *name ? name : NULL;
}

#pragma mark - TargetNameView

/**
 * @fn bool TargetNameView::colorForClient(const TargetNameView *self, const CGameClientInfo *client, SDL_Color *color)
 * @memberof TargetNameView
 */
static bool colorForClient(const TargetNameView *self, const CGameClientInfo *client, SDL_Color *color) {

  if (!client->team) {
    return false;
  }

  const Color32 rgba = Color_Color32(client->team->color);
  *color = (SDL_Color) { rgba.r, rgba.g, rgba.b, 255 };

  return true;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->init = init;

  ((OverlayTextInterface *) clazz->interface)->textForFrame = textForFrame;

  ((TargetNameViewInterface *) clazz->interface)->colorForClient = colorForClient;
}

/**
 * @fn Class *TargetNameView::_TargetNameView(void)
 * @memberof TargetNameView
 */
Class *_TargetNameView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "TargetNameView",
      .superclass = _OverlayText(),
      .instanceSize = sizeof(TargetNameView),
      .interfaceSize = sizeof(TargetNameViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
