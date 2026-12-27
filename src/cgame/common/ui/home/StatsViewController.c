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

#include <string.h>

#include "cg_local.h"

#include <Objectively/JSONContext.h>

#include "StatsViewController.h"

#define _Class _StatsViewController

#define QUETOO_STATS_URL "https://giblets.quetoo.org/api/stats"

static const char *columnWeapon = "Weapon";
static const char *columnFrags = GAME_FRAGS_NAME;

#pragma mark - JSON deserialization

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

static const JSONProperty nemesisFields[] = {
  MakeJSONProperty(Nemesis, name, NULL, JSONDeserializeCharacters, NULL),
  { .key = NULL }
};

static const JSONProperties nemesisProperties = {
  .name = "Nemesis",
  .size = sizeof(Nemesis),
  .properties = nemesisFields
};

static const JSONProperty killsByWeaponFields[] = {
  MakeJSONProperty(KillsByWeapon, weapon, NULL, JSONDeserializeCharacters, NULL),
  MakeJSONProperty(KillsByWeapon, frags, NULL, JSONDeserializeInt32, NULL),
  { .key = NULL }
};

static const JSONProperties killsByWeaponProperties = {
  .name = "KillsByWeapon",
  .size = sizeof(KillsByWeapon),
  .properties = killsByWeaponFields
};

static const JSONArrayProperties killsByWeaponArrayProperties = {
  .properties = &killsByWeaponProperties,
  .capacity = lengthof(((StatsResponse *) 0)->killsByWeapon),
  .count = JSONArrayProperties_NoCount
};

static const JSONProperty statsResponseFields[] = {
  MakeJSONProperty(StatsResponse, rank, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(StatsResponse, points, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(StatsResponse, frags, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(StatsResponse, deaths, NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(StatsResponse, captures, NULL, JSONDeserializeInt32, NULL),
  MakeJSONPropertyWithKey(StatsResponse, timePlayed, "time_played", NULL, JSONDeserializeInt32, NULL),
  MakeJSONProperty(StatsResponse, nemesis, NULL, JSONDeserializeStruct, (ident) &nemesisProperties),
  MakeJSONPropertyWithKey(StatsResponse, killsByWeapon, "kills_by_weapon", NULL, JSONDeserializeArray, (ident) &killsByWeaponArrayProperties),
  { .key = NULL }
};

static const JSONProperties statsResponseProperties = {
  .name = "StatsResponse",
  .size = sizeof(StatsResponse),
  .properties = statsResponseFields
};

/**
 * @brief Staging buffer written by the HTTP thread, read by the main thread.
 * The SDL event queue provides the happens-before guarantee between the write
 * (before `SDL_PushEvent`) and the read (after `SDL_PollEvent`).
 */
static StatsResponse pendingStatsResponse;

/**
 * @brief `RESTClientCompletion` for `fetchStats`. Runs on the HTTP session thread;
 * hydrates `stats_pending` and dispatches `NOTIFICATION_STATS_FETCHED` as the signal.
 */
static void fetchStatsComplete(int32_t status, Data *data, void *userData) {

  memset(&pendingStatsResponse, 0, sizeof(pendingStatsResponse));

  if (status == 200 && data) {
    JSONContext *ctx = $(alloc(JSONContext), init);
    $(ctx, structFromData, &statsResponseProperties, data, &pendingStatsResponse);
    release(ctx);
  } else if (status && status != 200) {
    Cg_Warn("Failed to fetch stats: HTTP %d\n", status);
  }

  SDL_PushEvent(&(SDL_Event) {
    .user.type = MVC_NOTIFICATION_EVENT,
    .user.code = NOTIFICATION_STATS_FETCHED
  });
}

/**
 * @brief Clears the stats view and fires an asynchronous stats fetch for the local player.
 */
static void fetchStats(StatsViewController *this) {

  const char *guidHash = cgi.GetCvarString("guidHash");
  if (Str_Length(guidHash) == 0) {
    return;
  }

  char url[MAX_STRING_CHARS];
  Str_Format(url, sizeof(url), QUETOO_STATS_URL "/%s?product=" GAME_PRODUCT, guidHash);

  $(cgi.restClient, getAsync, url, NULL, fetchStatsComplete, NULL);
}

#pragma mark - TableViewDataSource

/**
 * @see TableViewDataSource::numberOfRows
 */
static size_t numberOfRows(const TableView *tableView) {

  StatsViewController *this = tableView->dataSource.self;

  size_t i;
  const KillsByWeapon *w = this->stats.killsByWeapon;
  for (i = 0; i < lengthof(this->stats.killsByWeapon); i++, w++) {
    if (Str_Length(w->weapon) == 0) {
      break;
    }
  }

  return i;
}

#pragma mark - TableViewDelegate

/**
 * @see TableViewDelegate::cellForColumnAndRow
 */
static TableCellView *cellForColumnAndRow(const TableView *tableView, const TableColumn *column, size_t row) {

  StatsViewController *this = tableView->dataSource.self;

  const KillsByWeapon *w = &this->stats.killsByWeapon[row];

  TableCellView *cell = $(alloc(TableCellView), initWithFrame, NULL);

  if (Str_Compare(column->identifier, columnWeapon) == 0) {
    $(cell->text, setText, w->weapon);
  } else if (Str_Compare(column->identifier, columnFrags) == 0) {
    $(cell->text, setText, va("%d", w->frags));
  }

  return cell;
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  StatsViewController *this = (StatsViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("name", &this->name),
    MakeOutlet("rank", &this->rank),
    MakeOutlet("points", &this->points),
    MakeOutlet("frags", &this->frags),
    MakeOutlet("fragsCaption", &this->fragsCaption),
    MakeOutlet("deaths", &this->deaths),
    MakeOutlet("kd", &this->kd),
    MakeOutlet("time", &this->time),
    MakeOutlet("nemesis", &this->nemesis),
    MakeOutlet("weapons", &this->weapons)
  );

  $(self->view, awakeWithResourceName, "ui/home/StatsViewController.json");
  $(self->view, resolve, outlets);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/home/StatsViewController.css");
  assert(self->view->stylesheet);

  $(this->fragsCaption->text, setText, GAME_FRAGS_NAME);

  if (!GAME_RESULTS) {
    $(((View *) this->points)->superview, removeFromSuperview);
    this->points = NULL;
  }

  $(this->weapons, addColumnWithIdentifier, columnWeapon);
  $(this->weapons, addColumnWithIdentifier, columnFrags);

  this->weapons->dataSource.numberOfRows = numberOfRows;
  this->weapons->dataSource.self = this;

  this->weapons->delegate.cellForColumnAndRow = cellForColumnAndRow;
  this->weapons->delegate.self = this;
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  StatsViewController *this = (StatsViewController *) self;

  if (event->type == MVC_NOTIFICATION_EVENT) {
    if (event->user.code == NOTIFICATION_STATS_FETCHED) {
      StatsResponse *s = &this->stats;

      *s = pendingStatsResponse;

      $(this->name->text, setText, cgi.GetCvarString("name"));
      $(this->rank->text, setText, s->rank ? va("#%d", s->rank) : "—");
      if (this->points) {
        $(this->points->text, setText, s->points ? va("%d", s->points) : "—");
      }
      $(this->frags->text, setText, s->frags ? va("%d", s->frags) : "—");
      $(this->deaths->text, setText, s->deaths ? va("%d", s->deaths) : "—");

      const double kd = s->deaths > 0 ? (double) s->frags / s->deaths : (double) s->frags;
      $(this->kd->text, setText, s->frags ? va("%.2f", kd) : "—");

      $(this->time->text, setText, formatTime(s->timePlayed));
      $(this->nemesis->text, setText, s->nemesis.name[0] ? s->nemesis.name : "—");

      $(this->weapons, reloadData);
    }
  }

  return super(ViewController, self, respondToEvent, event);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  StatsViewController *this = (StatsViewController *) self;

  fetchStats(this);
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
 * @fn Class *StatsViewController::_StatsViewController(void)
 * @memberof StatsViewController
 */
Class *_StatsViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "StatsViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(StatsViewController),
      .interfaceSize = sizeof(StatsViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
