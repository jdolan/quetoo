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
#include "cg_aces.h"

#include "AircraftModelView.h"
#include "RespawnViewController.h"

#define _Class _RespawnViewController

/**
 * @brief The liveries of the aircraft offered, by name, and the `aircraft` settings that they set, as
 * `<aircraft>/<livery>`, which the Options hold by reference.
 */
static char liveries[MAX_AIRCRAFT_LIVERIES][MAX_QPATH];
static char settings[MAX_AIRCRAFT_LIVERIES][MAX_QPATH];

/**
 * @brief The fuel shares the menu offers, in percent of the tank, and the bomb loads it offers the
 * aircraft, by the titles that their Options show, such as "16 × 112 lb", and the `bombLoad` values
 * that they set, which the Options hold.
 */
static const char *fuels[] = { "25", "50", "75", "100" };
static char loadTitles[MAX_AIRCRAFT_BOMB_LOADS][MAX_QPATH];
static char loadValues[MAX_AIRCRAFT_BOMB_LOADS][8];

/**
 * @brief The aircraft, by its livery's setting, that the pilot last chose for each team, by its slot,
 * the first for none, which the menu offers again as they choose that team again.
 */
static char chosenSettings[MAX_TEAMS + 1][MAX_QPATH];

/**
 * @brief The livery the pilot last chose of each aircraft, by its index, or empty for none, which the
 * menu offers again as they choose that aircraft again.
 */
static char chosenLiveries[MAX_AIRCRAFT][MAX_QPATH];

/**
 * @return The team the `team` setting names, as the server finds it, by its name, which outside team
 * play is none; and whether a team is chosen, which outside team play it need not be.
 */
static int32_t requestedTeam(const char *name, bool *chosen) {

  *chosen = !cgameState.numTeams;

  for (int32_t i = 0; i < cgameState.numTeams; i++) {
    if (!Str_ColorCompare(cgameState.teams[i].name, name)) {
      *chosen = true;
      return cgameState.teams[i].id;
    }
  }

  return TEAM_NONE;
}

#pragma mark - Spawn places

/**
 * @brief The level's aerodromes, as the server publishes them, and the level they were read for, which
 * are read again once they change, or the level does.
 */
static CGameSpawnPlace spawnPlaces[MAX_AERODROMES];
static int32_t numSpawnPlaces;
static char spawnPlacesLevel[MAX_QPATH];
static bool spawnPlacesRead;

/**
 * @return True with the middle of the aerodrome's brush, which bounds its field, or its place aloft:
 * its entity's model, an inline model of the level's, whose collision bounds it is, as a trigger draws
 * nothing. False until its entity's baseline is known.
 */
static bool aerodromeCenter(int32_t number, Vec3 *center) {

  const CollisionBsp *bsp = cgi.Bsp();
  if (!bsp || number <= 0 || number >= MAX_ENTITIES) {
    return false;
  }

  const int32_t model = cgi.client->entities[number].baseline.model1;
  const char *name = cgi.ConfigString(CS_MODELS + model);
  if (!model || *name != '*') {
    return false;
  }

  const int32_t index = (int32_t) strtol(name + 1, NULL, 10);
  if (index <= 0 || index >= bsp->numModels) {
    return false;
  }

  *center = Box3_Center(bsp->models[index].bounds);
  return true;
}

/**
 * @brief Reads the aerodromes that the server publishes, in `CS_AERODROMES`.
 * @return True once each is read, which it is once its entity is known.
 */
static bool readSpawnPlaces(void) {

  bool read = true;
  numSpawnPlaces = 0;

  for (int32_t i = 0; i < MAX_AERODROMES; i++) {
    const char *info = cgi.ConfigString(CS_AERODROMES + i);
    if (!*info) {
      continue;
    }

    CGameSpawnPlace *place = &spawnPlaces[numSpawnPlaces];
    memset(place, 0, sizeof(*place));

    char value[MAX_INFO_STRING_VALUE];

    InfoString_Get(info, "name", place->name, sizeof(place->name));
    InfoString_Get(info, "aircraft", place->aircraft, sizeof(place->aircraft));

    InfoString_Get(info, "team", value, sizeof(value));
    place->team = *value ? (int32_t) strtol(value, NULL, 10) : TEAM_NONE;

    InfoString_Get(info, "air", value, sizeof(value));
    place->air = strtol(value, NULL, 10) != 0;

    InfoString_Get(info, "spawns", value, sizeof(value));
    place->spawns = (int32_t) strtol(value, NULL, 10);

    InfoString_Get(info, "closed", value, sizeof(value));
    place->closed = *value != '\0';

    // a place aloft that a scenario adds publishes its point, and the rest are brushes of the level's
    InfoString_Get(info, "origin", value, sizeof(value));
    if (*value) {
      Vec3 point = Vec3_Zero();
      sscanf(value, "%f %f %f", &point.x, &point.y, &point.z);
      place->center = point;
    } else {
      InfoString_Get(info, "entity", value, sizeof(value));
      if (!aerodromeCenter((int32_t) strtol(value, NULL, 10), &place->center)) {
        read = false;
        continue;
      }
    }

    if (place->air) {
      Str_Format(place->title, sizeof(place->title), "%s, %d m", place->name, (int32_t) roundf(place->center.z));
    } else {
      Str_Copy(place->title, place->name, sizeof(place->title));
    }

    numSpawnPlaces++;
  }

  return read;
}

/**
 * @fn const CGameSpawnPlace *Cg_SpawnPlaces(int32_t *count)
 */
const CGameSpawnPlace *Cg_SpawnPlaces(int32_t *count) {

  const char *level = cgi.ConfigString(CS_BSP);
  if (Str_Compare(level, spawnPlacesLevel)) {
    Str_Copy(spawnPlacesLevel, level, sizeof(spawnPlacesLevel));
    spawnPlacesRead = false;
  }

  if (!spawnPlacesRead) {
    spawnPlacesRead = readSpawnPlaces();

    // the baselines are known by the level's first frame: an entity that is not by then is the mapper's
    // mistake, and is not sought again until the aerodromes change
    if (!spawnPlacesRead && cgi.client->frame.valid) {
      Cg_Warn("An aerodrome's entity is not an inline model of %s\n", level);
      spawnPlacesRead = true;
    }
  }

  *count = numSpawnPlaces;
  return spawnPlaces;
}

/**
 * @fn void Cg_SpawnPlacesChanged(void)
 */
void Cg_SpawnPlacesChanged(void) {
  spawnPlacesRead = false;
}

/**
 * @fn const CGameSpawnPlace *Cg_ChosenSpawnPlace(void)
 */
const CGameSpawnPlace *Cg_ChosenSpawnPlace(void) {

  bool chosen;
  const int32_t team = requestedTeam(cgi.GetCvar("team")->string, &chosen);
  const char *spawn = cgi.GetCvar("spawn")->string;

  int32_t count;
  const CGameSpawnPlace *places = Cg_SpawnPlaces(&count);

  for (int32_t i = 0; i < count; i++) {
    const CGameSpawnPlace *place = &places[i];
    if (place->spawns && !place->closed && (place->team == TEAM_NONE || place->team == team) && !Str_CaseCompare(place->name, spawn)) {
      return place;
    }
  }

  return NULL;
}

/**
 * @fn void Cg_ChooseSpawnPlace(const CGameSpawnPlace *place)
 */
void Cg_ChooseSpawnPlace(const CGameSpawnPlace *place) {

  for (int32_t i = 0; i < cgameState.numTeams; i++) {
    const CGameTeamInfo *team = &cgameState.teams[i];
    if (team->id == place->team) {
      if (Str_ColorCompare(team->name, cgi.GetCvar("team")->string)) {
        cgi.SetCvarString("team", team->name);
      }
      break;
    }
  }

  cgi.SetCvarString("spawn", place->name);
}

#pragma mark - Aircraft

/**
 * @brief Orders aircraft, by their indices, by their titles.
 */
static int compareTitles(const void *a, const void *b) {
  return Str_Compare(Pm_Aircraft(*(const int32_t *) a)->title, Pm_Aircraft(*(const int32_t *) b)->title);
}

/**
 * @brief Offers the aircraft the team flew that the place keeps, by their titles, each by its index.
 * Until a team is chosen, none; outside team play, with no place chosen, every one.
 */
static void reloadAircraft(RespawnViewController *self, int32_t team, bool chosen, const CGameSpawnPlace *place) {

  $(self->aircraft, removeAllOptions);

  if (!chosen) {
    return;
  }

  if (Pm_NumAircraft() > MAX_AIRCRAFT) {
    Cg_Warn("%d aircraft, but the respawn menu offers %d\n", Pm_NumAircraft(), MAX_AIRCRAFT);
  }

  int32_t offered[MAX_AIRCRAFT], count = 0;
  for (int32_t i = 0; i < Mini(Pm_NumAircraft(), MAX_AIRCRAFT); i++) {
    if (Pm_AircraftAllowed(i, team) && Pm_AircraftKept(place ? place->aircraft : NULL, i)) {
      offered[count++] = i;
    }
  }

  qsort(offered, count, sizeof(offered[0]), compareTitles);

  for (int32_t j = 0; j < count; j++) {
    $(self->aircraft, addOption, Pm_Aircraft(offered[j])->title, (ident) (intptr_t) offered[j]);
  }
}

/**
 * @return The index of the aircraft the Option stands for.
 */
static int32_t optionAircraft(const Option *option) {
  return (int32_t) (intptr_t) option->value;
}

/**
 * @return The Option of the aircraft that the setting, as `<aircraft>/<livery>`, is of, or `NULL`. A
 * bare `<aircraft>`, which the game flies in its default livery, is of that aircraft too.
 */
static Option *aircraftOfSetting(const Select *select, const char *setting) {

  const Array *options = (Array *) select->options;
  for (size_t i = 0; i < options->count; i++) {
    Option *option = $(options, objectAtIndex, i);

    const char *name = Pm_Aircraft(optionAircraft(option))->name;
    const size_t length = strlen(name);

    if (!Str_CaseCompareN(setting, name, length) && (setting[length] == '/' || setting[length] == '\0')) {
      return option;
    }
  }

  return NULL;
}

/**
 * @brief Selects the first Option where the variable's value is not offered, as an aircraft of the
 * other team's, which the server would replace with the first the pilot may fly anyway.
 */
static void selectOffered(Select *select) {

  if (!$(select, selectedOption)) {
    Option *first = $((Array *) select->options, firstObject);
    if (first) {
      $(select, selectOption, first);
    }
  }
}

/**
 * @brief Selects the Option whose value is the one given, if the variable's value is not offered, as
 * the aircraft the pilot last chose for a team, when they choose it again.
 */
static void selectChosen(Select *select, const char *value) {

  if ($(select, selectedOption) || !*value) {
    return;
  }

  const Array *options = (Array *) select->options;
  for (size_t i = 0; i < options->count; i++) {
    Option *option = $(options, objectAtIndex, i);
    if (!Str_Compare((const char *) option->value, value)) {
      $(select, selectOption, option);
      return;
    }
  }
}

/**
 * @brief Remembers the Option selected, as the one the pilot chose for the team.
 */
static void rememberChosen(const Select *select, char *chosen) {

  const Option *option = $(select, selectedOption);
  if (option) {
    Str_Copy(chosen, (const char *) option->value, MAX_QPATH);
  }
}

/**
 * @return The slot of the team the `team` setting names, in which its choices are remembered.
 */
static int32_t chosenSlot(void) {

  bool chosen;
  return requestedTeam(cgi.GetCvar("team")->string, &chosen) + 1;
}

/**
 * @brief Offers the liveries of the aircraft, by their names, each by the setting that sets it: the
 * pilot's own, if their `aircraft` is this one, or else the one they last chose of it, or else the
 * default. The preview shows the one selected, which is remembered for the team. With no aircraft,
 * none.
 */
static void reloadLiveries(RespawnViewController *self, int32_t aircraft, int32_t slot) {

  $(self->livery, removeAllOptions);

  if (aircraft < 0) {
    $(self->preview, setAircraft, NULL);
    return;
  }

  const char *name = Pm_Aircraft(aircraft)->name;
  const int32_t count = Cg_EnumerateLiveries(aircraft, liveries, MAX_AIRCRAFT_LIVERIES);
  if (count == MAX_AIRCRAFT_LIVERIES) {
    Cg_Warn("%s has %d liveries or more, but the menu offers %d\n", name, count, MAX_AIRCRAFT_LIVERIES);
  }

  for (int32_t i = 0; i < count; i++) {
    Str_Format(settings[i], sizeof(settings[i]), "%s/%s", name, liveries[i]);
    $(self->livery, addOption, liveries[i], settings[i]);
  }

  $((View *) self->livery, updateBindings, NULL);

  if (*chosenLiveries[aircraft]) {
    selectChosen(self->livery, va("%s/%s", name, chosenLiveries[aircraft]));
  }

  selectOffered(self->livery);

  rememberChosen(self->livery, chosenSettings[slot]);

  const Option *option = $(self->livery, selectedOption);
  $(self->preview, setAircraft, option ? (const char *) option->value : NULL);
}

/**
 * @brief Offers the bomb loads the aircraft carries, None and then each of its loads, each whole and then
 * halved: the pilot's own, if the aircraft has it, or else its first. An aircraft that carries none
 * shows the row disabled, at none, and leaves the pilot's setting as it is for the next aircraft that
 * carries some.
 */
static void reloadBombs(RespawnViewController *self, int32_t aircraft) {

  $(self->bombs, removeAllOptions);

  const PMoveAircraft *a = aircraft < 0 ? NULL : Pm_Aircraft(aircraft);
  const int32_t max = a ? a->numBombLoads : 0;

  Control *control = (Control *) self->bombs;
  View *row = ((View *) self->bombs)->superview;

  const unsigned int state = max ? control->state & ~ControlStateDisabled : control->state | ControlStateDisabled;
  if (state != control->state) {
    control->state = state;

    // only stateDidChange recomputes the style that carries the disabled appearance
    $(control, stateDidChange);
  }

  if (max) {
    $(row, removeClassName, "disabled");
  } else if (!$(row, hasClassName, "disabled")) {
    $(row, addClassName, "disabled");
  }

  if (!max) {

    // None is the pilot's own setting, which selecting it would overwrite, so that the bindings
    // find it selected and it is shown, and nothing is written
    static char setting[MAX_STRING_CHARS];
    Str_Copy(setting, cgi.GetCvar("bombLoad")->string, sizeof(setting));

    $(self->bombs, addOption, "None", setting);
    $((View *) self->bombs, updateBindings, NULL);
    return;
  }

  $(self->bombs, addOption, "None", "0");

  for (int32_t i = 0; i < max; i++) {
    const PMoveBombLoad *load = &a->bombLoads[i];

    Str_Format(loadTitles[i], sizeof(loadTitles[i]), "%d × %s", load->count, load->bomb->title);
    Str_Format(loadValues[i], sizeof(loadValues[i]), "%d", i + 1);

    $(self->bombs, addOption, loadTitles[i], loadValues[i]);
  }

  $((View *) self->bombs, updateBindings, NULL);

  if (!$(self->bombs, selectedOption)) {
    Option *first = $((Array *) self->bombs->options, objectAtIndex, 1);
    $(self->bombs, selectOption, first);
  }
}

/**
 * @brief Offers the aircraft of the team the `team` setting names that the place the `spawn` setting
 * names keeps: the one of the pilot's `aircraft`, if it is offered, or else the one they last chose for the
 * team, or else the first. The aircraft chosen offers its liveries.
 */
static void reloadForTeam(RespawnViewController *self, const char *name) {

  bool chosen;
  const int32_t team = requestedTeam(name, &chosen);
  const int32_t slot = team + 1;

  Str_Copy(self->offeredTeam, name, sizeof(self->offeredTeam));
  Str_Copy(self->offeredSpawn, cgi.GetCvar("spawn")->string, sizeof(self->offeredSpawn));

  reloadAircraft(self, team, chosen, Cg_ChosenSpawnPlace());

  // the aircraft the pilot asks for, or the team's last choice, as the one they ask for may be of the
  // other team's, with its liveries
  Option *option = aircraftOfSetting(self->aircraft, cg_aircraft->string);
  if (!option) {
    option = aircraftOfSetting(self->aircraft, chosenSettings[slot]);
  }
  if (!option) {
    option = $((Array *) self->aircraft->options, firstObject);
  }

  if (option) {
    $(self->aircraft, selectOption, option);
  }

  reloadLiveries(self, option ? optionAircraft(option) : -1, slot);
  reloadBombs(self, option ? optionAircraft(option) : -1);
}

/**
 * @fn bool Cg_InFlight(void)
 * @return True if the pilot flies, as they may open the menu from Teams, to choose their next
 * flight, which they cannot spawn into until this one ends.
 */
bool Cg_InFlight(void) {

  const PlayerState *ps = &cgi.client->frame.ps;

  return !ps->stats[STAT_SPECTATOR] && ps->pmState.type != PM_DEAD;
}

#pragma mark - Delegates

/**
 * @brief SelectDelegate for the aircraft, which offers its liveries.
 */
static void didSelectAircraft(Select *select, Option *option) {

  RespawnViewController *this = select->delegate.self;

  reloadLiveries(this, optionAircraft(option), chosenSlot());
  reloadBombs(this, optionAircraft(option));
}

/**
 * @brief SelectDelegate for the livery, which is remembered for the team, and for the aircraft, and
 * previewed.
 */
static void didSelectLivery(Select *select, Option *option) {

  RespawnViewController *this = select->delegate.self;

  const char *setting = option->value;
  Str_Copy(chosenSettings[chosenSlot()], setting, MAX_QPATH);

  const Option *aircraft = $(this->aircraft, selectedOption);
  if (aircraft) {
    Str_Copy(chosenLiveries[optionAircraft(aircraft)], strchr(setting, '/') ? strchr(setting, '/') + 1 : "", MAX_QPATH);
  }

  $(this->preview, setAircraft, setting);
}

#pragma mark - ViewController

/**
 * @brief ButtonDelegate for Spectate, which leaves the pilot's team to watch, as Quetoo's teams menu
 * does.
 */
static void didClickSpectate(Button *button) {
  cgi.Cbuf("spectate\n");
}

/**
 * @brief AircraftModelViewDelegate for the preview, a click on which opens it in the aircraft viewer.
 */
static void didClickPreview(AircraftModelView *view) {

  if (view->aircraft < 0) {
    return;
  }

  const char *name = Pm_Aircraft(view->aircraft)->name;
  cgi.Cbuf(va("aircraftViewer %s%s%s\n", name, *view->livery ? "/" : "", view->livery));
}

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  RespawnViewController *this = (RespawnViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("chart", &this->chart),
    MakeOutlet("level", &this->level),
    MakeOutlet("brief", &this->brief),
    MakeOutlet("place", &this->place),
    MakeOutlet("status", &this->status),
    MakeOutlet("aircraft", &this->aircraft),
    MakeOutlet("livery", &this->livery),
    MakeOutlet("fuel", &this->fuel),
    MakeOutlet("bombs", &this->bombs),
    MakeOutlet("preview", &this->preview),
    MakeOutlet("spectate", &this->spectate)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/RespawnViewController.json", outlets);
  assert(view);

  this->aircraft->delegate.didSelectOption = didSelectAircraft;
  this->aircraft->delegate.self = self;

  this->livery->delegate.didSelectOption = didSelectLivery;
  this->livery->delegate.self = self;

  this->spectate->delegate.didClick = didClickSpectate;
  this->spectate->delegate.self = self;

  this->preview->delegate.didClick = didClickPreview;
  this->preview->delegate.self = self;

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/respawn/RespawnViewController.css");
  assert(self->view->stylesheet);
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 * @remarks A pinch has no point, and so reaches no view under the pointer, as a turn of the wheel
 * does: the chart, while it shows, is handed it, and zooms about the pointer.
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  RespawnViewController *this = (RespawnViewController *) self;

  if (event->type == SDL_EVENT_PINCH_UPDATE) {
    View *chart = (View *) this->chart;
    if (chart && chart->window && $(chart, isVisible) && $(chart, respondToEvent, event)) {
      return true;
    }
  }

  return super(ViewController, self, respondToEvent, event);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  RespawnViewController *this = (RespawnViewController *) self;

  // the shares of the tank, which the pilot's own setting selects, or else the full tank
  $(this->fuel, removeAllOptions);
  for (size_t i = 0; i < lengthof(fuels); i++) {
    $(this->fuel, addOption, va("%s%%", fuels[i]), (ident) fuels[i]);
  }

  $((View *) this->fuel, updateBindings, NULL);

  if (!$(this->fuel, selectedOption)) {
    Option *full = $(this->fuel->options, lastObject);
    $(this->fuel, selectOption, full);
  }

  reloadForTeam(this, cgi.GetCvar("team")->string);

  $(this, update);
}

#pragma mark - RespawnViewController

/**
 * @fn void RespawnViewController::update(RespawnViewController *self)
 * @memberof RespawnViewController
 */
static void update(RespawnViewController *self) {

  // the aircraft of the team the pilot asks for that the place they choose keeps, which change as they
  // choose another place, of either team's
  const char *team = cgi.GetCvar("team")->string;
  if (Str_Compare(team, self->offeredTeam) || Str_Compare(cgi.GetCvar("spawn")->string, self->offeredSpawn)) {
    reloadForTeam(self, team);
  }

  // where they have chosen to spawn, on the chart, until which no aircraft is offered; outside team
  // play, they spawn wherever the server puts them
  const CGameSpawnPlace *place = Cg_ChosenSpawnPlace();
  const bool picked = place || !cgameState.numTeams;

  View *view = ((ViewController *) self)->view;
  if (picked != $(view, hasClassName, "picked")) {
    if (picked) {
      $(view, addClassName, "picked");
    } else {
      $(view, removeClassName, "picked");
    }
    $(view, invalidateStyle);
  }

  // Spectate, which a spectator has no use for
  const bool spectating = cgi.client->frame.ps.stats[STAT_SPECTATOR];
  if (spectating != $(view, hasClassName, "spectating")) {
    if (spectating) {
      $(view, addClassName, "spectating");
    } else {
      $(view, removeClassName, "spectating");
    }
    $(view, invalidateStyle);
  }

  // the brief, which the server sends with the level, and says how to win it
  const char *brief = cgi.ConfigString(CS_BRIEF);
  if (Str_Compare(self->brief->text->text ?: "", brief)) {
    $(self->brief->text, setText, brief);
  }

  // the level's title, its scenario's, or else its map's
  const char *level = cgi.ConfigString(CS_MESSAGE);
  if (Str_Compare(self->level->text->text ?: "", level)) {
    $(self->level->text, setText, level);
  }

  const char *title = place ? place->title : "";
  if (Str_Compare(self->place->text->text ?: "", title)) {
    $(self->place->text, setText, title);
  }

  const int32_t seconds = cgi.client->frame.ps.stats[STAT_RESPAWN];
  const bool flying = Cg_InFlight();

  const char *text;
  if (!picked) {
    text = "Choose an aerodrome or an air start";
  } else if (flying) {
    text = "In flight";
  } else if (seconds > 0) {
    text = va(self->requested ? "Spawning in %d" : "Respawn in %d", seconds);
  } else {
    text = self->requested ? "Spawning" : "Ready";
  }

  if (Str_Compare(self->status->text->text ?: "", text)) {
    $(self->status->text, setText, text);
  }
}

/**
 * @fn bool RespawnViewController::fly(RespawnViewController *self)
 * @memberof RespawnViewController
 */
static bool fly(RespawnViewController *self) {

  // outside team play, they spawn wherever the server puts them
  if (!(Cg_ChosenSpawnPlace() || !cgameState.numTeams) || Cg_InFlight()) {
    return false;
  }

  Cg_Practice_Resume();

  cgi.Cbuf("respawn\n");

  self->requested = true;
  return true;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;

  ((RespawnViewControllerInterface *) clazz->interface)->fly = fly;

  ((RespawnViewControllerInterface *) clazz->interface)->update = update;
}

/**
 * @fn Class *RespawnViewController::_RespawnViewController(void)
 * @memberof RespawnViewController
 */
Class *_RespawnViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "RespawnViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(RespawnViewController),
      .interfaceSize = sizeof(RespawnViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
