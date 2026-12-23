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

#include "AcesScoreboardView.h"

#define _Class _AcesScoreboardView

/**
 * @brief A table's columns: each one's caption, and the class its cells take, by which the stylesheet
 * sizes and aligns them.
 */
static const struct {
  const char *caption, *name;
} scoreColumns[] = {
  { "Name", "name" },
  { "Points", "points" },
  { "Objectives", "objectives" },
  { "Kills", "kills" },
  { "Assists", "assists" },
  { "Deaths", "deaths" },
  { "Captured", "captured" },
  { "Time", "time" },
};

/**
 * @brief Adds a line of the table to the column, of the values, one to each of the columns, with the
 * class names given: `captions` for the line of captions, `odd` for every other pilot's line, and `self`
 * for the player's own.
 */
static void addLine(StackView *column, const char *values[lengthof(scoreColumns)], const char *classes[], size_t numClasses) {

  StackView *line = $(alloc(StackView), initWithFrame, NULL);
  assert(line);

  $((View *) line, addClassName, "line");
  for (size_t i = 0; i < numClasses; i++) {
    $((View *) line, addClassName, classes[i]);
  }

  for (size_t i = 0; i < lengthof(scoreColumns); i++) {

    View *cell = $(alloc(View), initWithFrame, NULL);
    assert(cell);

    $(cell, addClassName, "cell");
    $(cell, addClassName, scoreColumns[i].name);

    Text *text = $(alloc(Text), initWithText, values[i], NULL);
    assert(text);

    $(cell, addSubview, (View *) text);
    release(text);

    $((View *) line, addSubview, cell);
    release(cell);
  }

  $((View *) column, addSubview, (View *) line);
  release(line);
}

/**
 * @brief Adds the line of a pilot's score to the column.
 */
static void addScore(StackView *column, const GameScore *score) {

  const CGameClientInfo *client = &cgameState.clients[score->client];

  // the name in the color of friend or foe, by its escape, and never in the pilot's own
  char *stripped = MVC_StripColorEscapes(client->name);

  char name[sizeof(client->name) + 2];
  const int32_t color = Cg_RelationEscape(Cg_ClientRelation(client));
  if (color < 0) {
    Str_Copy(name, stripped, sizeof(name));
  } else {
    snprintf(name, sizeof(name), "^%d%s", color, stripped);
  }

  free(stripped);

  char points[16], objectives[16], kills[16], assists[16], deaths[16], captured[16], time[16];
  snprintf(points, sizeof(points), "%d", score->score);
  snprintf(objectives, sizeof(objectives), "%d", score->objectives);
  snprintf(kills, sizeof(kills), "%d", score->frags);
  snprintf(assists, sizeof(assists), "%d", score->assists);
  snprintf(deaths, sizeof(deaths), "%d", score->deaths);
  snprintf(captured, sizeof(captured), "%d", score->captured);
  snprintf(time, sizeof(time), "%d h %02d m", score->flightTime / 60, score->flightTime % 60);

  const char *values[] = { name, points, objectives, kills, assists, deaths, captured, time };

  const char *classes[2];
  size_t numClasses = 0;

  if (((const Array *) column->view.subviews)->count & 1) {
    classes[numClasses++] = "odd";
  }

  if (score->client == cgi.client->frame.ps.client) {
    classes[numClasses++] = "self";
  }

  addLine(column, values, classes, numClasses);
}

/**
 * @brief Adds a team's table to the board: its heading, of its name, its points and its objective points, the line of
 * captions, and a line for each of its pilots, in the order of their points. Without teams, the table
 * is of everyone, and has no heading.
 */
static void addTable(ScoreboardView *self, const GameScore *scores, size_t count, int32_t team) {

  StackView *column = $(self, addColumn);

  if (team) {
    StackView *heading = $(alloc(StackView), initWithFrame, NULL);
    assert(heading);

    $((View *) heading, addClassName, "heading");

    size_t numTeams;
    const GameScore *teamScores = Cg_TeamScores(&numTeams);
    assert(team <= (int32_t) numTeams);

    // its objective points beside its points, where it has scored any
    const GameScore *teamScore = &teamScores[team - 1];
    const char *sum = teamScore->objectives ? va("%d  |  %d obj", teamScore->score, teamScore->objectives) : va("%d", teamScore->score);

    Text *name = $(alloc(Text), initWithText, cgameState.teams[team - 1].name, NULL);
    Text *total = $(alloc(Text), initWithText, sum, NULL);
    assert(name && total);

    $((View *) name, addClassName, "team");
    $((View *) total, addClassName, "total");

    $((View *) heading, addSubview, (View *) name);
    $((View *) heading, addSubview, (View *) total);
    release(name);
    release(total);

    $((View *) column, addSubview, (View *) heading);
    release(heading);
  }

  const char *captions[lengthof(scoreColumns)];
  for (size_t i = 0; i < lengthof(scoreColumns); i++) {
    captions[i] = scoreColumns[i].caption;
  }

  addLine(column, captions, (const char *[]) { "captions" }, 1);

  for (size_t i = 0; i < count; i++) {
    if ((scores[i].flags & SCORE_SPECTATOR) || (team && scores[i].team != team)) {
      continue;
    }
    addScore(column, &scores[i]);
  }
}

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return super(View, self, init);
}

#pragma mark - ScoreboardView

/**
 * @see ScoreboardView::rebuild(ScoreboardView *)
 */
static void rebuild(ScoreboardView *self) {

  // no title: the map's name would stand over the clock, and the score cards head the board
  $(self->title, setText, NULL);

  $((View *) self->columns, removeAllSubviews);
  $((View *) self->spectators, removeAllSubviews);

  // layout treats an existing frame as authoritative, so the containers are cleared to measure again
  $((View *) self->board, resize, &MakeSize(0, 0));
  $((View *) self->columns, resize, &MakeSize(0, 0));
  $((View *) self->spectators, resize, &MakeSize(0, 0));

  size_t count;
  const GameScore *scores = Cg_Scores(&count);

  if (count == 0) {
    return;
  }

  if (cgameState.numTeams) {
    for (int32_t t = 1; t <= cgameState.numTeams; t++) {
      addTable(self, scores, count, t);
    }
  } else {
    addTable(self, scores, count, 0);
  }

  // the spectators, by name, on a line beneath
  char names[MAX_STRING_CHARS] = "";
  for (size_t i = 0; i < count; i++) {
    if (scores[i].flags & SCORE_SPECTATOR) {
      char *name = MVC_StripColorEscapes(cgameState.clients[scores[i].client].name);
      Str_Append(names, *names ? ", " : "Spectating: ", sizeof(names));
      Str_Append(names, name, sizeof(names));
      free(name);
    }
  }

  if (*names) {
    Text *spectators = $(alloc(Text), initWithText, names, NULL);
    assert(spectators);

    $((View *) self->spectators, addSubview, (View *) spectators);
    release(spectators);
  }
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->init = init;

  ((ScoreboardViewInterface *) clazz->interface)->rebuild = rebuild;
}

Class *_AcesScoreboardView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesScoreboardView",
      .superclass = _ScoreboardView(),
      .instanceSize = sizeof(AcesScoreboardView),
      .interfaceSize = sizeof(AcesScoreboardViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
