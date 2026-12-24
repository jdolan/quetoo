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

#pragma once

#include "cg_types.h"

#include <ObjectivelyMVC.h>

#include "bg_intermission.h"
#include "cg_aces.h"

#include "AcesScoreboardView.h"

/**
 * @file
 * @brief The debrief: what the flight that the pilot has finished did, which they see before the respawn
 * menu, where they choose their next aircraft; or once the match is over, who won it, what the pilot did
 * in it, and what may be played next. A flight that was a single life has both: what it did, and to fly it
 * again. The scoreboard is beneath each.
 */

typedef struct DebriefViewController DebriefViewController;
typedef struct DebriefViewControllerInterface DebriefViewControllerInterface;

/**
 * @brief The DebriefViewController type.
 * @extends ViewController
 */
struct DebriefViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  DebriefViewControllerInterface *interface[0];

  /**
   * @brief Where the flight ended, or who won the match; and beneath it, the aircraft that was flown and
   * how long it was aloft, or by how much they won.
   */
  Label *result, *detail;

  /**
   * @brief What the flight, or the pilot in the match, scored, which a spectator of it does not see. The
   * deaths are the match's alone.
   */
  StackView *stats;
  StackView *deathsStat;
  Label *points, *objectives, *kills, *assists, *deaths;

  /**
   * @brief The scores of the match so far.
   */
  AcesScoreboardView *scoreboard;

  /**
   * @brief What may be played next, once the match is over: the candidates to vote for, or in practice, the
   * next of the campaign, the same again, or to leave. A flight of a practice match may be left too.
   */
  StackView *choices;

  /**
   * @brief The tally of each candidate, the candidate that the pilot has voted for, or -1, and what the
   * choices were last built for.
   */
  Text *votes[MAX_NEXT_MAPS];
  int32_t vote;
  uint32_t generation;
  int32_t practiceResult;

  /**
   * @brief True if it debriefs the match, rather than a flight, and the scores that it last did for.
   */
  bool match;
  uint32_t scoresGeneration;

  /**
   * @brief True if the flight that it debriefs was the pilot's last, a single life's.
   */
  bool lastFlight;

  /**
   * @brief Whether the flight that it debriefs ended at home, and what it says beneath where it ended.
   */
  bool flightHome;
  char flightDetail[MAX_STRING_CHARS];

  /**
   * @brief True once the flight that it debriefs is told as having failed its mission, and as home before
   * those that it escorted.
   */
  bool missionLost, escortOut;
};

/**
 * @brief The DebriefViewController interface.
 */
struct DebriefViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;

  /**
   * @fn void DebriefViewController::setFlight(DebriefViewController *self, const CGameDebrief *debrief)
   * @brief Debriefs the flight.
   * @param self The DebriefViewController.
   * @param debrief What the flight did.
   * @memberof DebriefViewController
   */
  void (*setFlight)(DebriefViewController *self, const CGameDebrief *debrief);

  /**
   * @fn void DebriefViewController::setMatch(DebriefViewController *self)
   * @brief Debriefs the match, which is over, by its scores and by what the server offers next, as each
   * arrives.
   * @param self The DebriefViewController.
   * @memberof DebriefViewController
   */
  void (*setMatch)(DebriefViewController *self);

  /**
   * @fn void DebriefViewController::update(DebriefViewController *self)
   * @brief Updates the scoreboard, and the match's result and choices, each frame the debrief is up.
   * @param self The DebriefViewController.
   * @memberof DebriefViewController
   */
  void (*update)(DebriefViewController *self);
};

/**
 * @fn Class *DebriefViewController::_DebriefViewController(void)
 * @brief The DebriefViewController archetype.
 * @return The DebriefViewController Class.
 * @memberof DebriefViewController
 */
CGAME_EXPORT Class *_DebriefViewController(void);
