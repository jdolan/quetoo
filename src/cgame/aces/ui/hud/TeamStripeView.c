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

#include "TeamStripeView.h"

#define _Class _TeamStripeView

#pragma mark - View

static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  TeamStripeView *this = (TeamStripeView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("team", InletTypeInteger, &this->team, NULL)
  );

  $(self, bind, inlets, dictionary);
}

static void applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  Cg_BindTeamColors(self, style, &((TeamStripeView *) self)->teamColors);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return $(self, initWithFrame, NULL);
}

static void render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  const TeamStripeView *this = (TeamStripeView *) self;

  const SDL_Rect frame = $(self, renderFrame);
  $(renderer, drawRectFilled, &frame, &this->color);
}

/**
 * @brief Takes the color of friend or foe, or hides the stripe if the team does not play.
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  if (data == NULL) {
    return;
  }

  TeamStripeView *this = (TeamStripeView *) self;

  // a numbered team counts from 1, and the team of the player in view, as STAT_TEAM does, from 0
  const int32_t index = this->team ? this->team - 1 : ((const ClientFrame *) data)->ps.stats[STAT_TEAM];
  const bool plays = index >= 0 && index < cgameState.numTeams;

  const bool shown = plays && Cg_TeamColor(&cgameState.teams[index], &this->teamColors, &this->color);

  $(self, setVisibility, shown ? ViewVisibilityVisible : ViewVisibilityHidden);
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->applyStyle = applyStyle;
  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->render = render;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;
}

Class *_TeamStripeView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "TeamStripeView",
      .superclass = _View(),
      .instanceSize = sizeof(TeamStripeView),
      .interfaceSize = sizeof(TeamStripeViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
