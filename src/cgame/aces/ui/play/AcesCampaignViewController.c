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

#include "AcesCampaignViewController.h"

#define _Class _AcesCampaignViewController

#pragma mark - Private

/**
 * @return The gameplay that the campaign is played in: its nation's ladder's, which is team deathmatch.
 */
static const char *gameplay(const PracticeViewController *self) {

  const Option *option = $(self->gameplay, selectedOption);
  if (option) {
    return option->value;
  }

  const GamePlay *gamePlay = Cg_Practice_DefaultGamePlay();
  return gamePlay ? gamePlay->name : "team_deathmatch";
}

/**
 * @return The index of the first mission of the nation that the player has not cleared, or -1 if
 * they have cleared them all.
 */
static int32_t firstUncleared(const PracticeViewController *self) {

  size_t count;
  const CGamePracticeEntry *ladder = Cg_Practice_Ladder(&count);

  for (size_t i = 0; i < count; i++) {
    if (!Cg_Practice_IsCleared(&ladder[i], gameplay(self))) {
      return (int32_t) i;
    }
  }

  return -1;
}

#pragma mark - PracticeViewController

/**
 * @see PracticeViewController::titleForTier(const PracticeViewController *, int32_t)
 * @remarks A nation's tiers are the years of the war.
 */
static String *titleForTier(const PracticeViewController *self, int32_t tier) {
  return str("%d", tier);
}

/**
 * @see PracticeViewController::isLocked(const PracticeViewController *, int32_t)
 * @remarks A campaign's missions are flown in order: each opens as the one before it is won. A mission won stays
 * open, and so does the one after it, wherever in the campaign a later version puts another.
 */
static bool isLocked(const PracticeViewController *self, int32_t index) {

  size_t count;
  const CGamePracticeEntry *ladder = Cg_Practice_Ladder(&count);

  return index > 0 && !Cg_Practice_IsCleared(&ladder[index], gameplay(self)) &&
         !Cg_Practice_IsCleared(&ladder[index - 1], gameplay(self));
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  PracticeViewController *this = (PracticeViewController *) self;

  Box *campaign = (Box *) $(self->view, descendantWithIdentifier, "practiceLadder");
  assert(campaign);

  $(campaign->label->text, setText, "Campaign");

  // a ladder is a nation
  Input *nation = (Input *) ((View *) this->ladder)->superview;
  $(nation->label->text, setText, "Nation");

  // which plays team deathmatch
  $(((View *) this->gameplay)->superview, setVisibility, ViewVisibilityHidden);

  // four years of the war stand one above another, so each year's row is shorter than a tier's
  View *tiers = (View *) this->tiers;

  tiers->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/play/AcesCampaignViewController.css");
  assert(tiers->stylesheet);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 * @remarks The campaign opens on the first match that the player has not cleared.
 */
static void viewWillAppear(ViewController *self) {

  PracticeViewController *this = (PracticeViewController *) self;

  if (this->selected == -1) {
    this->selected = firstUncleared(this);
  }

  super(ViewController, self, viewWillAppear);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;

  ((PracticeViewControllerInterface *) clazz->interface)->titleForTier = titleForTier;
  ((PracticeViewControllerInterface *) clazz->interface)->isLocked = isLocked;
}

/**
 * @fn Class *AcesCampaignViewController::_AcesCampaignViewController(void)
 * @memberof AcesCampaignViewController
 */
Class *_AcesCampaignViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesCampaignViewController",
      .superclass = _PracticeViewController(),
      .instanceSize = sizeof(AcesCampaignViewController),
      .interfaceSize = sizeof(AcesCampaignViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
