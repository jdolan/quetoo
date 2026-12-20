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

#include "AcesTeamScoreView.h"

#define _Class _AcesTeamScoreView

#pragma mark - View

static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  AcesTeamScoreView *this = (AcesTeamScoreView *) self;

  // CounterView's init awakes this with its own layout before the stripe is made: the stripe takes
  // the team when the HUD's layout awakes it
  if (this->stripe) {
    this->stripe->team = this->teamScoreView.team;
  }
}

static View *init(View *self) {

  AcesTeamScoreView *this = (AcesTeamScoreView *) super(View, self, init);
  if (this) {
    this->objectives = $(alloc(Text), initWithText, NULL, NULL);
    assert(this->objectives);

    $((View *) this->objectives, addClassName, "objectives");
    $((View *) this->objectives, setVisibility, ViewVisibilityHidden);

    $((View *) this, addSubview, (View *) this->objectives);
    release(this->objectives);

    this->stripe = (TeamStripeView *) $((View *) alloc(TeamStripeView), initWithFrame, NULL);

    $((View *) this, addSubview, (View *) this->stripe);
    release(this->stripe);
  }

  return (View *) this;
}

/**
 * @see View::updateBindings(View *, ident)
 * @details The team's state is `<points>:<objectives>/<limit>`: the objectives show where the level
 * has an objective limit, or the team has scored any.
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  AcesTeamScoreView *this = (AcesTeamScoreView *) self;

  int32_t objectives = 0, limit = 0;

  const char *colon = strchr(this->teamScoreView.state, ':');
  if (this->teamScoreView.plays && colon) {
    sscanf(colon + 1, "%d/%d", &objectives, &limit);
  }

  const bool shown = this->teamScoreView.plays && (limit > 0 || objectives > 0);
  if (shown) {
    if (limit > 0) {
      $(this->objectives, setText, va("Obj %d / %d", objectives, limit));
    } else {
      $(this->objectives, setText, va("Obj %d", objectives));
    }
  }

  const ViewVisibility visibility = shown ? ViewVisibilityVisible : ViewVisibilityHidden;
  if (((View *) this->objectives)->visibility != visibility) {
    $((View *) this->objectives, setVisibility, visibility);
  }
}

#pragma mark - TeamScoreView

/**
 * @see TeamScoreView::colorForTeam(const TeamScoreView *, const CGameTeamInfo *, SDL_Color *)
 * @details The team is told by the stripe, and the score's color is the stylesheet's.
 */
static bool colorForTeam(const TeamScoreView *self, const CGameTeamInfo *team, SDL_Color *color) {
  return false;
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;

  ((TeamScoreViewInterface *) clazz->interface)->colorForTeam = colorForTeam;
}

Class *_AcesTeamScoreView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesTeamScoreView",
      .superclass = _TeamScoreView(),
      .instanceSize = sizeof(AcesTeamScoreView),
      .interfaceSize = sizeof(AcesTeamScoreViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
