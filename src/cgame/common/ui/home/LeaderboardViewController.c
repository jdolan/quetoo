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

#include <Objectively/JSONContext.h>

#include "LeaderboardViewController.h"

#define _Class _LeaderboardViewController

#define QUETOO_STATS_URL "https://giblets.quetoo.org/api/stats"

static const char *columnRank = "Rank";
static const char *columnPlayer = "Player";
static const char *columnPoints = "Points";
static const char *columnFrags = GAME_FRAGS_NAME;
static const char *columnAssists = "Assists";
static const char *columnDeaths = "Deaths";
static const char *columnKd = "KD";
static const char *columnTimePlayed = "Time";

static const JSONProperty leaderboardEntryFields[] = {
  MakeJSONProperty(LeaderboardEntry, rank, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(LeaderboardEntry, name, NULL, JSONDeserializeCharacters, NULL),
  MakeJSONProperty(LeaderboardEntry, guid, NULL, JSONDeserializeCharacters, NULL),
  MakeJSONProperty(LeaderboardEntry, points, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(LeaderboardEntry, frags, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(LeaderboardEntry, assists, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(LeaderboardEntry, deaths, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(LeaderboardEntry, captures, NULL, JSONDeserializeInt32, NULL),
  MakeJSONPropertyWithKey(LeaderboardEntry, timePlayed, "time_played", NULL, JSONDeserializeInt32, NULL),
  { .key = NULL }
};

static const JSONProperties leaderboardEntryProperties = {
  .name = "LeaderboardEntry",
  .size = sizeof(LeaderboardEntry),
  .properties = leaderboardEntryFields
};

/**
 * @brief Maps a column identifier to its API sort parameter.
 */
static const char *sortParamForColumn(const char *identifier) {
  if (Str_Compare(identifier, columnPlayer) == 0) return "name";
  if (Str_Compare(identifier, columnPoints) == 0) return "points";
  if (Str_Compare(identifier, columnFrags) == 0) return "frags";
  if (Str_Compare(identifier, columnAssists) == 0) return "assists";
  if (Str_Compare(identifier, columnDeaths) == 0) return "deaths";
  if (Str_Compare(identifier, columnKd) == 0) return "kd";
  if (Str_Compare(identifier, columnTimePlayed) == 0) return "time_played";
  return NULL;
}

/**
 * @brief Formats a duration in seconds as "Xh Ym" or "Ym".
 */
static const char *formatTime(int32_t seconds) {
  if (seconds <= 0) {
    return "—";
  }

  const int32_t h = seconds / 3600;
  const int32_t m = (seconds % 3600) / 60;
  if (h > 0) {
    return va("%dh %dm", h, m);
  }

  return va("%dm", m);
}

/**
 * @brief Staging buffer written by the HTTP thread, read by the main thread.
 * The SDL event queue provides the happens-before guarantee between the write
 * (before `SDL_PushEvent`) and the read (after `SDL_PollEvent`).
 */
static LeaderboardResponse pendingLeaderboardResponse;

/**
 * @brief `RESTClientCompletion` for `fetchLeaderboard`. Runs on the HTTP session thread;
 * hydrates `leaderboard_pending` and dispatches `NOTIFICATION_LEADERBOARD_FETCHED` as the signal.
 */
static void fetchLeaderboardComplete(int32_t status, Data *data, void *userData) {

  memset(&pendingLeaderboardResponse, 0, sizeof(pendingLeaderboardResponse));

  if (status == 200 && data) {
    JSONContext *ctx = $(alloc(JSONContext), init);
    pendingLeaderboardResponse.numEntries = $(ctx, structsFromData,
                                               &leaderboardEntryProperties,
                                               data,
                                               pendingLeaderboardResponse.entries,
                                               LEADERBOARD_MAX_ENTRIES);
    release(ctx);
  } else if (status && status != 200) {
    Cg_Warn("Failed to fetch leaderboard: HTTP %d\n", status);
  }

  SDL_PushEvent(&(SDL_Event) {
    .user.type = MVC_NOTIFICATION_EVENT,
    .user.code = NOTIFICATION_LEADERBOARD_FETCHED
  });
}

/**
 * @brief Fires an asynchronous leaderboard fetch using the given sort column.
 */
static void fetchLeaderboard(LeaderboardViewController *this, const TableColumn *column) {

  const char *sort = column ? sortParamForColumn(column->identifier) : NULL;
  const char *dir  = (column && column->order == OrderAscending) ? "asc" : "desc";

  char url[512];
  int n = Str_Format(url, sizeof(url), QUETOO_STATS_URL "?product=" GAME_PRODUCT "&limit=%d&ai=1", LEADERBOARD_MAX_ENTRIES);
  if (sort) {
    n += Str_Format(url + n, sizeof(url) - n, "&sort=%s&dir=%s", sort, dir);
  }

  $(cgi.restClient, getAsync, url, NULL, fetchLeaderboardComplete, NULL);
}

/**
 * @brief Selects the current player in the leaderboard, if present.
 */
static void selectOwnRow(LeaderboardViewController *this) {

  const char *guidHash = cgi.GetCvarString("guidHash");
  if (Str_Length(guidHash) == 0) {
    return;
  }

  for (size_t i = 0; i < this->leaderboardResponse.numEntries; i++) {
    if (Str_Compare(this->leaderboardResponse.entries[i].guid, guidHash) == 0) {
      $(this->leaderboard, selectRowAtIndex, i);
      return;
    }
  }
}

#pragma mark - TableViewDataSource

/**
 * @see TableViewDataSource::numberOfRows
 */
static size_t numberOfRows(const TableView *tableView) {

  LeaderboardViewController *this = tableView->dataSource.self;

  return this->leaderboardResponse.numEntries;
}

#pragma mark - TableViewDelegate

/**
 * @see TableViewDelegate::cellForColumnAndRow
 */
static TableCellView *cellForColumnAndRow(const TableView *tableView, const TableColumn *column, size_t row) {

  LeaderboardViewController *this = tableView->dataSource.self;

  const LeaderboardEntry *entry = &this->leaderboardResponse.entries[row];

  TableCellView *cell = $(alloc(TableCellView), initWithFrame, NULL);

  if (row == 0) {
    $((View *) cell, addClassName, "gold");
  } else if (row == 1) {
    $((View *) cell, addClassName, "silver");
  } else if (row == 2) {
    $((View *) cell, addClassName, "bronze");
  }

  const char *guidHash = cgi.GetCvarString("guidHash");
  if (Str_Compare(entry->guid, guidHash) == 0) {
    $((View *) cell, addClassName, "me");
  }

  if (Str_Compare(column->identifier, columnRank) == 0) {
    $(cell->text, setText, va("%d", entry->rank));
  } else if (Str_Compare(column->identifier, columnPlayer) == 0) {
    $(cell->text, setText, entry->name);
  } else if (Str_Compare(column->identifier, columnPoints) == 0) {
    $(cell->text, setText, va("%d", entry->points));
  } else if (Str_Compare(column->identifier, columnFrags) == 0) {
    $(cell->text, setText, va("%d", entry->frags));
  } else if (Str_Compare(column->identifier, columnAssists) == 0) {
    $(cell->text, setText, va("%d", entry->assists));
  } else if (Str_Compare(column->identifier, columnDeaths) == 0) {
    $(cell->text, setText, va("%d", entry->deaths));
  } else if (Str_Compare(column->identifier, columnKd) == 0) {
    const float kd = entry->deaths > 0 ? (float) entry->frags / entry->deaths : (float) entry->frags;
    $(cell->text, setText, va("%.2f", kd));
  } else if (Str_Compare(column->identifier, columnTimePlayed) == 0) {
    $(cell->text, setText, formatTime(entry->timePlayed));
  }

  return cell;
}

/**
 * @see TableViewDelegate::didSetSortColumn
 */
static void didSetSortColumn(TableView *tableView) {

  LeaderboardViewController *this = tableView->delegate.self;

  fetchLeaderboard(this, tableView->sortColumn);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  LeaderboardViewController *this = (LeaderboardViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("leaderboard", &this->leaderboard)
  );

  $(self->view, awakeWithResourceName, "ui/home/LeaderboardViewController.json");
  $(self->view, resolve, outlets);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/home/LeaderboardViewController.css");
  assert(self->view->stylesheet);

  $(this->leaderboard, addColumnWithIdentifier, columnRank);
  $(this->leaderboard, addColumnWithIdentifier, columnPlayer);
  if (GAME_RESULTS) {
    $(this->leaderboard, addColumnWithIdentifier, columnPoints);
  }
  $(this->leaderboard, addColumnWithIdentifier, columnFrags);
  if (GAME_RESULTS) {
    $(this->leaderboard, addColumnWithIdentifier, columnAssists);
  }
  $(this->leaderboard, addColumnWithIdentifier, columnDeaths);
  $(this->leaderboard, addColumnWithIdentifier, columnKd);
  $(this->leaderboard, addColumnWithIdentifier, columnTimePlayed);

  this->leaderboard->dataSource.numberOfRows = numberOfRows;
  this->leaderboard->dataSource.self = this;

  this->leaderboard->delegate.cellForColumnAndRow = cellForColumnAndRow;
  this->leaderboard->delegate.didSetSortColumn = didSetSortColumn;
  this->leaderboard->delegate.self = this;

}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  LeaderboardViewController *this = (LeaderboardViewController *) self;

  if (event->type == MVC_NOTIFICATION_EVENT) {
    if (event->user.code == NOTIFICATION_LEADERBOARD_FETCHED) {
      this->leaderboardResponse = pendingLeaderboardResponse;
      $(this->leaderboard, reloadData);
      selectOwnRow(this);
    }
  }

  return super(ViewController, self, respondToEvent, event);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  LeaderboardViewController *this = (LeaderboardViewController *) self;

  fetchLeaderboard(this, this->leaderboard->sortColumn);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {
  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;
}

/**
 * @fn Class *LeaderboardViewController::_LeaderboardViewController(void)
 * @memberof LeaderboardViewController
 */
Class *_LeaderboardViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "LeaderboardViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(LeaderboardViewController),
      .interfaceSize = sizeof(LeaderboardViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
