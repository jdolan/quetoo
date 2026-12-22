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
#include "bg_flight.h"

#include "AcesBotCollectionItemView.h"
#include "AcesCreateServerViewController.h"
#include "MapListCollectionItemView.h"

#define _Class _AcesCreateServerViewController

/**
 * @brief The time, the season and the weather that the Time, Wind and Sky boxes offer: each
 * Select's options, and the keys of the map list entry that each writes for every map and scenario
 * selected. Each Select's first option, Scenario, writes none, so that the scenario's own setting
 * holds, or the map's, or the built-in default.
 * @remarks The times are local solar time, at which the sun is due south at noon: early morning and
 * late afternoon are a low sun in winter, and evening is the golden hour in summer and dark in winter.
 * A cloud height sets the clouds' bases and tops together, so that the tops are never beneath the
 * bases, where no cloud forms. A precipitation sets the rain, the snow and the ash together, so that
 * rain over a winter scenario stops its snow. The wind blows from the point that its Select names,
 * toward the yaw that `wind_angle` keeps: 0 is east, and so from the west.
 */
static const struct {
  const char *select;
  struct {
    const char *title, *keys;
  } options[8];
} worldSettings[] = {
  { "time", {
    { "Early morning", "\ttime 07:30\n" },
    { "Late morning", "\ttime 10:30\n" },
    { "Early afternoon", "\ttime 13:30\n" },
    { "Late afternoon", "\ttime 16:30\n" },
    { "Evening", "\ttime 19:00\n" },
    { "Night", "\ttime 23:00\n" },
  } },
  { "timeRate", {
    { "Stopped", "\ttime_rate 0\n" },
    { "Real time", "\ttime_rate 1\n" },
    { "Twice as fast", "\ttime_rate 2\n" },
    { "Ten times as fast", "\ttime_rate 10\n" },
    { "An hour a minute", "\ttime_rate 60\n" },
  } },
  { "season", {
    { "Spring", "\tseason spring\n" },
    { "Summer", "\tseason summer\n" },
    { "Autumn", "\tseason autumn\n" },
    { "Winter", "\tseason winter\n" },
  } },
  { "moon", {
    { "New", "\tmoon new\n" },
    { "First quarter", "\tmoon first\n" },
    { "Full", "\tmoon full\n" },
    { "Last quarter", "\tmoon last\n" },
  } },
  { "windSpeed", {
    { "Calm", "\twind_speed 0\n" },
    { "Light", "\twind_speed 3\n" },
    { "Moderate", "\twind_speed 6\n" },
    { "Fresh", "\twind_speed 9\n" },
    { "Strong", "\twind_speed 12\n" },
  } },
  { "windFrom", {
    { "North", "\twind_angle 270\n" },
    { "Northeast", "\twind_angle 225\n" },
    { "East", "\twind_angle 180\n" },
    { "Southeast", "\twind_angle 135\n" },
    { "South", "\twind_angle 90\n" },
    { "Southwest", "\twind_angle 45\n" },
    { "West", "\twind_angle 0\n" },
    { "Northwest", "\twind_angle 315\n" },
  } },
  { "windGust", {
    { "None", "\twind_gust 0\n" },
    { "Light", "\twind_gust 1\n" },
    { "Moderate", "\twind_gust 2.5\n" },
    { "Strong", "\twind_gust 4\n" },
  } },
  { "windTurbulence", {
    { "None", "\twind_turbulence 0\n" },
    { "Light", "\twind_turbulence 0.5\n" },
    { "Moderate", "\twind_turbulence 1\n" },
    { "Strong", "\twind_turbulence 2\n" },
  } },
  { "clouds", {
    { "Clear", "\tclouds 0\n" },
    { "Few", "\tclouds 0.2\n" },
    { "Scattered", "\tclouds 0.4\n" },
    { "Broken", "\tclouds 0.65\n" },
  } },
  { "cloudHeight", {
    { "Low", "\tcloud_base 800\n\tcloud_top 1500\n" },
    { "Medium", "\tcloud_base 1300\n\tcloud_top 2100\n" },
    { "High", "\tcloud_base 2000\n\tcloud_top 2800\n" },
    { "Towering", "\tcloud_base 1200\n\tcloud_top 3500\n" },
  } },
  { "overcast", {
    { "None", "\tovercast 0\n" },
    { "Partial", "\tovercast 0.5\n" },
    { "Full", "\tovercast 1\n" },
  } },
  { "precipitation", {
    { "None", "\train 0\n\tsnow 0\n\tash 0\n" },
    { "Light rain", "\train 0.15\n\tsnow 0\n\tash 0\n" },
    { "Rain", "\train 0.35\n\tsnow 0\n\tash 0\n" },
    { "Heavy rain", "\train 0.7\n\tsnow 0\n\tash 0\n" },
    { "Light snow", "\train 0\n\tsnow 0.15\n\tash 0\n" },
    { "Snow", "\train 0\n\tsnow 0.3\n\tash 0\n" },
    { "Heavy snow", "\train 0\n\tsnow 0.6\n\tash 0\n" },
    { "Falling ash", "\train 0\n\tsnow 0\n\tash 0.35\n" },
  } },
};

/**
 * @brief The realism that the Realism box offers: each Select, and the key of the map list entry
 * that it writes, which outranks the scenario's, as the server's `g_allow*` does. Scenario writes
 * none, so that the scenario's own holds, or the map's, or the built-in default, which allows it.
 */
static const struct {
  const char *select, *key;
} realismSettings[] = {
  { "allowChart", "allow_chart" },
  { "allowIcons", "allow_icons" },
  { "allowAutoLevel", "allow_auto_level" },
  { "allowAutoMixture", "allow_auto_mixture" },
  { "allowAutoRadiator", "allow_auto_radiator" },
};

/**
 * @brief The limits that the Game box sets, each of which defers to the level until it is set. The
 * game registers them as a server starts, so the menu registers them first, that its fields may
 * show them, and the game adopts them.
 */
static const char *limits[] = { "g_timeLimit", "g_scoreLimit", "g_objectiveLimit" };

#pragma mark - Private

/**
 * @return The bot of the roster named `name`, or `NULL`.
 */
static const AcesBotInfo *botNamed(const AcesCreateServerViewController *self, const char *name) {

  for (size_t i = 0; i < self->numBots; i++) {
    if (!Str_CaseCompare(self->bots[i].name, name)) {
      return &self->bots[i];
    }
  }

  return NULL;
}

/**
 * @brief Loads each bot's team and the title of the aircraft that it flies first, the first of its
 * `aircraft`, from the roster, `ai.lst`, which the bot lists load for the rest.
 */
static void loadBots(AcesCreateServerViewController *self) {

  void *buffer;
  if (cgi.LoadFile("ai.lst", &buffer) == -1) {
    return;
  }

  List *entities = cgi.LoadEntities(buffer);
  cgi.FreeFile(buffer);

  self->bots = calloc(Maxi(1, (int32_t) entities->count), sizeof(AcesBotInfo));
  assert(self->bots);

  for (const ListNode *node = entities->head; node; node = node->next) {
    const Entity *e = node->element;

    AcesBotInfo *bot = &self->bots[self->numBots];

    Str_Copy(bot->name, cgi.EntityValue(e, "name")->string, sizeof(bot->name));
    if (*bot->name == '\0') {
      continue;
    }

    bot->centralPowers = !Str_CaseCompare(cgi.EntityValue(e, "team")->string, "Central Powers");

    // the first of its aircraft, as <aircraft>/<livery>
    char aircraft[MAX_QPATH];
    Str_Copy(aircraft, cgi.EntityValue(e, "aircraft")->string, sizeof(aircraft));

    char *end = aircraft + strcspn(aircraft, "/ \t");
    *end = '\0';

    const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex(aircraft));
    if (*aircraft && !Str_CaseCompare(a->name, aircraft)) {
      Str_Copy(bot->aircraft, a->title, sizeof(bot->aircraft));
    }

    self->numBots++;
  }

  for (const ListNode *node = entities->head; node; node = node->next) {
    cgi.FreeEntity(node->element);
  }

  release(entities);
}

/**
 * @brief Shows the bots of one team in `list`, the most skilled first.
 */
static void showTeam(AcesCreateServerViewController *self, AiCollectionView *list, bool centralPowers) {

  String *names = str("");
  assert(names);

  for (size_t i = list->numAi; i > 0; i--) {
    const AiItemInfo *info = &list->ai[i - 1];
    const AcesBotInfo *bot = botNamed(self, info->name);

    if (bot && bot->centralPowers == centralPowers) {
      $(names, appendFormat, "%s%s", names->length ? " " : "", info->name);
    }
  }

  $(list, setNames, names->chars);
  release(names);
}

/**
 * @return The number of bots selected, of both teams.
 */
static size_t numSelectedBots(const AcesCreateServerViewController *self) {

  size_t count = 0;

  const CollectionView *lists[] = { (CollectionView *) self->entente, (CollectionView *) self->centralPowers };
  for (size_t i = 0; i < lengthof(lists); i++) {
    Array *selection = $(lists[i], selectionIndexPaths);
    count += selection->count;
    release(selection);
  }

  return count;
}

/**
 * @brief Shows `count` bots in the Bots field, and asks the server for as many, and the player.
 */
static void setBotCount(AcesCreateServerViewController *self, size_t count) {

  $(self->aiCount, setAttributedText, va("%zu", count));
  cgi.SetCvarInteger("sv_minClients", (int32_t) count + 1);
}

/**
 * @brief Selects `count` bots at random, by turns from each team, that the teams are even.
 */
static void selectBots(AcesCreateServerViewController *self, size_t count) {

  CollectionView *lists[] = { (CollectionView *) self->entente, (CollectionView *) self->centralPowers };

  size_t *candidates[lengthof(lists)];
  size_t numCandidates[lengthof(lists)];

  for (size_t i = 0; i < lengthof(lists); i++) {
    $(lists[i], deselectAll);

    numCandidates[i] = lists[i]->dataSource.numberOfItems(lists[i]);

    candidates[i] = calloc(Maxi(1, (int32_t) numCandidates[i]), sizeof(size_t));
    assert(candidates[i]);

    for (size_t j = 0; j < numCandidates[i]; j++) {
      candidates[i][j] = j;
    }
  }

  size_t team = Randomu() % lengthof(lists);

  for (size_t picked = 0; picked < count && (numCandidates[0] || numCandidates[1]); team ^= 1) {
    if (numCandidates[team]) {
      const size_t j = Randomu() % numCandidates[team];

      IndexPath *indexPath = $(alloc(IndexPath), initWithIndex, candidates[team][j]);
      $(lists[team], selectItemAtIndexPath, indexPath);
      release(indexPath);

      candidates[team][j] = candidates[team][--numCandidates[team]];
      picked++;
    }
  }

  for (size_t i = 0; i < lengthof(lists); i++) {
    free(candidates[i]);
  }
}

/**
 * @brief FsEnumerator for the maps that the map Select offers: those made for aces.
 */
static void enumerateMaps(const char *path, void *data) {

  AcesCreateServerViewController *self = data;

  MapListItemInfo info;
  memset(&info, 0, sizeof(info));

  if (Cg_LoadMapListItemInfo(path, NULL, &info) && GameInfo_HasMap(&cgameInfo, info.games)) {

    char *map = strdup(path);
    assert(map);

    $(self->maps, add, map);
    $(self->map, addOption, info.message, (ident) map);
  }
}

#pragma mark - Delegates

/**
 * @brief CollectionViewDelegate for the bot lists: each bot as a card.
 */
static CollectionItemView *itemForBot(const CollectionView *collectionView, const IndexPath *indexPath) {

  const AcesCreateServerViewController *this = collectionView->delegate.self;

  const AiItemInfo *info = collectionView->dataSource.objectForItemAtIndexPath(collectionView, indexPath);
  const AcesBotInfo *bot = botNamed(this, info->name);

  AcesBotCollectionItemView *item = $(alloc(AcesBotCollectionItemView), initWithFrame, NULL);
  assert(item);

  $(item, setBot, info->name, bot ? bot->aircraft : NULL, info->skill);

  return (CollectionItemView *) item;
}

/**
 * @brief CollectionViewDelegate for the bot lists, which counts the bots selected, of both teams.
 */
static void botsDidModifySelection(CollectionView *collectionView, const Array *selectionIndexPaths) {

  AcesCreateServerViewController *this = collectionView->delegate.self;

  setBotCount(this, numSelectedBots(this));
}

/**
 * @brief TextViewDelegate for the Bots field, which selects as many bots, of both teams. An empty
 * field defers to the level, and selects none.
 */
static void aiCountDidEndEditing(TextView *textView) {

  AcesCreateServerViewController *this = textView->delegate.self;

  const String *string = (String *) textView->attributedText;
  if (string->length) {
    const size_t available = this->entente->numAi;
    const size_t count = Mini(Maxi(0, atoi(string->chars)), (int32_t) available);

    selectBots(this, count);
    setBotCount(this, count);
  } else {
    $((CollectionView *) this->entente, deselectAll);
    $((CollectionView *) this->centralPowers, deselectAll);

    cgi.SetCvarString("sv_minClients", "0");
    $(textView, setDefaultText, NULL);
  }
}

/**
 * @brief SelectDelegate for the map Select, which shows the scenarios of the map that it names.
 */
static void didSelectMap(Select *select, Option *option) {

  AcesCreateServerViewController *this = select->delegate.self;

  $(this->mapList, setMap, option ? option->value : NULL);
}

/**
 * @brief Appends the keys of the time, the season, the weather and the realism chosen in `view` to
 * `entry`.
 */
static void appendSelectedKeys(const View *view, String *entry) {

  for (size_t i = 0; i < lengthof(worldSettings); i++) {
    const Select *select = (Select *) $(view, descendantWithIdentifier, worldSettings[i].select);
    assert(select);

    const Option *option = $(select, selectedOption);
    if (option && option->value) {
      $(entry, appendCharacters, (const char *) option->value);
    }
  }

  for (size_t i = 0; i < lengthof(realismSettings); i++) {
    const Select *select = (Select *) $(view, descendantWithIdentifier, realismSettings[i].select);
    assert(select);

    const Option *option = $(select, selectedOption);
    if (option && option->value) {
      $(entry, appendFormat, "\t%s %s\n", realismSettings[i].key, (const char *) option->value);
    }
  }
}

/**
 * @brief ButtonDelegate for the Create button, which writes the maps and scenarios selected to the
 * map list, each with the bots selected and the settings chosen, and plays the first.
 */
static void createServer(Button *button) {

  AcesCreateServerViewController *this = button->delegate.self;

  PointerArray *selectedMaps = $((MapListCollectionView *) this->mapList, selectedMaps);
  if (selectedMaps->count == 0) {
    cgi.Print("No maps selected\n");
    release(selectedMaps);
    return;
  }

  String *ai = str("");
  assert(ai);

  AiCollectionView *lists[] = { this->entente, this->centralPowers };
  for (size_t i = 0; i < lengthof(lists); i++) {
    PointerArray *selectedAi = $(lists[i], selectedAi);
    for (size_t j = 0; j < selectedAi->count; j++) {
      const AiItemInfo *info = $(selectedAi, get, j);
      $(ai, appendFormat, "%s%s", ai->length ? " " : "", info->name);
    }
    release(selectedAi);
  }

  String *string = str("");
  assert(string);

  for (size_t i = 0; i < selectedMaps->count; i++) {
    const MapListItemInfo *info = $(selectedMaps, get, i);

    char name[MAX_QPATH];
    StripExtension(Basename(info->mapname), name, sizeof(name));

    // a scenario's tile plays its map with the scenario, which the entry names
    $(string, appendFormat, "{\n\tname %s\n", name);

    if (*info->scenario) {
      $(string, appendFormat, "\tscenario %s\n", info->scenario);
    }

    if (ai->length) {
      $(string, appendFormat, "\tai \"%s\"\n", ai->chars);
    }

    appendSelectedKeys(((ViewController *) this)->view, string);

    $(string, appendCharacters, "}\n");
  }

  File *file = cgi.OpenFileWrite(MAP_LIST_UI);
  if (file) {
    if (cgi.WriteFile(file, string->chars, string->length, 1) == -1) {
      Cg_Warn("Failed to write %s\n", MAP_LIST_UI);
    }

    cgi.CloseFile(file);

    cgi.SetCvarInteger("sv_practice", 0);
    cgi.SetCvarString("sv_mapList", MAP_LIST_UI);
    cgi.Cbuf("nextMap");
  } else {
    Cg_Warn("Failed to create %s\n", MAP_LIST_UI);
  }

  release(string);
  release(ai);
  release(selectedMaps);
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AcesCreateServerViewController *this = (AcesCreateServerViewController *) self;

  release(this->maps);
  free(this->bots);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  AcesCreateServerViewController *this = (AcesCreateServerViewController *) self;

  for (size_t i = 0; i < lengthof(limits); i++) {
    cgi.AddCvar(limits[i], "default", CVAR_SERVER_INFO, NULL);
  }

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("aiCount", &this->aiCount),
    MakeOutlet("entente", &this->entente),
    MakeOutlet("centralPowers", &this->centralPowers),
    MakeOutlet("map", &this->map),
    MakeOutlet("mapList", &this->mapList),
    MakeOutlet("create", &this->create)
  );

  $(self->view, awakeWithResourceName, "ui/play/AcesCreateServerViewController.json");
  $(self->view, resolve, outlets);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/play/AcesCreateServerViewController.css");
  assert(self->view->stylesheet);

  loadBots(this);

  AiCollectionView *lists[] = { this->entente, this->centralPowers };
  for (size_t i = 0; i < lengthof(lists); i++) {
    CollectionView *list = (CollectionView *) lists[i];

    list->delegate.self = this;
    list->delegate.itemForObjectAtIndexPath = itemForBot;
    list->delegate.didModifySelection = botsDidModifySelection;

    showTeam(this, lists[i], lists[i] == this->centralPowers);
  }

  const Cvar *svMinClients = cgi.GetCvar("sv_minClients");
  if (svMinClients && Str_Compare(svMinClients->string, "default")) {
    $(this->aiCount, setDefaultText, va("%d", Maxi(0, svMinClients->integer - 1)));
  }

  this->aiCount->delegate.self = this;
  this->aiCount->delegate.didEndEditing = aiCountDidEndEditing;

  this->maps = $(alloc(PointerArray), initWithDestroy, free);
  assert(this->maps);

  $(this->map, addOption, "All maps", NULL);
  cgi.EnumerateFiles("maps/*.bsp", enumerateMaps, this);
  $(this->map, selectOptionWithValue, NULL);

  this->map->delegate.self = this;
  this->map->delegate.didSelectOption = didSelectMap;

  for (size_t i = 0; i < lengthof(worldSettings); i++) {
    Select *select = (Select *) $(self->view, descendantWithIdentifier, worldSettings[i].select);
    assert(select);

    $(select, addOption, "Scenario", NULL);

    for (size_t j = 0; j < lengthof(worldSettings[i].options) && worldSettings[i].options[j].title; j++) {
      $(select, addOption, worldSettings[i].options[j].title, (ident) worldSettings[i].options[j].keys);
    }

    $(select, selectOptionWithValue, NULL);
  }

  for (size_t i = 0; i < lengthof(realismSettings); i++) {
    Select *select = (Select *) $(self->view, descendantWithIdentifier, realismSettings[i].select);
    assert(select);

    $(select, addOption, "Scenario", NULL);
    $(select, addOption, "Allowed", (ident) "1");
    $(select, addOption, "Forbidden", (ident) "0");

    $(select, selectOptionWithValue, NULL);
  }

  this->create->delegate.self = this;
  this->create->delegate.didClick = createServer;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
}

/**
 * @fn Class *AcesCreateServerViewController::_AcesCreateServerViewController(void)
 * @memberof AcesCreateServerViewController
 */
Class *_AcesCreateServerViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {

    // the layout names it, so it must be loaded before the layout is
    _AcesMapListCollectionView();

    clazz = _initialize(&(const ClassDef) {
      .name = "AcesCreateServerViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(AcesCreateServerViewController),
      .interfaceSize = sizeof(AcesCreateServerViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
