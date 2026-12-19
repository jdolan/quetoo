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

#include "cg_aces.h"

#include "AcesTargetNameView.h"

#define _Class _AcesTargetNameView

#pragma mark - View

static void applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  Cg_BindTeamColors(self, style, &((AcesTargetNameView *) self)->teamColors);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return super(View, self, init);
}

#pragma mark - OverlayText

/**
 * @see OverlayText::textForFrame(OverlayText *, const ClientFrame *)
 * @remarks A pilot in a cloud is hidden in it: what the clouds hide is not named.
 */
static const char *textForFrame(OverlayText *self, const ClientFrame *frame) {

  const char *text = super(OverlayText, self, textForFrame, frame);
  if (text) {
    const Vec3 end = Vec3_Fmaf(cgi.view->origin, MAX_WORLD_DIST, cgi.view->forward);
    const CollisionTrace tr = cgi.Trace(cgi.view->origin, end, Box3_Zero(), NULL, CONTENTS_MASK_CLIP_PROJECTILE);
    if (tr.fraction < 1.f && Cg_CloudsHide(cgi.view->origin, tr.end)) {
      return NULL;
    }
  }

  return text;
}

#pragma mark - TargetNameView

/**
 * @see TargetNameView::colorForTeam(const TargetNameView *, const CGameTeamInfo *, SDL_Color *)
 */
static bool colorForTeam(const TargetNameView *self, const CGameTeamInfo *team, SDL_Color *color) {
  return Cg_TeamColor(team, &((const AcesTargetNameView *) self)->teamColors, color);
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->applyStyle = applyStyle;
  ((ViewInterface *) clazz->interface)->init = init;

  ((OverlayTextInterface *) clazz->interface)->textForFrame = textForFrame;

  ((TargetNameViewInterface *) clazz->interface)->colorForTeam = colorForTeam;
}

Class *_AcesTargetNameView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesTargetNameView",
      .superclass = _TargetNameView(),
      .instanceSize = sizeof(AcesTargetNameView),
      .interfaceSize = sizeof(AcesTargetNameViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
