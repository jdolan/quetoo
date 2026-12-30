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
#include "cg_aces_menu.h"

#include "AcesSortieViewController.h"
#include "MapListCollectionView.h"

#define _Class _AcesSortieViewController

/**
 * @brief The weather that the Weather Select offers: the clouds, their height, the overcast, the precipitation and
 * the wind, as the Time, Wind and Sky boxes of the Create tab write them one at a time.
 */
static const struct {
  const char *title, *keys;
} sortieWeather[] = {
  { "Clear", "\tclouds 0\n\tovercast 0\n\train 0\n\tsnow 0\n\tash 0\n\twind_speed 2\n\twind_gust 0\n\twind_turbulence 0.3\n" },
  { "Fair", "\tclouds 0.35\n\tcloud_base 1300\n\tcloud_top 2100\n\tovercast 0\n\train 0\n\tsnow 0\n\tash 0\n"
            "\twind_speed 4\n\twind_gust 1\n\twind_turbulence 0.7\n" },
  { "Overcast", "\tclouds 0.65\n\tcloud_base 800\n\tcloud_top 1500\n\tovercast 1\n\train 0\n\tsnow 0\n\tash 0\n"
                "\twind_speed 5\n\twind_gust 1\n\twind_turbulence 1\n" },
  { "Rain", "\tclouds 0.65\n\tcloud_base 800\n\tcloud_top 1500\n\tovercast 1\n\train 0.35\n\tsnow 0\n\tash 0\n"
            "\twind_speed 6\n\twind_gust 2.5\n\twind_turbulence 1\n" },
  { "Snow", "\tclouds 0.4\n\tcloud_base 800\n\tcloud_top 1500\n\tovercast 1\n\train 0\n\tsnow 0.3\n\tash 0\n"
            "\twind_speed 3\n\twind_gust 1\n\twind_turbulence 0.5\n" },
  { "Storm", "\tclouds 0.65\n\tcloud_base 1200\n\tcloud_top 3500\n\tovercast 1\n\train 0.7\n\tsnow 0\n\tash 0\n"
             "\twind_speed 12\n\twind_gust 4\n\twind_turbulence 2\n" },
};

/**
 * @brief The realism that the Realism Select offers, which sets the five `allow_` keys together.
 */
static const struct {
  const char *title, *keys;
} sortieRealism[] = {
  { "Arcade", "\tallow_chart 1\n\tallow_icons 1\n\tallow_auto_level 1\n\tallow_auto_mixture 1\n\tallow_auto_radiator 1\n" },
  { "Standard", "\tallow_chart 1\n\tallow_icons 1\n\tallow_auto_level 0\n\tallow_auto_mixture 1\n\tallow_auto_radiator 1\n" },
  { "Realistic", "\tallow_chart 0\n\tallow_icons 0\n\tallow_auto_level 0\n\tallow_auto_mixture 0\n\tallow_auto_radiator 0\n" },
};

/**
 * @brief The names that the flights go by, which the game's messages say as a flight takes off.
 */
static const char *sortieFlightNames[CGAME_SCENARIO_MAX_FLIGHTS] = {
  "Friendly Flight A", "Friendly Flight B", "Friendly Flight C", "Friendly Flight D",
  "Enemy Flight A", "Enemy Flight B", "Enemy Flight C", "Enemy Flight D"
};

/**
 * @brief How many each flight starts with.
 */
static const char *sortieFlightCounts[CGAME_SCENARIO_MAX_FLIGHTS] = { "1", "0", "0", "0", "2", "0", "0", "0" };

#pragma mark - Private

/**
 * @return The team that the player flies for, 1 or 2.
 */
static int32_t flyingFor(const AcesSortieViewController *self) {

  const Option *option = $(self->team, selectedOption);
  return option ? (int32_t) (intptr_t) option->value : 1;
}

/**
 * @brief Fills the aircraft Select of a flight with the aircraft of its aerodrome's team that the aerodrome keeps, and
 * selects the one that the flight had, else the player's own aircraft for their flight, else the first.
 */
static void fillAircraft(AcesSortieViewController *self, size_t flight) {

  Select *select = self->flights[flight].aircraft;
  const Option *aerodromeOption = $(self->flights[flight].aerodrome, selectedOption);

  const Option *aircraftOption = $(select, selectedOption);
  const ident had = aircraftOption ? aircraftOption->value : NULL;

  self->filling = true;
  $(select, removeAllOptions);

  if (aerodromeOption && aerodromeOption->value) {
    const CGameScenarioAerodrome *aerodrome = aerodromeOption->value;

    char own[MAX_QPATH];
    Str_Copy(own, cgi.GetCvar("aircraft")->string, sizeof(own));
    own[strcspn(own, "/")] = '\0';

    ident first = NULL, owned = NULL, kept = NULL;

    for (int32_t i = 0; i < Pm_NumAircraft(); i++) {

      // the scenario's teams are 1 and 2
      if (!Pm_AircraftAllowed(i, aerodrome->team - 1) || !Pm_AircraftKept(aerodrome->aircraft, i)) {
        continue;
      }

      const PMoveAircraft *a = Pm_Aircraft(i);

      const ident value = (ident) (intptr_t) (i + 1);
      $(select, addOption, a->title, value);

      first = first ?: value;
      if (!Str_CaseCompare(a->name, own)) {
        owned = value;
      }
      if (value == had) {
        kept = value;
      }
    }

    $(select, selectOptionWithValue, kept ?: (flight == 0 && owned) ? owned : first);
  }

  self->filling = false;
}

/**
 * @brief Fills the aerodrome Select of a flight with the aerodromes of its team, which is the player's for their
 * flights and the other's for the enemy's, and selects its `nth` field, or its last where it has fewer; and for a team
 * that has none on the map, as the raiders of London, the `nth` of the places aloft that it starts from.
 */
static void fillAerodromes(AcesSortieViewController *self, size_t flight, size_t nth) {

  Select *select = self->flights[flight].aerodrome;
  const int32_t team = flight < SORTIE_FLIGHTS_PER_TEAM ? flyingFor(self) : 3 - flyingFor(self);

  self->filling = true;
  $(select, removeAllOptions);

  ident field = NULL, aloft = NULL;
  size_t fields = 0, starts = 0;

  for (size_t i = 0; i < self->numAerodromes; i++) {
    const CGameScenarioAerodrome *aerodrome = &self->aerodromes[i];

    if (aerodrome->team == team) {
      $(select, addOption, aerodrome->name, (ident) aerodrome);

      if (aerodrome->air) {
        aloft = starts++ <= nth ? (ident) aerodrome : aloft;
      } else {
        field = fields++ <= nth ? (ident) aerodrome : field;
      }
    }
  }

  $(select, selectOptionWithValue, field ?: aloft);
  self->filling = false;

  fillAircraft(self, flight);
}

/**
 * @brief Frees the entities of a scenario, if there are any.
 * @return `NULL`, as `release` does.
 */
static List *freeEntities(List *entities) {

  if (entities) {
    for (const ListNode *node = entities->head; node; node = node->next) {
      cgi.FreeEntity(node->element);
    }
  }

  return release(entities);
}

/**
 * @brief Loads the scenario that the sortie of the map starts from, and fills the flights' aerodromes and aircraft from it.
 */
static void loadScenario(AcesSortieViewController *self, const char *map) {

  self->entities = freeEntities(self->entities);

  self->numAerodromes = 0;

  void *buffer = NULL;
  if (map && cgi.LoadFile(va("scenarios/%s/" CGAME_SCENARIO_TEMPLATE ".ent", map), &buffer) > 0) {
    self->entities = cgi.LoadEntities(buffer);
    cgi.FreeFile(buffer);

    self->numAerodromes = Cg_ScenarioAerodromes(self->entities, cgi.EntityValue, self->aerodromes,
                                              lengthof(self->aerodromes));
  }

  for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
    fillAerodromes(self, i, i % SORTIE_FLIGHTS_PER_TEAM);
  }
}

/**
 * @brief FsEnumerator for the maps that the map Select offers: those made for aces that have a sortie.
 */
static void enumerateMaps(const char *path, void *data) {

  AcesSortieViewController *self = data;

  MapListItemInfo info;
  memset(&info, 0, sizeof(info));

  char name[MAX_QPATH];
  StripExtension(Basename(path), name, sizeof(name));

  if (Cg_LoadMapListItemInfo(path, NULL, &info) && GameInfo_HasMap(&cgameInfo, info.games)) {

    void *buffer;
    if (cgi.LoadFile(va("scenarios/%s/" CGAME_SCENARIO_TEMPLATE ".ent", name), &buffer) > 0) {
      cgi.FreeFile(buffer);

      char *map = strdup(name);
      assert(map);

      $(self->maps, add, map);
      $(self->map, addOption, info.message, (ident) map);
    }
  }
}

/**
 * @return The number in the text of `textView`, or none if it is empty.
 */
static int32_t countOf(const TextView *textView) {

  return Mini(Maxi(0, atoi(textView->attributedText->chars ?: "")), MAX_FLIGHT_CREWS);
}

/**
 * @brief Appends the keys that the option of `select` writes to `world`.
 */
static void appendKeys(const Select *select, String *world) {

  const Option *option = $(select, selectedOption);
  if (option && option->value) {
    $(world, appendCharacters, (const char *) option->value);
  }
}

/**
 * @brief Selects the option of `select` whose keys the world of `entities` has, if it has any's.
 */
static void selectOptionOfWorld(Select *select, const List *entities) {

  for (size_t i = 0; i < select->options->count; i++) {
    const Option *option = $(select->options, objectAtIndex, i);

    if (option->value && Cg_ScenarioHasKeys(entities, cgi.EntityValue, option->value)) {
      $(select, selectOptionWithValue, option->value);
      break;
    }
  }
}

/**
 * @return The aerodrome of the map by its name, or `NULL`.
 */
static const CGameScenarioAerodrome *aerodromeNamed(const AcesSortieViewController *self, const char *name) {

  for (size_t i = 0; i < self->numAerodromes; i++) {
    if (!Str_CaseCompare(self->aerodromes[i].name, name)) {
      return &self->aerodromes[i];
    }
  }

  return NULL;
}

/**
 * @brief Sets the form as the map's last sortie had it, if there was one, by what `fly` wrote.
 * @details The player isn't of the sortie's flights, only their wingmen are. So where they had none, their flight is
 * from the aerodrome that they last chose, as its aircraft is the one that they last flew. A raid of the map's own
 * keeps its own name, and takes the first free flight of its team.
 */
static void loadPlayed(AcesSortieViewController *self, const char *map) {

  void *buffer;
  if (cgi.LoadFile(va("scenarios/%s/" CGAME_SCENARIO_PLAYED ".ent", map), &buffer) <= 0) {
    return;
  }

  List *entities = cgi.LoadEntities(buffer);
  cgi.FreeFile(buffer);

  Select *world[] = { self->season, self->time, self->weather, self->realism };
  for (size_t i = 0; i < lengthof(world); i++) {
    selectOptionOfWorld(world[i], entities);
  }

  CGameScenario played, template;
  Cg_ScenarioRead(entities, cgi.EntityValue, &played);
  Cg_ScenarioRead(self->entities, cgi.EntityValue, &template);

  // what the map has none of was not turned off
  const struct {
    ToggleSwitch *toggle;
    bool played, template;
  } toggles[] = {
    { self->balloons, played.balloons, template.balloons },
    { self->artillery, played.artillery, template.artillery },
    { self->flak, played.flak, template.flak },
    { self->nests, played.nests, template.nests },
    { self->vehicles, played.vehicles, template.vehicles },
    { self->trains, played.trains, template.trains },
    { self->vessels, played.vessels, template.vessels },
  };

  for (size_t i = 0; i < lengthof(toggles); i++) {
    if (toggles[i].template && !toggles[i].played) {
      ((Control *) toggles[i].toggle)->state &= ~ControlStateSelected;
    }
  }

  // the flight of the form that each of the sortie's is, by its name, which also says whose team it flies for
  const CGameScenarioFlight *flights[CGAME_SCENARIO_MAX_FLIGHTS] = { NULL };

  const CGameScenarioAerodrome *own = aerodromeNamed(self, cgi.GetCvar("spawn")->string);
  int32_t team = own ? own->team : flyingFor(self);

  for (size_t i = 0; i < played.numFlights; i++) {
    for (size_t j = 0; j < CGAME_SCENARIO_MAX_FLIGHTS; j++) {
      const CGameScenarioAerodrome *aerodrome = aerodromeNamed(self, played.flights[i].aerodrome);

      if (aerodrome && !strcmp(played.flights[i].name, sortieFlightNames[j])) {
        flights[j] = &played.flights[i];
        team = j < SORTIE_FLIGHTS_PER_TEAM ? aerodrome->team : 3 - aerodrome->team;
        played.flights[i].name = NULL;
        break;
      }
    }
  }

  for (size_t i = 0; i < played.numFlights; i++) {
    const CGameScenarioAerodrome *aerodrome = aerodromeNamed(self, played.flights[i].aerodrome);

    if (aerodrome && played.flights[i].name) {
      const size_t first = aerodrome->team == team ? 1 : SORTIE_FLIGHTS_PER_TEAM;
      const size_t last = aerodrome->team == team ? SORTIE_FLIGHTS_PER_TEAM : CGAME_SCENARIO_MAX_FLIGHTS;

      for (size_t j = first; j < last; j++) {
        if (!flights[j]) {
          flights[j] = &played.flights[i];
          break;
        }
      }
    }
  }

  // each of these fills the Selects that follow from it, as it does when the player chooses
  $(self->team, selectOptionWithValue, (ident) (intptr_t) team);

  for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
    const CGameScenarioFlight *flight = flights[i];
    const int32_t count = (flight ? flight->count : 0) + (i == 0 ? 1 : 0);

    $(self->flights[i].count, setAttributedText, va("%d", count));

    const CGameScenarioAerodrome *aerodrome = flight ? aerodromeNamed(self, flight->aerodrome) : i == 0 ? own : NULL;
    if (aerodrome && $(self->flights[i].aerodrome, optionWithValue, (ident) aerodrome)) {
      $(self->flights[i].aerodrome, selectOptionWithValue, (ident) aerodrome);
      fillAircraft(self, i);
    }

    if (flight) {
      const ident aircraft = (ident) (intptr_t) (Pm_AircraftIndex(flight->aircraft) + 1);
      if ($(self->flights[i].aircraft, optionWithValue, aircraft)) {
        $(self->flights[i].aircraft, selectOptionWithValue, aircraft);
      }
    }
  }

  freeEntities(entities);
}

#pragma mark - Delegates

/**
 * @brief The count that the field being edited had as it was clicked, until its first key, or empty.
 */
static char countBefore[16];

/**
 * @brief TextViewDelegate for a flight's count, which is taken whole as it is clicked, as if it were selected.
 */
static void didBeginEditing(TextView *textView) {

  Str_Copy(countBefore, textView->attributedText->chars, sizeof(countBefore));
  textView->position = textView->attributedText->length;
}

/**
 * @brief TextViewDelegate for a flight's count: the first key types over it, or deletes it.
 */
static void didEditCount(TextView *textView) {

  if (*countBefore) {
    const size_t length = strlen(countBefore);

    char typed[16];
    Str_Copy(typed, textView->attributedText->length > length ? textView->attributedText->chars + length : "", sizeof(typed));

    $(textView, setAttributedText, typed);
    textView->position = textView->attributedText->length;

    *countBefore = '\0';
  }
}

/**
 * @brief TextViewDelegate for a flight's count, which is none if it is left empty.
 */
static void didEndEditingCount(TextView *textView) {

  // what the field shows is what flies: a flight has no more crews than the game gives one
  const char *text = textView->attributedText->chars ?: "";
  if (!*text || atoi(text) > MAX_FLIGHT_CREWS || atoi(text) < 0) {
    $(textView, setAttributedText, va("%d", countOf(textView)));
  }

  *countBefore = '\0';
}

/**
 * @brief SelectDelegate for the map, the team and each flight's aerodrome: the map loads its scenario, the team gives
 * each flight the aerodromes of its own, and an aerodrome gives its flight the aircraft that it keeps.
 */
static void didSelectOption(Select *select, Option *option) {

  AcesSortieViewController *this = select->delegate.self;

  if (this->filling) {
    return;
  }

  if (select == this->map) {
    loadScenario(this, option ? option->value : NULL);
  } else if (select == this->team) {
    for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
      fillAerodromes(this, i, i % SORTIE_FLIGHTS_PER_TEAM);
    }
  } else {
    for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
      if (select == this->flights[i].aerodrome) {
        fillAircraft(this, i);
      }
    }
  }
}

/**
 * @brief ButtonDelegate for Fly Now, which copies the map's scenario to the write directory, rewritten to honour what
 * the player chose, and starts the map with it, as a practice game that can be paused.
 */
static void fly(Button *button) {

  AcesSortieViewController *this = button->delegate.self;

  const Option *mapOption = $(this->map, selectedOption);
  if (!this->entities || !mapOption || !mapOption->value) {
    cgi.Print("No sortie for this map\n");
    return;
  }

  const char *map = mapOption->value;

  CGameScenario scenario = {
    .balloons = ((Control *) this->balloons)->state & ControlStateSelected,
    .artillery = ((Control *) this->artillery)->state & ControlStateSelected,
    .flak = ((Control *) this->flak)->state & ControlStateSelected,
    .nests = ((Control *) this->nests)->state & ControlStateSelected,
    .vehicles = ((Control *) this->vehicles)->state & ControlStateSelected,
    .trains = ((Control *) this->trains)->state & ControlStateSelected,
    .vessels = ((Control *) this->vessels)->state & ControlStateSelected,
  };

  // the flights, whose aircraft are named by their options' values, one more than their index
  char aircraft[CGAME_SCENARIO_MAX_FLIGHTS][MAX_QPATH];
  const CGameScenarioAerodrome *aerodromes[CGAME_SCENARIO_MAX_FLIGHTS];

  for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
    *aircraft[i] = '\0';

    const Option *aircraftOption = $(this->flights[i].aircraft, selectedOption);
    const Option *aerodromeOption = $(this->flights[i].aerodrome, selectedOption);

    aerodromes[i] = aerodromeOption ? aerodromeOption->value : NULL;

    if (aircraftOption && aircraftOption->value) {
      Str_Copy(aircraft[i], Pm_Aircraft((int32_t) (intptr_t) aircraftOption->value - 1)->name, sizeof(aircraft[i]));
    }
  }

  // the player's flight includes the player, who flies its first aircraft from its aerodrome, and its other
  // aircraft are their wingmen
  if (!aerodromes[0] || !*aircraft[0]) {
    cgi.Print("Choose an aircraft and an aerodrome for your flight\n");
    return;
  }

  int32_t count[CGAME_SCENARIO_MAX_FLIGHTS];
  for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
    count[i] = countOf(this->flights[i].count);
  }

  // the first flight includes the player
  count[0] = Maxi(1, count[0]) - 1;

  for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
    if (count[i] > 0 && aerodromes[i] && *aircraft[i]) {
      scenario.flights[scenario.numFlights++] = (CGameScenarioFlight) {
        .name = sortieFlightNames[i],
        .count = count[i],
        .aircraft = aircraft[i],
        .aerodrome = aerodromes[i]->name,
      };
    }
  }

  String *world = str("");
  assert(world);

  appendKeys(this->season, world);
  appendKeys(this->time, world);
  appendKeys(this->weather, world);
  appendKeys(this->realism, world);

  // a sortie is a single flight
  $(world, appendCharacters, "\tsingle_life 1\n");

  scenario.world = world->chars;

  char *rewritten = Cg_ScenarioRewrite(this->entities, cgi.EntityValue, &scenario);

  bool written = false;

  File *file = cgi.OpenFileWrite(va("scenarios/%s/%s.ent", map, CGAME_SCENARIO_PLAYED));
  if (file) {
    written = cgi.WriteFile(file, rewritten, strlen(rewritten), 1) != -1;
    cgi.CloseFile(file);
  }

  if (written) {

    // the player starts where their flight does, in its aircraft, and keeps the livery that they wore of it
    char livery[MAX_QPATH];
    Str_Copy(livery, cgi.GetCvar("aircraft")->string, sizeof(livery));

    const char *slash = strchr(livery, '/');
    const bool same = slash && (size_t) (slash - livery) == strlen(aircraft[0]) &&
                      !strncmp(livery, aircraft[0], (size_t) (slash - livery));

    if (!same) {
      Str_Format(livery, sizeof(livery), "%s/default", aircraft[0]);
    }

    cgi.SetCvarString("aircraft", livery);
    cgi.SetCvarString("spawn", aerodromes[0]->name);

    // an aerodrome is chosen with its team, without which the respawn menu asks for it again
    const Option *teamOption = $(this->team, selectedOption);
    if (teamOption) {
      cgi.SetCvarString("team", teamOption->title->text);
    }

    // the flights are the only AI, and the game is the player's: practice, which can be paused. Every client of every
    // flight has a slot, which a practice ladder's game, or the Create Server menu, would have left too few of
    _Static_assert(CGAME_SCENARIO_MAX_FLIGHTS * MAX_FLIGHT_CREWS <= MAX_CLIENTS, "the form asks for no more than there are slots");

    cgi.SetCvarString("sv_minClients", "0");
    cgi.SetCvarInteger("sv_maxClients", MAX_CLIENTS);
    cgi.SetCvarInteger("sv_practice", 1);
    cgi.Cbuf(va("map %s %s\n", map, CGAME_SCENARIO_PLAYED));
  } else {
    Cg_Warn("Failed to write the sortie of %s\n", map);
  }

  free(rewritten);
  release(world);
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AcesSortieViewController *this = (AcesSortieViewController *) self;

  freeEntities(this->entities);

  release(this->maps);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  AcesSortieViewController *this = (AcesSortieViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("map", &this->map),
    MakeOutlet("team", &this->team),
    MakeOutlet("season", &this->season),
    MakeOutlet("time", &this->time),
    MakeOutlet("weather", &this->weather),
    MakeOutlet("realism", &this->realism),
    MakeOutlet("balloons", &this->balloons),
    MakeOutlet("artillery", &this->artillery),
    MakeOutlet("flak", &this->flak),
    MakeOutlet("nests", &this->nests),
    MakeOutlet("vehicles", &this->vehicles),
    MakeOutlet("trains", &this->trains),
    MakeOutlet("vessels", &this->vessels),
    MakeOutlet("friendlyACount", &this->flights[0].count),
    MakeOutlet("friendlyAAircraft", &this->flights[0].aircraft),
    MakeOutlet("friendlyAAerodrome", &this->flights[0].aerodrome),
    MakeOutlet("friendlyBCount", &this->flights[1].count),
    MakeOutlet("friendlyBAircraft", &this->flights[1].aircraft),
    MakeOutlet("friendlyBAerodrome", &this->flights[1].aerodrome),
    MakeOutlet("friendlyCCount", &this->flights[2].count),
    MakeOutlet("friendlyCAircraft", &this->flights[2].aircraft),
    MakeOutlet("friendlyCAerodrome", &this->flights[2].aerodrome),
    MakeOutlet("friendlyDCount", &this->flights[3].count),
    MakeOutlet("friendlyDAircraft", &this->flights[3].aircraft),
    MakeOutlet("friendlyDAerodrome", &this->flights[3].aerodrome),
    MakeOutlet("enemyACount", &this->flights[4].count),
    MakeOutlet("enemyAAircraft", &this->flights[4].aircraft),
    MakeOutlet("enemyAAerodrome", &this->flights[4].aerodrome),
    MakeOutlet("enemyBCount", &this->flights[5].count),
    MakeOutlet("enemyBAircraft", &this->flights[5].aircraft),
    MakeOutlet("enemyBAerodrome", &this->flights[5].aerodrome),
    MakeOutlet("enemyCCount", &this->flights[6].count),
    MakeOutlet("enemyCAircraft", &this->flights[6].aircraft),
    MakeOutlet("enemyCAerodrome", &this->flights[6].aerodrome),
    MakeOutlet("enemyDCount", &this->flights[7].count),
    MakeOutlet("enemyDAircraft", &this->flights[7].aircraft),
    MakeOutlet("enemyDAerodrome", &this->flights[7].aerodrome),
    MakeOutlet("fly", &this->fly)
  );

  $(self->view, awakeWithResourceName, "ui/play/AcesSortieViewController.json");
  $(self->view, resolve, outlets);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/play/AcesSortieViewController.css");
  assert(self->view->stylesheet);

  this->maps = $(alloc(PointerArray), initWithDestroy, free);
  assert(this->maps);

  // the season and the time, from the options that the Create tab shares
  const struct {
    Select *select;
    const char *setting;
    const char *title;
  } world[] = {
    { this->season, "season", "Summer" },
    { this->time, "time", "Late morning" },
  };

  for (size_t i = 0; i < lengthof(world); i++) {
    const CGameWorldSetting *setting = Cg_WorldSetting(world[i].setting);
    assert(setting);

    ident chosen = NULL;
    for (size_t j = 0; j < lengthof(setting->options) && setting->options[j].title; j++) {
      $(world[i].select, addOption, setting->options[j].title, (ident) setting->options[j].keys);

      if (!strcmp(setting->options[j].title, world[i].title)) {
        chosen = (ident) setting->options[j].keys;
      }
    }

    $(world[i].select, selectOptionWithValue, chosen);
  }

  for (size_t i = 0; i < lengthof(sortieWeather); i++) {
    $(this->weather, addOption, sortieWeather[i].title, (ident) sortieWeather[i].keys);
  }
  $(this->weather, selectOptionWithValue, (ident) sortieWeather[1].keys);

  for (size_t i = 0; i < lengthof(sortieRealism); i++) {
    $(this->realism, addOption, sortieRealism[i].title, (ident) sortieRealism[i].keys);
  }
  $(this->realism, selectOptionWithValue, (ident) sortieRealism[1].keys);

  $(this->team, addOption, "Entente", (ident) 1);
  $(this->team, addOption, "Central Powers", (ident) 2);
  $(this->team, selectOptionWithValue, (ident) 1);

  ToggleSwitch *toggles[] = { this->balloons, this->artillery, this->flak, this->nests, this->vehicles, this->trains, this->vessels };
  for (size_t i = 0; i < lengthof(toggles); i++) {
    ((Control *) toggles[i])->state = ControlStateSelected;
  }

  for (size_t i = 0; i < CGAME_SCENARIO_MAX_FLIGHTS; i++) {
    $(this->flights[i].count, setAttributedText, sortieFlightCounts[i]);
    this->flights[i].count->delegate.didBeginEditing = didBeginEditing;
    this->flights[i].count->delegate.didEdit = didEditCount;
    this->flights[i].count->delegate.didEndEditing = didEndEditingCount;

    this->flights[i].aerodrome->delegate.self = this;
    this->flights[i].aerodrome->delegate.didSelectOption = didSelectOption;
  }

  this->filling = true;
  cgi.EnumerateFiles("maps/*.bsp", enumerateMaps, this);
  this->filling = false;

  this->map->delegate.self = this;
  this->map->delegate.didSelectOption = didSelectOption;

  this->team->delegate.self = this;
  this->team->delegate.didSelectOption = didSelectOption;

  // the map last played opens the form as it was, or else the first map does
  if (this->map->options->count) {
    const Option *first = $(this->map->options, objectAtIndex, 0);
    const char *map = first->value;

    int64_t modified = 0;
    for (size_t i = 0; i < this->maps->count; i++) {
      const char *name = $(this->maps, get, i);

      FsStat stat;
      if (cgi.StatFile(va("scenarios/%s/" CGAME_SCENARIO_PLAYED ".ent", name), &stat) && stat.modified > modified) {
        modified = stat.modified;
        map = name;
      }
    }

    this->filling = true;
    $(this->map, selectOptionWithValue, (ident) map);
    this->filling = false;

    loadScenario(this, map);
    loadPlayed(this, map);
  }

  this->fly->delegate.self = this;
  this->fly->delegate.didClick = fly;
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
 * @fn Class *AcesSortieViewController::_AcesSortieViewController(void)
 * @memberof AcesSortieViewController
 */
Class *_AcesSortieViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesSortieViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(AcesSortieViewController),
      .interfaceSize = sizeof(AcesSortieViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
