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
#include "cg_aces_menu.h"

#include "DebriefViewController.h"
#include "MapshotThumbnailView.h"

#define _Class _DebriefViewController

/**
 * @brief The choices that a practice match offers.
 */
typedef enum {
  CHOICE_NEXT,
  CHOICE_RETRY,
  CHOICE_EXIT
} PracticeChoice;

#pragma mark - Delegates

/**
 * @brief ButtonDelegate for a candidate, which votes for it.
 */
static void didClickCandidate(Button *button) {

  DebriefViewController *this = button->delegate.self;

  this->vote = (int32_t) (intptr_t) button->delegate.data;
  Cg_Intermission_Vote(this->vote);

  const Array *choices = (Array *) ((View *) this->choices)->subviews;
  for (size_t i = 0; i < choices->count; i++) {
    View *choice = $(choices, objectAtIndex, i);

    if ((int32_t) i == this->vote) {
      $(choice, addClassName, "chosen");
    } else {
      $(choice, removeClassName, "chosen");
    }
    $(choice, invalidateStyle);
  }
}

/**
 * @brief ButtonDelegate for a practice match's choices. A sortie is of no campaign, and its map list, if the
 * server has one, says nothing of it, so that it is played again by its map and its scenario.
 */
static void didClickPractice(Button *button) {

  switch ((PracticeChoice) (intptr_t) button->delegate.data) {
    case CHOICE_NEXT:
      Cg_Practice_PlayNext();
      break;
    case CHOICE_RETRY:
      if (Cg_Practice_Current()) {
        Cg_Practice_Retry();
      } else {
        char map[MAX_QPATH];
        StripExtension(Basename(cgi.ConfigString(CS_BSP)), map, sizeof(map));

        cgi.Cbuf(va("map %s %s\n", map, cgi.ConfigString(CS_SCENARIO)));
      }
      break;
    case CHOICE_EXIT:
      Cg_Practice_Exit();
      break;
  }
}

#pragma mark - Choices

/**
 * @brief Adds a Text of the class to the view.
 * @return The Text, which the view owns.
 */
static Text *addText(View *view, const char *className, const char *string) {

  Text *text = $(alloc(Text), initWithText, string, NULL);
  assert(text);

  $((View *) text, addClassName, className);
  $(view, addSubview, (View *) text);
  release(text);

  return text;
}

/**
 * @brief Adds the tile of the candidate: a picture of its map, the mission that its title leads with, and
 * beneath it the map and the season, and the votes that it has. A scenario's title is of the form
 * "Balloon Bust: Summer 1915"; and a map that is offered without one is its own title.
 */
static void addCandidate(DebriefViewController *self, int32_t index) {

  const CGameNextMapState *nextMap = &cgameState.nextMap;

  Button *tile = $(alloc(Button), initWithTitle, NULL);
  assert(tile);

  $((View *) tile, addClassName, "candidate");

  if (nextMap->voting) {
    tile->delegate.didClick = didClickCandidate;
    tile->delegate.self = self;
    tile->delegate.data = (ident) (intptr_t) index;
  }

  StackView *row = $(alloc(StackView), initWithFrame, NULL);
  assert(row);

  $((View *) row, addClassName, "row");

  MapshotThumbnailView *mapshot = $(alloc(MapshotThumbnailView), initWithFrame, NULL);
  assert(mapshot);

  $(mapshot, setMap, nextMap->maps[index], nextMap->scenarios[index]);

  $((View *) mapshot, addClassName, "mapshot");
  $((View *) row, addSubview, (View *) mapshot);
  release(mapshot);

  StackView *lines = $(alloc(StackView), initWithFrame, NULL);
  assert(lines);

  $((View *) lines, addClassName, "lines");

  char map[MAX_QPATH], mission[MAX_QPATH], season[MAX_QPATH] = "";
  Str_Copy(map, nextMap->maps[index], sizeof(map));
  map[0] = (char) toupper((unsigned char) map[0]);

  Str_Copy(mission, *nextMap->titles[index] ? nextMap->titles[index] : map, sizeof(mission));

  char *colon = strstr(mission, ": ");
  if (colon) {
    Str_Copy(season, colon + 2, sizeof(season));
    season[0] = (char) tolower((unsigned char) season[0]);
    *colon = '\0';
  }

  addText((View *) lines, "mission", mission);
  addText((View *) lines, "where", *season ? va("%s, %s", map, season) : map);

  self->votes[index] = nextMap->voting ? addText((View *) lines, "votes", "") : NULL;

  $((View *) row, addSubview, (View *) lines);
  release(lines);

  $((View *) tile, addSubview, (View *) row);
  release(row);

  $((View *) self->choices, addSubview, (View *) tile);
  release(tile);
}

/**
 * @brief Adds the Button of a practice match's choice.
 */
static void addPractice(DebriefViewController *self, const char *title, PracticeChoice choice) {

  Button *button = $(alloc(Button), initWithTitle, title);
  assert(button);

  button->delegate.didClick = didClickPractice;
  button->delegate.self = self;
  button->delegate.data = (ident) (intptr_t) choice;

  $((View *) self->choices, addSubview, (View *) button);
  release(button);
}

/**
 * @brief Offers what may be played next anew. The next of a campaign waits on the result, which arrives a
 * moment after the match is over, and is offered only for a win. A flight of a practice match, which has no
 * server to disconnect from, may be left, and one that was a single life may be flown again.
 */
static void rebuildChoices(DebriefViewController *self) {

  const CGameNextMapState *nextMap = &cgameState.nextMap;

  $((View *) self->choices, removeAllSubviews);

  // layout treats an existing frame as authoritative, so it is cleared to measure again
  $((View *) self->choices, resize, &MakeSize(0, 0));

  memset(self->votes, 0, sizeof(self->votes));
  self->vote = -1;

  if (!self->match) {
    if (self->lastFlight) {
      addPractice(self, "Fly Again", CHOICE_RETRY);
    }
    addPractice(self, "Exit", CHOICE_EXIT);
  } else if (nextMap->practice) {
    if (self->practiceResult == 1 && Cg_Practice_Next()) {
      addPractice(self, "Next", CHOICE_NEXT);
    }
    addPractice(self, "Fly Again", CHOICE_RETRY);
    addPractice(self, "Exit", CHOICE_EXIT);
  } else {
    for (int32_t i = 0; i < nextMap->numMaps; i++) {
      addCandidate(self, i);
    }
  }
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  DebriefViewController *this = (DebriefViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("result", &this->result),
    MakeOutlet("detail", &this->detail),
    MakeOutlet("stats", &this->stats),
    MakeOutlet("deathsStat", &this->deathsStat),
    MakeOutlet("points", &this->points),
    MakeOutlet("objectives", &this->objectives),
    MakeOutlet("kills", &this->kills),
    MakeOutlet("assists", &this->assists),
    MakeOutlet("deaths", &this->deaths),
    MakeOutlet("scoreboard", &this->scoreboard),
    MakeOutlet("choices", &this->choices)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/DebriefViewController.json", outlets);
  assert(view);

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/respawn/DebriefViewController.css");
  assert(self->view->stylesheet);
}

#pragma mark - DebriefViewController

/**
 * @brief Shows the numbers of a flight, or of the pilot's match. A flight has one death at most, which its
 * debrief tells, so that only a match counts them.
 */
static void setStats(DebriefViewController *self, int32_t points, int32_t objectives, int32_t kills, int32_t assists,
                     int32_t deaths) {

  $(self->points->text, setText, va("%d", points));
  $(self->objectives->text, setText, va("%d", objectives));
  $(self->kills->text, setText, va("%d", kills));
  $(self->assists->text, setText, va("%d", assists));
  $(self->deaths->text, setText, va("%d", deaths));

  $((View *) self->deathsStat, setVisibility, self->match ? ViewVisibilityVisible : ViewVisibilityHidden);
}

/**
 * @fn void DebriefViewController::setFlight(DebriefViewController *self, const CGameDebrief *debrief)
 * @memberof DebriefViewController
 */
static void setFlight(DebriefViewController *self, const CGameDebrief *debrief) {

  $((ViewController *) self, loadViewIfNeeded);

  self->match = false;
  self->lastFlight = debrief->last;
  self->missionLost = false;
  self->escortOut = false;
  self->flightHome = debrief->end == FLIGHT_HOME;

  const char *result = "Flight finished";
  switch (debrief->end) {
    case FLIGHT_HOME:
      result = va("Home at %s", debrief->name);
      break;
    case FLIGHT_BEHIND_LINES:
      result = "Down behind your own lines";
      break;
    case FLIGHT_CAPTURED:
      result = "Taken prisoner";
      break;
    case FLIGHT_KILLED:
      result = *debrief->name ? va("Shot down by %s", debrief->name) : "Killed in a crash";
      break;
    default:
      break;
  }

  $(self->result->text, setText, result);

  const uint32_t minutes = debrief->time / 60000;
  Str_Copy(self->flightDetail, minutes ? va("%s, %u min aloft", debrief->aircraft, minutes)
                                       : va("%s, %u s aloft", debrief->aircraft, debrief->time / 1000), sizeof(self->flightDetail));
  $(self->detail->text, setText, self->flightDetail);

  setStats(self, debrief->points, debrief->objectives, debrief->kills, debrief->assists, 0);

  rebuildChoices(self);

  $((View *) self->stats, setVisibility, ViewVisibilityVisible);
  $((View *) self->choices, setVisibility, cgi.GetCvarInteger("sv_practice") ? ViewVisibilityVisible : ViewVisibilityHidden);
}

/**
 * @return '1' once the mission is accomplished, '0' once it is failed, and else '\0'.
 */
static char missionWon(void) {

  char won[MAX_QPATH] = "";
  InfoString_Get(cgi.ConfigString(CS_MISSION), "won", won, sizeof(won));

  return *won;
}

/**
 * @brief Tells a flight that lost its mission as the mission failed, and how the flight ended beneath, once the
 * game has decided it, which may be after its debrief arrives. A lost flight's mission ends no match, so no
 * other debrief follows to say so. A flight home while its mission is still open waits on the flight that it
 * escorted.
 */
static void updateFlightMission(DebriefViewController *self) {

  const char won = missionWon();
  if (won == '0') {

    if (!self->missionLost) {
      self->missionLost = true;

      $(self->detail->text, setText, va("%s. %s", self->result->text->text, self->flightDetail));
      $(self->result->text, setText, "Mission failed");
    }

  } else if (!won && self->flightHome && !self->escortOut) {

    char escort[MAX_QPATH] = "";
    InfoString_Get(cgi.ConfigString(CS_MISSION), "escort", escort, sizeof(escort));

    if (*escort) {
      self->escortOut = true;
      *escort = (char) toupper(*escort);

      $(self->detail->text, setText, va("%s. %s is still in the air", self->flightDetail, escort));
    }
  }
}

/**
 * @brief Tells who won the match, by how much, or whether its mission was accomplished, and what the pilot did
 * in it, by the scores as they stand.
 */
static void updateMatch(DebriefViewController *self) {

  size_t count, numTeams;
  const GameScore *scores = Cg_Scores(&count);
  const GameScore *teams = Cg_TeamScores(&numTeams);

  char result[MAX_STRING_CHARS] = "The battle is over", detail[MAX_STRING_CHARS] = "";

  // a mission is not won on any team's score
  const char won = missionWon();

  if (won) {
    Str_Copy(result, won == '1' ? "Mission accomplished" : "Mission failed", sizeof(result));

    // why it was lost: out of time, or the escorted flight's losses
    InfoString_Get(cgi.ConfigString(CS_MISSION), "reason", detail, sizeof(detail));
    *detail = (char) toupper(*detail);
  } else if (count && numTeams) {
    int32_t teamPoints[MAX_TEAMS], teamObjectives[MAX_TEAMS];
    for (size_t i = 0; i < numTeams; i++) {
      teamPoints[i] = teams[i].score;
      teamObjectives[i] = teams[i].objectives;
    }

    bool objectives;
    const int32_t leader = Cg_LeadingTeam(teamPoints, teamObjectives, numTeams, &objectives);

    if (leader == -1) {
      Str_Copy(result, "The battle is drawn", sizeof(result));
    } else {
      Str_Format(result, sizeof(result), "The %s win", cgameState.teams[leader].name);

      // the nearest of the others, by what won it
      int32_t second = INT32_MIN;
      for (int32_t i = 0; i < (int32_t) numTeams; i++) {
        if (i != leader) {
          second = Maxi(second, objectives ? teamObjectives[i] : teamPoints[i]);
        }
      }

      Str_Format(detail, sizeof(detail), "On %s, %d to %d", objectives ? "objectives" : "points",
                 objectives ? teamObjectives[leader] : teamPoints[leader], second);
    }
  }

  const GameScore *own = NULL;
  for (size_t i = 0; i < count; i++) {
    if (scores[i].client == cgi.client->frame.ps.client && !(scores[i].flags & SCORE_SPECTATOR)) {
      own = &scores[i];
      break;
    }
  }

  if (own) {
    Str_Append(detail, va("%sYour battle: %d min aloft", *detail ? ". " : "", own->flightTime), sizeof(detail));
    setStats(self, own->score, own->objectives, own->frags, own->assists, own->deaths);
  }

  $((View *) self->stats, setVisibility, own ? ViewVisibilityVisible : ViewVisibilityHidden);

  $(self->result->text, setText, result);
  $(self->detail->text, setText, detail);
}

/**
 * @fn void DebriefViewController::setMatch(DebriefViewController *self)
 * @memberof DebriefViewController
 */
static void setMatch(DebriefViewController *self) {

  $((ViewController *) self, loadViewIfNeeded);

  self->match = true;
  self->practiceResult = -1;
  self->scoresGeneration = Cg_ScoresGeneration();
  self->generation = cgameState.nextMap.generation;

  updateMatch(self);
  rebuildChoices(self);

  $((View *) self->choices, setVisibility, ViewVisibilityVisible);
}

/**
 * @fn void DebriefViewController::update(DebriefViewController *self)
 * @memberof DebriefViewController
 */
static void update(DebriefViewController *self) {

  $((View *) self->scoreboard, updateBindings, (ident) &cgi.client->frame);

  if (!self->match) {
    updateFlightMission(self);
    return;
  }

  if (self->scoresGeneration != Cg_ScoresGeneration()) {
    self->scoresGeneration = Cg_ScoresGeneration();
    updateMatch(self);
  }

  const CGameNextMapState *nextMap = &cgameState.nextMap;

  const int32_t practiceResult = nextMap->practice ? Cg_Practice_Result() : -1;
  if (self->generation != nextMap->generation || self->practiceResult != practiceResult) {
    self->generation = nextMap->generation;
    self->practiceResult = practiceResult;
    rebuildChoices(self);
  }

  for (int32_t i = 0; i < nextMap->numMaps; i++) {
    if (self->votes[i]) {
      $(self->votes[i], setText, va(nextMap->votes[i] == 1 ? "%d vote" : "%d votes", nextMap->votes[i]));
    }
  }
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;

  ((DebriefViewControllerInterface *) clazz->interface)->setFlight = setFlight;
  ((DebriefViewControllerInterface *) clazz->interface)->setMatch = setMatch;
  ((DebriefViewControllerInterface *) clazz->interface)->update = update;
}

/**
 * @fn Class *DebriefViewController::_DebriefViewController(void)
 * @memberof DebriefViewController
 */
Class *_DebriefViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "DebriefViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(DebriefViewController),
      .interfaceSize = sizeof(DebriefViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
