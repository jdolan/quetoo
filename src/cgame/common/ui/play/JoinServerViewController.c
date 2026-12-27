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

#include "JoinServerViewController.h"
#include "CvarToggleSwitch.h"
#include "CvarSlider.h"

static const char *columnServer = "Server";
static const char *columnGame = "Game";
static const char *columnMap = "Map";
static const char *columnPlayers = "Players";
static const char *columnPing = "Ping";

/**
 * @brief Stands in for a detail field the selected server did not report.
 */
static const char *unsetValue = "—";

/**
 * @brief A ping the client never got an answer for.
 * @details `Cl_ParseServerInfo` clamps the measured round trip to 999, so 999
 * is the timeout sentinel rather than a latency. Reading it as "slow but
 * joinable" is the wrong story, so it renders unset and sorts last.
 */
#define JOIN_PING_UNANSWERED 999

static Cvar *cg_joinServerHideEmpty;
static Cvar *cg_joinServerHideBots;

static JoinServerViewController *sortingJoinServerViewController;

#define _Class _JoinServerViewController

static const ClientServerInfo *serverAtIndex(const PointerArray *servers, size_t index) {

  if (servers == NULL || index >= servers->count) {
    return NULL;
  }

  return $(servers, get, index);
}

/**
 * @brief Whether `addr` names a selected server, as opposed to the zeroed
 * address that stands for no selection.
 */
static bool isSelectable(const NetAddr *addr) {
  return addr->addr || addr->port;
}

/**
 * @brief Whether `a` and `b` are the same server, by address and port.
 * @remarks `Net_CompareNetaddr` lives in the engine's socket layer, which the
 * modules do not link, so the fields are compared directly.
 */
static bool sameAddr(const NetAddr *a, const NetAddr *b) {
  return a->addr == b->addr && a->port == b->port;
}

/**
 * @brief Returns the selected server, by address rather than by row index, so
 * that the selection survives a re-sort and a refresh.
 */
static const ClientServerInfo *selectedServer(const JoinServerViewController *self) {

  if (self->servers == NULL || !isSelectable(&self->selectedAddr)) {
    return NULL;
  }

  for (size_t i = 0; i < self->servers->count; i++) {
    const ClientServerInfo *server = $(self->servers, get, i);
    if (sameAddr(&server->addr, &self->selectedAddr)) {
      return server;
    }
  }

  return NULL;
}

static void setLabelText(Label *label, const char *text) {
  $(label->text, setText, text && *text ? text : NULL);
}

/**
 * @brief The colour threshold and the quick join threshold are the same
 * number, so that moving the slider visibly splits the list.
 */
static int32_t maxPing(void) {
  return Clampf(cg_quickJoinMaxPing->integer, 1, 999);
}

/**
 * @brief True when the client never got an answer from this server.
 */
static bool pingUnanswered(const ClientServerInfo *server) {
  return server->ping <= 0 || server->ping >= JOIN_PING_UNANSWERED;
}

/**
 * @brief Formats a server address for display.
 * @details `Net_NetaddrToString` lives in the engine's socket layer, which
 * the modules do not link, so the dotted quad is read straight out of the
 * network byte order the address is stored in - no host byte order
 * assumption.
 */
static const char *addressLabel(const NetAddr *addr) {

  const uint8_t *ip = (const uint8_t *) &addr->addr;
  const uint8_t *port = (const uint8_t *) &addr->port;

  return va("%u.%u.%u.%u:%u", ip[0], ip[1], ip[2], ip[3],
            (uint32_t) port[0] << 8 | port[1]);
}

static const char *sourceLabel(const ClientServerInfo *server) {

  switch (server->source) {
    case SERVER_SOURCE_INTERNET:
      return "Internet";
    case SERVER_SOURCE_USER:
      return "User";
    case SERVER_SOURCE_BCAST:
      return "LAN";
  }

  return unsetValue;
}

/**
 * @return The server's map, and the scenario whose entities overlay it, if it plays one: the
 * scenario's title, where its file is installed, else its name beside the map's.
 */
static const char *mapAndScenario(const ClientServerInfo *server) {

  if (*server->scenario) {
    static char title[MAX_STRING_CHARS];
    if (cgi.ScenarioTitle(va("maps/%s.bsp", server->name), server->scenario, title, sizeof(title))) {
      return title;
    }
    return va("%s (%s)", server->name, server->scenario);
  }

  return server->name;
}

#pragma mark - Details pane

/**
 * @brief Shows or hides everything in the details pane that only means
 * something once a server is selected.
 */
static void setDetailsPopulated(JoinServerViewController *self, const bool populated) {

  $((View *) self->hintLabel, setVisibility,
    populated ? ViewVisibilityHidden : ViewVisibilityVisible);
  $(self->detailGrid, setVisibility, populated ? ViewVisibilityVisible : ViewVisibilityHidden);
}

/**
 * @brief Shows the selected server's mapshot, its scenario's if it has any, when its map is installed
 * locally.
 */
static void refreshMapshot(JoinServerViewController *self, const ClientServerInfo *server) {

  bool found = false;

  if (server && *server->name) {
    List *mapshots = cgi.Mapshots(server->name, server->scenario);
    found = mapshots->count > 0;
    release(mapshots);
  }

  $(self->mapshotView, setMap, found ? server->name : NULL, found ? server->scenario : NULL);
  $((View *) self->mapshotView, setVisibility, found ? ViewVisibilityVisible : ViewVisibilityHidden);
}

/**
 * @brief Repopulates the details pane from the current selection.
 */
static void refreshDetails(JoinServerViewController *self) {

  const ClientServerInfo *server = selectedServer(self);

  setDetailsPopulated(self, server != NULL);
  refreshMapshot(self, server);

  if (server == NULL) {
    setLabelText(self->hostnameLabel, "Select a server");
    setLabelText(self->addressLabel, NULL);
    $((View *) self->connectButton, setVisibility, ViewVisibilityHidden);
    return;
  }

  setLabelText(self->hostnameLabel, *server->hostname ? server->hostname : unsetValue);
  setLabelText(self->addressLabel, addressLabel(&server->addr));

  setLabelText(self->sourceLabel, sourceLabel(server));
  setLabelText(self->mapLabel, *server->name ? mapAndScenario(server) : unsetValue);
  setLabelText(self->gameplayLabel, *server->gameplay ? server->gameplay : unsetValue);
  setLabelText(self->movementLabel, *server->movement ? server->movement : unsetValue);
  setLabelText(self->playersLabel, va("%d / %d", server->clients, server->maxClients));
  setLabelText(self->pingLabel, pingUnanswered(server) ? unsetValue : va("%d ms", server->ping));

  $((View *) self->connectButton, setVisibility, ViewVisibilityVisible);
}

/**
 * @brief Restores the selection after a sort or a refresh.
 * @details The selection is held by address, so a re-sort keeps the same
 * server rather than the same row. When the selected server has gone from the
 * list entirely, the details pane empties rather than jumping to another one.
 */
static void restoreSelection(JoinServerViewController *self) {

  TableView *tableView = self->serversTableView;

  ssize_t index = -1;
  const size_t count = self->servers ? self->servers->count : 0;
  for (size_t row = 0; row < count; row++) {
    const ClientServerInfo *server = $(self->servers, get, row);
    if (sameAddr(&server->addr, &self->selectedAddr)) {
      index = (ssize_t) row;
      break;
    }
  }

  if (index < 0) {
    memset(&self->selectedAddr, 0, sizeof(self->selectedAddr));
  }

  $(tableView, deselectAll);

  if (index >= 0) {
    $(tableView, selectRowAtIndex, (size_t) index);
  }

  refreshDetails(self);
}

/**
 * @brief Returns a new list of the known servers of this product that the filters do not hide.
 * @details The master lists this product's alone, but a server on the local network answers whoever asks.
 */
static PointerArray *filteredServers(void) {

  PointerArray *filtered = $(alloc(PointerArray), init);

  const PointerArray *servers = cgi.Servers();
  const size_t count = servers ? servers->count : 0;

  Cg_Debug("%d servers known to the client\n", (int32_t) count);

  uint32_t hidden = 0;

  for (size_t i = 0; i < count; i++) {
    ClientServerInfo *server = $(servers, get, i);

    if (server->product[0] && Str_Compare(server->product, GAME_PRODUCT)) {
      Cg_Debug("Hiding %s: a server of %s\n", server->hostname, server->product);

      hidden++;
      continue;
    }

    const int32_t clients = cg_joinServerHideBots->value ? server->clients - server->bots : server->clients;

    if (clients == 0 && (cg_joinServerHideEmpty->value || cg_joinServerHideBots->value)) {
      Cg_Debug("Hiding %s: %d clients, %d bots, hide_empty %d, hide_bots %d\n",
               server->hostname, server->clients, server->bots,
               cg_joinServerHideEmpty->integer, cg_joinServerHideBots->integer);

      hidden++;
      continue;
    }

    $(filtered, add, server);
  }

  Cg_Debug("Showing %d servers, %u hidden by filters\n", (int32_t) filtered->count, hidden);

  return filtered;
}

/**
 * @brief True if `servers` holds `server`.
 */
static bool containsServer(const PointerArray *servers, const ClientServerInfo *server) {

  for (size_t i = 0; i < servers->count; i++) {
    if ($(servers, get, i) == server) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Shows the new values of the servers in the list, in the order they are in.
 * @details A poll changes each server's ping about once per second, and a table that sorts
 * again on each change moves the rows under the pointer. The rows are therefore sorted only when
 * the list itself changes.
 */
static void updateServers(JoinServerViewController *self) {

  if (!self->servers) {
    $(self, reloadServers);
    return;
  }

  PointerArray *servers = filteredServers();

  bool changed = servers->count != self->servers->count;
  for (size_t i = 0; i < servers->count && !changed; i++) {
    changed = !containsServer(self->servers, $(servers, get, i));
  }

  release(servers);

  if (changed) {
    $(self, reloadServers);
  } else {
    $(self->serversTableView, reloadData);
    restoreSelection(self);
  }
}

#pragma mark - Delegates

static void didToggleHideBots(Checkbox *checkbox) {

  cvarToggleSwitchDidToggle(checkbox);

  $((JoinServerViewController *) checkbox->delegate.self, reloadServers);
}

static void didToggleHideEmpty(Checkbox *checkbox) {

  cvarToggleSwitchDidToggle(checkbox);

  $((JoinServerViewController *) checkbox->delegate.self, reloadServers);
}

/**
 * @brief SliderDelegate for the max ping slider.
 * @details CvarSlider writes the cvar in its own `setValue`; the delegate
 * slot is free, and is what repaints the ping column against the new
 * threshold.
 */
static void didSetMaxPing(Slider *slider, double value) {

  (void) value;

  JoinServerViewController *this = slider->delegate.self;

  $(this->serversTableView, reloadData);
}

/**
 * @brief ButtonDelegate for Quick Join.
 * @description Selects a server based on minimum ping and maximum players
 * with a bit of lovely random thrown in. Any server that matches the
 * criteria will be weighted by how much "better" they are by how much lower
 * their ping is and how many more players there are.
 */
static void didClickQuickJoin(Button *button) {

  JoinServerViewController *this = button->delegate.self;

  const int32_t maxPingValue = maxPing();
  const int32_t minClients = Clampf(cg_quickJoinMinClients->integer, 0, MAX_CLIENTS);

  uint32_t totalWeight = 0;

  const size_t count = this->servers ? this->servers->count : 0;

  for (size_t i = 0; i < count; i++) {
    const ClientServerInfo *server = $(this->servers, get, i);

    int32_t weight = 1;

    if (!(server->clients < minClients || server->clients >= server->maxClients)) {
      // more weight for more populated servers
      weight += (server->clients - minClients) * 5;

      // more weight for lower ping servers
      weight += (maxPingValue - server->ping) / 10;

      if (server->ping > maxPingValue) { // one third weight for high ping servers
        weight /= 3;
      }
    }

    totalWeight += max(weight, 1);
  }

  if (totalWeight == 0) {
    return;
  }

  const uint32_t randomWeight = RandomRangeu(0, totalWeight);
  uint32_t currentWeight = 0;

  for (size_t i = 0; i < count; i++) {
    const ClientServerInfo *server = $(this->servers, get, i);

    int32_t weight = 1;

    if (server->ping > maxPingValue ||
      server->clients < minClients ||
      server->clients >= server->maxClients) {

      weight = 0;
    } else {
      // more weight for more populated servers
      weight += server->clients - minClients;

      // more weight for lower ping servers
      weight += (maxPingValue - server->ping) / 20;
    }

    currentWeight += weight;

    if (currentWeight > randomWeight) {
      cgi.Connect(&server->addr);
      break;
    }
  }
}

/**
 * @brief ButtonDelegate for the Refresh button.
 */
static void didClickRefresh(Button *button) {
  cgi.GetServers();
}

/**
 * @brief ButtonDelegate for the Connect button.
 * @details Connect acts on the details pane's server, which is the selection
 * held by hostname - not on whatever row happens to be at the selected index.
 */
static void didClickConnect(Button *button) {

  JoinServerViewController *this = button->delegate.self;

  const ClientServerInfo *server = selectedServer(this);
  if (server) {
    cgi.Connect(&server->addr);
  }
}

#pragma mark - TableViewDataSource

static size_t numberOfRows(const TableView *tableView) {

  const JoinServerViewController *this = tableView->dataSource.self;

  return this->servers ? this->servers->count : 0;
}

#pragma mark - TableViewDelegate

static TableCellView *cellForColumnAndRow(const TableView *tableView, const TableColumn *column, size_t row) {

  const JoinServerViewController *this = tableView->dataSource.self;

  ClientServerInfo *server = (ClientServerInfo *) serverAtIndex(this->servers, row);
  assert(server);

  TableCellView *cell = $(alloc(TableCellView), initWithFrame, NULL);

  if (Str_Length(server->error)) {
    if (Str_Compare(column->identifier, columnServer) == 0) {
      $(cell->text, setText, server->error);
      $((View *) cell, addClassName, "error");
    }
    return cell;
  }

  if (Str_Compare(column->identifier, columnServer) == 0) {
    $(cell->text, setText, server->hostname);
  } else if (Str_Compare(column->identifier, columnGame) == 0) {
    $(cell->text, setText, server->game[0] ? server->game : unsetValue);
  } else if (Str_Compare(column->identifier, columnMap) == 0) {
    $(cell->text, setText, mapAndScenario(server));
  } else if (Str_Compare(column->identifier, columnPlayers) == 0) {
    $(cell->text, setText, va("%d / %d", server->clients, server->maxClients));
  } else if (Str_Compare(column->identifier, columnPing) == 0) {

    if (pingUnanswered(server)) {
      $(cell->text, setText, unsetValue);
      $((View *) cell, addClassName, "pingUnanswered");
    } else {
      $(cell->text, setText, va("%d ms", server->ping));

      const int32_t threshold = maxPing();
      if (server->ping > threshold) {
        $((View *) cell, addClassName, "pingOver");
      } else if (server->ping <= threshold / 2) {
        $((View *) cell, addClassName, "pingFast");
      }
    }
  }

  return cell;
}

static void didSetSortColumn(TableView *tableView) {
  $((JoinServerViewController *) tableView->delegate.self, reloadServers);
}

static void didSelectRowsAtIndexes(TableView *tableView, const IndexSet *indexes) {

  JoinServerViewController *this = tableView->delegate.self;

  if (indexes->count == 0) {
    return;
  }

  const ClientServerInfo *server = serverAtIndex(this->servers, indexes->indexes[0]);
  if (server == NULL) {
    return;
  }

  this->selectedAddr = server->addr;
  refreshDetails(this);

  const SDL_PropertiesID props = SDL_GetWindowProperties(((View *) tableView)->window);
  const SDL_Event *event = SDL_GetPointerProperty(props, "event", NULL);
  if (event && event->button.clicks == 2) {
    cgi.Connect(&server->addr);
  }
}

#pragma mark - Object

static void dealloc(Object *self) {

  JoinServerViewController *this = (JoinServerViewController *) self;

  release(this->servers);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  JoinServerViewController *this = (JoinServerViewController *) self;

  Checkbox *hideEmpty, *hideBots;
  Button *refresh, *quickJoin;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("servers", &this->serversTableView),
    MakeOutlet("serversEmpty", &this->emptyLabel),
    MakeOutlet("serverHostname", &this->hostnameLabel),
    MakeOutlet("serverAddress", &this->addressLabel),
    MakeOutlet("serverHint", &this->hintLabel),
    MakeOutlet("serverGrid", &this->detailGrid),
    MakeOutlet("serverSource", &this->sourceLabel),
    MakeOutlet("serverMap", &this->mapLabel),
    MakeOutlet("serverGamePlay", &this->gameplayLabel),
    MakeOutlet("serverMovement", &this->movementLabel),
    MakeOutlet("serverMapshot", &this->mapshotView),
    MakeOutlet("serverPlayers", &this->playersLabel),
    MakeOutlet("serverPing", &this->pingLabel),
    MakeOutlet("connect", &this->connectButton),
    MakeOutlet("quickJoin", &quickJoin),
    MakeOutlet("refresh", &refresh),
    MakeOutlet("hideEmpty", &hideEmpty),
    MakeOutlet("hideBots", &hideBots),
    MakeOutlet("maxPing", &this->maxPingSlider)
  );

  $(self->view, awakeWithResourceName, "ui/play/JoinServerViewController.json");
  $(self->view, resolve, outlets);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/play/JoinServerViewController.css");
  assert(self->view->stylesheet);

  $(this->serversTableView, addColumnWithIdentifier, columnServer);
  $(this->serversTableView, addColumnWithIdentifier, columnGame);
  $(this->serversTableView, addColumnWithIdentifier, columnMap);
  $(this->serversTableView, addColumnWithIdentifier, columnPlayers);
  $(this->serversTableView, addColumnWithIdentifier, columnPing);

  this->serversTableView->dataSource.numberOfRows = numberOfRows;
  this->serversTableView->dataSource.self = this;

  this->serversTableView->delegate.cellForColumnAndRow = cellForColumnAndRow;
  this->serversTableView->delegate.didSetSortColumn = didSetSortColumn;
  this->serversTableView->delegate.didSelectRowsAtIndexes = didSelectRowsAtIndexes;
  this->serversTableView->delegate.self = this;

  hideBots->delegate.didToggle = didToggleHideBots;
  hideBots->delegate.self = this;

  hideEmpty->delegate.didToggle = didToggleHideEmpty;
  hideEmpty->delegate.self = this;

  this->maxPingSlider->delegate.didSetValue = didSetMaxPing;
  this->maxPingSlider->delegate.self = this;
  $(this->maxPingSlider, setLabelFormat, "%g ms");

  refresh->delegate.didClick = didClickRefresh;
  refresh->delegate.self = this;

  this->connectButton->delegate.didClick = didClickConnect;
  this->connectButton->delegate.self = this;

  quickJoin->delegate.didClick = didClickQuickJoin;
  quickJoin->delegate.self = this;

  refreshDetails(this);
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  if (event->type == MVC_NOTIFICATION_EVENT) {
    if (event->user.code == NOTIFICATION_SERVER_PARSED) {
      $((JoinServerViewController *) self, reloadServers);
    } else if (event->user.code == NOTIFICATION_SERVER_PINGED) {
      updateServers((JoinServerViewController *) self);
    }
  }

  return super(ViewController, self, respondToEvent, event);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  JoinServerViewController *this = (JoinServerViewController *) self;

  $(this, reloadServers); // show what we already know at once, then ask the master again

  cgi.GetServers();
  cgi.PollServers(true);
}

/**
 * @see ViewController::viewWillDisappear(ViewController *)
 */
static void viewWillDisappear(ViewController *self) {

  cgi.PollServers(false);

  super(ViewController, self, viewWillDisappear);
}

#pragma mark - JoinServerViewController

/**
 * @brief Comparator for server sorting.
 */
static Order comparator(const ident a, const ident b) {

  JoinServerViewController *this = sortingJoinServerViewController;
  const TableColumn *sortColumn = this->serversTableView->sortColumn;

  // an unanswered server goes last, whichever way the ping column points
  if (sortColumn && Str_Compare(sortColumn->identifier, columnPing) == 0) {
    const bool leftUnanswered = pingUnanswered((const ClientServerInfo *) a);
    const bool rightUnanswered = pingUnanswered((const ClientServerInfo *) b);
    if (leftUnanswered != rightUnanswered) {
      return leftUnanswered ? OrderDescending : OrderAscending;
    }
  }

  if (sortColumn) {
    const ClientServerInfo *s0, *s1;

    switch (sortColumn->order) {
      case OrderAscending:
        s0 = a; s1 = b;
        break;
      case OrderDescending:
        s0 = b; s1 = a;
        break;
      default:
        return OrderSame;
    }

    int32_t cmp = 0;

    if (Str_Compare(sortColumn->identifier, columnServer) == 0) {
      cmp = Str_Compare(s0->hostname, s1->hostname);
    } else if (Str_Compare(sortColumn->identifier, columnGame) == 0) {
      cmp = Str_Compare(s0->game, s1->game);
    } else if (Str_Compare(sortColumn->identifier, columnMap) == 0) {
      cmp = Str_Compare(s0->name, s1->name) ?: Str_Compare(s0->scenario, s1->scenario);
    } else if (Str_Compare(sortColumn->identifier, columnPlayers) == 0) {
      cmp = s0->clients - s1->clients;
    } else if (Str_Compare(sortColumn->identifier, columnPing) == 0) {
      cmp = s0->ping - s1->ping;
    } else {
      assert(false);
    }

    return cmp < 0 ? OrderAscending : cmp > 0 ? OrderDescending : OrderSame;
  }

  return OrderSame;
}

/**
 * @fn void JoinServerViewController::reloadServers(JoinServerViewController *self)
 * @memberof JoinServerViewController
 */
static void reloadServers(JoinServerViewController *self) {

  release(self->servers);

  self->servers = filteredServers();

  sortingJoinServerViewController = self;
  $(self->servers, sort, comparator);
  sortingJoinServerViewController = NULL;

  $((View *) self->emptyLabel, setVisibility,
    self->servers->count > 0 ? ViewVisibilityHidden : ViewVisibilityVisible);
  $((View *) self->serversTableView, setVisibility,
    self->servers->count == 0 ? ViewVisibilityHidden : ViewVisibilityVisible);

  $(self->serversTableView, reloadData);

  restoreSelection(self);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;
  ((ViewControllerInterface *) clazz->interface)->viewWillDisappear = viewWillDisappear;

  ((JoinServerViewControllerInterface *) clazz->interface)->reloadServers = reloadServers;

  cg_joinServerHideEmpty = cgi.AddCvar("cg_joinServerHideEmpty", "0", CVAR_ARCHIVE, NULL);
  cg_joinServerHideBots = cgi.AddCvar("cg_joinServerHideBots", "0", CVAR_ARCHIVE, NULL);
}

/**
 * @fn Class *JoinServerViewController::_JoinServerViewController(void)
 * @memberof JoinServerViewController
 */
Class *_JoinServerViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "JoinServerViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(JoinServerViewController),
      .interfaceSize = sizeof(JoinServerViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
