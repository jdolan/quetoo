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

#include "AircraftModelView.h"
#include "RespawnViewController.h"

#define _Class _RespawnViewController

/**
 * @brief The most aircraft the menu offers.
 */
#define MAX_RESPAWN_AIRCRAFT 32

/**
 * @brief The most liveries the menu offers one aircraft, its default among them.
 */
#define MAX_RESPAWN_LIVERIES 16

/**
 * @brief The liveries of the aircraft offered, by name, and the skins that they set, which the
 * Options hold by reference.
 */
static char liveries[MAX_RESPAWN_LIVERIES][MAX_QPATH];
static char skins[MAX_RESPAWN_LIVERIES][MAX_QPATH];

/**
 * @brief The most bombs the menu offers, which the Options of the bombs hold by their value.
 */
#define MAX_RESPAWN_BOMBS 32

/**
 * @brief The fuel shares the menu offers, in percent of the tank, and the bomb counts it offers the
 * aircraft, as the strings that their Options set.
 */
static const char *fuels[] = { "25", "50", "75", "100" };
static char bombCounts[MAX_RESPAWN_BOMBS + 1][8];

/**
 * @brief The aircraft, by its livery's skin, that the pilot last chose for each side, by its team, the
 * first for none, which the menu offers again as they choose that side again.
 */
static char chosenSkins[MAX_TEAMS + 1][MAX_QPATH];

/**
 * @brief The livery the pilot last chose of each aircraft, by its index, or empty for none, which the
 * menu offers again as they choose that aircraft again.
 */
static char chosenLiveries[MAX_RESPAWN_AIRCRAFT][MAX_QPATH];

/**
 * @return The team whose aerodrome the field is, by the team spawn points that stand on it, as the
 * server finds them, or `TEAM_NONE`.
 */
static int32_t aerodromeTeam(const Box3 field) {

  const CollisionBsp *bsp = cgi.Bsp();

  for (int32_t i = 0; i < bsp->numEntities; i++) {
    const Entity *def = bsp->entities[i];
    const char *classname = cgi.EntityValue(def, "classname")->string;

    int32_t team;
    if (!Str_Compare(classname, "info_player_team1")) {
      team = TEAM_RED;
    } else if (!Str_Compare(classname, "info_player_team2")) {
      team = TEAM_BLUE;
    } else {
      continue;
    }

    const Entity *origin = cgi.EntityValue(def, "origin");
    if ((origin->parsed & ENTITY_VEC3) && Box3_ContainsPoint(field, origin->vec3)) {
      return team;
    }
  }

  return TEAM_NONE;
}

/**
 * @return The team whose aerodrome the field is: the one its class names, `func_aerodrome_team1` or
 * `func_aerodrome_team2`, or for a `func_aerodrome`, which names none, the one whose spawn points stand
 * on it, which is `TEAM_NONE` for a field with none.
 */
static int32_t fieldTeam(const char *classname, const Box3 field) {

  const size_t length = strlen(classname);
  if (length > 6 && !Str_Compare(classname + length - 6, "_team1")) {
    return TEAM_RED;
  }
  if (length > 6 && !Str_Compare(classname + length - 6, "_team2")) {
    return TEAM_BLUE;
  }

  return aerodromeTeam(field);
}

/**
 * @return The team the `team` setting names, as the server finds it, by its name, which outside team
 * play is none; and whether a side is chosen, which outside team play it need not be.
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
 * @brief How near, in metres, an air start must stand to the middle of a group of its side's to join
 * it. The server finds a group's air starts about its middle, within G_AIR_START_REACH.
 */
#define CG_AIR_START_GROUP 1000.f

/**
 * @brief The places of the level to spawn at, as they were found for it, by its BSP's name and its
 * count of entities, as a level is loaded once both are known.
 */
static CGameSpawnPlace spawnPlaces[CG_MAX_SPAWN_PLACES];
static int32_t numSpawnPlaces;
static char spawnPlacesLevel[MAX_QPATH];
static int32_t spawnPlacesEntities;

/**
 * @return True if the point stands on one of the level's aerodromes, as the server finds it.
 */
static bool onAerodrome(const Vec3 point) {

  const CollisionBsp *bsp = cgi.Bsp();

  for (int32_t i = 1; i < bsp->numModels; i++) {
    const CollisionModel *model = &bsp->models[i];
    if (!model->entity) {
      continue;
    }

    const char *classname = cgi.EntityValue(model->entity, "classname")->string;
    if (!Str_CompareN(classname, "func_aerodrome", 14) && Box3_ContainsPoint(model->bounds, point)) {
      return true;
    }
  }

  return false;
}

/**
 * @return The name of the landmark nearest the point, across the ground, or `NULL` for a level with none.
 */
static const char *nearestLandmark(const Vec3 point) {

  const CollisionBsp *bsp = cgi.Bsp();

  const char *nearest = NULL;
  float least = FLT_MAX;

  for (int32_t i = 0; i < bsp->numEntities; i++) {
    const Entity *def = bsp->entities[i];
    if (Str_Compare(cgi.EntityValue(def, "classname")->string, "info_landmark")) {
      continue;
    }

    const char *name = cgi.EntityValue(def, "name")->string;
    const Entity *origin = cgi.EntityValue(def, "origin");
    if (!*name || !(origin->parsed & ENTITY_VEC3)) {
      continue;
    }

    const float distance = hypotf(origin->vec3.x - point.x, origin->vec3.y - point.y);
    if (distance < least) {
      least = distance;
      nearest = name;
    }
  }

  return nearest;
}

/**
 * @return The next place to spawn at, cleared, or `NULL` with no room for one.
 */
static CGameSpawnPlace *addSpawnPlace(void) {

  if (numSpawnPlaces == CG_MAX_SPAWN_PLACES) {
    Cg_Warn("More than %d places to spawn at; the rest are not offered\n", CG_MAX_SPAWN_PLACES);
    return NULL;
  }

  CGameSpawnPlace *place = &spawnPlaces[numSpawnPlaces++];
  memset(place, 0, sizeof(*place));

  return place;
}

/**
 * @brief Finds the level's places to spawn at: each aerodrome of a side's, by its name, and each group
 * of a side's air starts, by its middle, titled for the landmark nearest it and for its altitude.
 */
static void findSpawnPlaces(void) {

  const CollisionBsp *bsp = cgi.Bsp();

  numSpawnPlaces = 0;

  for (int32_t i = 1; i < bsp->numModels; i++) {
    const CollisionModel *model = &bsp->models[i];
    if (!model->entity) {
      continue;
    }

    const char *classname = cgi.EntityValue(model->entity, "classname")->string;
    if (Str_CompareN(classname, "func_aerodrome", 14)) {
      continue;
    }

    const char *name = cgi.EntityValue(model->entity, "name")->string;
    const int32_t team = fieldTeam(classname, model->bounds);
    if (!*name || team == TEAM_NONE) {
      continue;
    }

    CGameSpawnPlace *place = addSpawnPlace();
    if (!place) {
      return;
    }

    Str_Copy(place->spawn, name, sizeof(place->spawn));
    Str_Copy(place->name, name, sizeof(place->name));
    Str_Copy(place->title, name, sizeof(place->title));
    place->center = Box3_Center(model->bounds);
    place->team = team;
  }

  // the air starts, grouped by side, and by where they stand, each group about its middle
  const int32_t first = numSpawnPlaces;
  int32_t members[CG_MAX_SPAWN_PLACES] = { 0 };

  for (int32_t i = 0; i < bsp->numEntities; i++) {
    const Entity *def = bsp->entities[i];
    const char *classname = cgi.EntityValue(def, "classname")->string;

    int32_t team;
    if (!Str_Compare(classname, "info_player_team1")) {
      team = TEAM_RED;
    } else if (!Str_Compare(classname, "info_player_team2")) {
      team = TEAM_BLUE;
    } else {
      continue;
    }

    const Entity *origin = cgi.EntityValue(def, "origin");
    if (!(origin->parsed & ENTITY_VEC3) || onAerodrome(origin->vec3)) {
      continue;
    }

    const Vec3 point = origin->vec3;

    CGameSpawnPlace *group = NULL;
    for (int32_t j = first; j < numSpawnPlaces && !group; j++) {
      const Vec3 center = spawnPlaces[j].center;
      if (spawnPlaces[j].team == team && hypotf(center.x - point.x, center.y - point.y) < CG_AIR_START_GROUP) {
        group = &spawnPlaces[j];
      }
    }

    if (!group) {
      group = addSpawnPlace();
      if (!group) {
        break;
      }

      group->team = team;
      group->air = true;
    }

    // the middle of the group, as each of its air starts joins it
    const int32_t count = ++members[group - spawnPlaces];
    group->center = Vec3_Add(group->center, Vec3_Scale(Vec3_Subtract(point, group->center), 1.f / count));
  }

  for (int32_t j = first; j < numSpawnPlaces; j++) {
    CGameSpawnPlace *group = &spawnPlaces[j];

    const int32_t x = (int32_t) roundf(group->center.x), y = (int32_t) roundf(group->center.y);
    const int32_t altitude = (int32_t) roundf(group->center.z);

    Str_Format(group->spawn, sizeof(group->spawn), "air %d %d", x, y);
    Str_Copy(group->name, "Air start", sizeof(group->name));

    const char *landmark = nearestLandmark(group->center);
    if (landmark) {
      Str_Format(group->title, sizeof(group->title), "Air start near %s, %d m", landmark, altitude);
    } else {
      Str_Format(group->title, sizeof(group->title), "Air start, %d m", altitude);
    }
  }
}

/**
 * @fn const CGameSpawnPlace *Cg_SpawnPlaces(int32_t *count)
 */
const CGameSpawnPlace *Cg_SpawnPlaces(int32_t *count) {

  // a level is loaded once its entities are, and its name is known
  const CollisionBsp *bsp = cgi.Bsp();
  const char *level = cgi.ConfigString(CS_BSP);

  if (!bsp || !bsp->numEntities || !*level) {
    *count = 0;
    return spawnPlaces;
  }

  if (Str_Compare(level, spawnPlacesLevel) || bsp->numEntities != spawnPlacesEntities) {
    Str_Copy(spawnPlacesLevel, level, sizeof(spawnPlacesLevel));
    spawnPlacesEntities = bsp->numEntities;

    findSpawnPlaces();
  }

  *count = numSpawnPlaces;
  return spawnPlaces;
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
    if (places[i].team == team && !Str_CaseCompare(places[i].spawn, spawn)) {
      return &places[i];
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

  cgi.SetCvarString("spawn", place->spawn);
}

#pragma mark - Aircraft

/**
 * @brief Orders aircraft, by their indices, by their titles.
 */
static int compareTitles(const void *a, const void *b) {
  return Str_Compare(Pm_Aircraft(*(const int32_t *) a)->title, Pm_Aircraft(*(const int32_t *) b)->title);
}

/**
 * @brief Offers the aircraft the side flew, by their titles, each by its index. Until a side is
 * chosen, none.
 */
static void reloadAircraft(RespawnViewController *self, int32_t team, bool chosen) {

  $(self->aircraft, removeAllOptions);

  if (!chosen) {
    return;
  }

  if (Pm_NumAircraft() > MAX_RESPAWN_AIRCRAFT) {
    Cg_Warn("%d aircraft, but the respawn menu offers %d\n", Pm_NumAircraft(), MAX_RESPAWN_AIRCRAFT);
  }

  int32_t offered[MAX_RESPAWN_AIRCRAFT], count = 0;
  for (int32_t i = 0; i < Mini(Pm_NumAircraft(), MAX_RESPAWN_AIRCRAFT); i++) {
    if (Pm_AircraftAllowed(i, team, false)) {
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
 * @return The Option of the aircraft that the skin, as `<aircraft>/<livery>`, is of, or `NULL`.
 */
static Option *aircraftOfSkin(const Select *select, const char *skin) {

  const Array *options = (Array *) select->options;
  for (size_t i = 0; i < options->count; i++) {
    Option *option = $(options, objectAtIndex, i);

    const char *name = Pm_Aircraft(optionAircraft(option))->name;
    const size_t length = strlen(name);

    if (!Str_CaseCompareN(skin, name, length) && skin[length] == '/') {
      return option;
    }
  }

  return NULL;
}

/**
 * @brief Selects the first Option where the variable's value is not offered, as an aircraft of the
 * other side's, which the server would replace with the first the pilot may fly anyway.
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
 * the aircraft the pilot last chose for a side, when they choose it again.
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
 * @brief Remembers the Option selected, as the one the pilot chose for the side.
 */
static void rememberChosen(const Select *select, char *chosen) {

  const Option *option = $(select, selectedOption);
  if (option) {
    Str_Copy(chosen, (const char *) option->value, MAX_QPATH);
  }
}

/**
 * @return The slot of the side the `team` setting names, in which its choices are remembered.
 */
static int32_t chosenSlot(void) {

  bool chosen;
  return requestedTeam(cgi.GetCvar("team")->string, &chosen) + 1;
}

/**
 * @brief Offers the liveries of the aircraft, by their names, each by the skin that sets it: the
 * pilot's own, if their skin is of this aircraft, or else the one they last chose of it, or else the
 * default. The preview shows the one selected, which is remembered for the side. With no aircraft,
 * none.
 */
static void reloadLiveries(RespawnViewController *self, int32_t aircraft, int32_t slot) {

  $(self->livery, removeAllOptions);

  if (aircraft < 0) {
    $(self->preview, setAircraft, NULL);
    return;
  }

  const char *name = Pm_Aircraft(aircraft)->name;
  const int32_t count = Cg_EnumerateLiveries(aircraft, liveries, MAX_RESPAWN_LIVERIES);

  for (int32_t i = 0; i < count; i++) {
    Str_Format(skins[i], sizeof(skins[i]), "%s/%s", name, liveries[i]);
    $(self->livery, addOption, liveries[i], skins[i]);
  }

  $((View *) self->livery, updateBindings, NULL);

  if (*chosenLiveries[aircraft]) {
    selectChosen(self->livery, va("%s/%s", name, chosenLiveries[aircraft]));
  }

  selectOffered(self->livery);

  rememberChosen(self->livery, chosenSkins[slot]);

  const Option *option = $(self->livery, selectedOption);
  $(self->preview, setAircraft, option ? (const char *) option->value : NULL);
}

/**
 * @brief Offers the bombs the aircraft carries, from none to all of them: the pilot's own, if the
 * aircraft carries that many, or else all of them. A load of more than four is offered in pairs, as
 * bombs hang from both sides of a rack. An aircraft that carries none shows the row disabled, at
 * none, and leaves the pilot's setting as it is for the next aircraft that carries some.
 */
static void reloadBombs(RespawnViewController *self, int32_t aircraft) {

  $(self->bombs, removeAllOptions);

  const int32_t max = aircraft < 0 ? 0 : Mini(Pm_Aircraft(aircraft)->maxBombs, MAX_RESPAWN_BOMBS);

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
    Str_Copy(setting, cgi.GetCvar("bombs")->string, sizeof(setting));

    $(self->bombs, addOption, "None", setting);
    $((View *) self->bombs, updateBindings, NULL);
    return;
  }

  const int32_t step = max > 4 ? 2 : 1;

  for (int32_t i = 0; i <= max; i += step) {
    Str_Format(bombCounts[i], sizeof(bombCounts[i]), "%d", i);
    $(self->bombs, addOption, bombCounts[i], bombCounts[i]);

    // an odd load is offered whole, after the pairs
    if (i < max && i + step > max) {
      Str_Format(bombCounts[max], sizeof(bombCounts[max]), "%d", max);
      $(self->bombs, addOption, bombCounts[max], bombCounts[max]);
    }
  }

  $((View *) self->bombs, updateBindings, NULL);

  if (!$(self->bombs, selectedOption)) {
    Option *all = $((Array *) self->bombs->options, lastObject);
    $(self->bombs, selectOption, all);
  }
}

/**
 * @brief Offers the aircraft of the side the `team` setting names: the one of the pilot's skin, if the
 * side flies it, or else the one they last chose for it, or else its first. The aircraft chosen offers
 * its liveries.
 */
static void reloadForTeam(RespawnViewController *self, const char *name) {

  bool chosen;
  const int32_t team = requestedTeam(name, &chosen);
  const int32_t slot = team + 1;

  Str_Copy(self->offeredTeam, name, sizeof(self->offeredTeam));

  reloadAircraft(self, team, chosen);

  // the aircraft of the pilot's skin, or the side's last choice, as the pilot's skin may be of the
  // other side's, with its liveries
  Option *option = aircraftOfSkin(self->aircraft, cgi.GetCvar("skin")->string);
  if (!option) {
    option = aircraftOfSkin(self->aircraft, chosenSkins[slot]);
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
 * @brief SelectDelegate for the livery, which is remembered for the side, and for the aircraft, and
 * previewed.
 */
static void didSelectLivery(Select *select, Option *option) {

  RespawnViewController *this = select->delegate.self;

  const char *skin = option->value;
  Str_Copy(chosenSkins[chosenSlot()], skin, MAX_QPATH);

  const Option *aircraft = $(this->aircraft, selectedOption);
  if (aircraft) {
    Str_Copy(chosenLiveries[optionAircraft(aircraft)], strchr(skin, '/') ? strchr(skin, '/') + 1 : "", MAX_QPATH);
  }

  $(this->preview, setAircraft, skin);
}

/**
 * @brief ButtonDelegate for Spawn: the pilot spawns as soon as their delay allows, and the menu
 * closes when they do. It is shown only once they have chosen where.
 */
static void didClickSpawn(Button *button) {

  RespawnViewController *this = button->delegate.self;

  if (!$(((ViewController *) this)->view, hasClassName, "picked")) {
    return;
  }

  Cg_Practice_Resume();

  cgi.Cbuf("respawn\n");

  this->requested = true;
}

/**
 * @brief ButtonDelegate for Menu: leaves the respawn menu for the main menu.
 */
static void didClickMenu(Button *button) {
  cgi.PopViewController();
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  RespawnViewController *this = (RespawnViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("place", &this->place),
    MakeOutlet("status", &this->status),
    MakeOutlet("aircraft", &this->aircraft),
    MakeOutlet("livery", &this->livery),
    MakeOutlet("fuel", &this->fuel),
    MakeOutlet("bombs", &this->bombs),
    MakeOutlet("preview", &this->preview),
    MakeOutlet("spawn", &this->spawn),
    MakeOutlet("menu", &this->menu)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/RespawnViewController.json", outlets);
  assert(view);

  this->spawn->delegate.didClick = didClickSpawn;
  this->spawn->delegate.self = self;

  this->menu->delegate.didClick = didClickMenu;
  this->menu->delegate.self = self;

  this->aircraft->delegate.didSelectOption = didSelectAircraft;
  this->aircraft->delegate.self = self;

  this->livery->delegate.didSelectOption = didSelectLivery;
  this->livery->delegate.self = self;

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/respawn/RespawnViewController.css");
  assert(self->view->stylesheet);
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
    Option *full = $((Array *) this->fuel->options, lastObject);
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

  // the aircraft of the side the pilot asks for, which changes as they choose a place of the other's
  const char *team = cgi.GetCvar("team")->string;
  if (Str_Compare(team, self->offeredTeam)) {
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

  const char *title = place ? place->title : "";
  if (Str_Compare(self->place->text->text ?: "", title)) {
    $(self->place->text, setText, title);
  }

  const int32_t seconds = cgi.client->frame.ps.stats[STAT_RESPAWN];

  const char *text;
  if (!picked) {
    text = "Choose an aerodrome or an air start";
  } else if (seconds > 0) {
    text = va(self->requested ? "Spawning in %d" : "Respawn in %d", seconds);
  } else {
    text = self->requested ? "Spawning" : "Ready";
  }

  if (Str_Compare(self->status->text->text ?: "", text)) {
    $(self->status->text, setText, text);
  }
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;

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
