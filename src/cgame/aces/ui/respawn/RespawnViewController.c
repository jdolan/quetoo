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
 * @brief The most aerodromes the menu offers one side.
 */
#define MAX_RESPAWN_AERODROMES 8

/**
 * @brief The most aircraft the menu offers.
 */
#define MAX_RESPAWN_AIRCRAFT 32

/**
 * @brief The Options' values, which they hold by reference: each aircraft's skin, and each of the
 * side's aerodromes' names.
 */
static char skins[MAX_RESPAWN_AIRCRAFT][MAX_QPATH];
static char aerodromes[MAX_RESPAWN_AERODROMES][MAX_QPATH];

/**
 * @brief The aircraft and the spawn the pilot last chose for each side, by its team, the first for
 * none, which the menu offers again as they choose that side again.
 */
static char chosenSkins[MAX_TEAMS + 1][MAX_QPATH];
static char chosenSpawns[MAX_TEAMS + 1][MAX_QPATH];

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

/**
 * @brief Orders aircraft, by their indices, by their titles.
 */
static int compareTitles(const void *a, const void *b) {
  return Str_Compare(Pm_Aircraft(*(const int32_t *) a)->title, Pm_Aircraft(*(const int32_t *) b)->title);
}

/**
 * @brief Offers the aircraft the side flew, by their titles, each by its skin: the pilot's own, where
 * it is of that aircraft, so that its variant is kept, or else its default. Until a side is chosen,
 * none.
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

  const char *skin = cgi.GetCvar("skin")->string;

  for (int32_t j = 0; j < count; j++) {
    const int32_t i = offered[j];
    const PMoveAircraft *a = Pm_Aircraft(i);
    const size_t length = strlen(a->name);

    if (!Str_CaseCompareN(skin, a->name, length) && skin[length] == '/') {
      Str_Copy(skins[i], skin, sizeof(skins[i]));
    } else {
      Str_Format(skins[i], sizeof(skins[i]), "%s/default", a->name);
    }

    $(self->aircraft, addOption, a->title, skins[i]);
  }
}

/**
 * @brief Offers anywhere; and in team play, where alone a choice is honoured, each of the side's
 * aerodromes, and the air.
 */
static void reloadSpawnPoints(RespawnViewController *self, int32_t team) {

  $(self->spawnPoint, removeAllOptions);
  $(self->spawnPoint, addOption, "Anywhere", "any");

  if (team == TEAM_NONE) {
    return;
  }

  const CollisionBsp *bsp = cgi.Bsp();
  int32_t count = 0;

  for (int32_t i = 1; i < bsp->numModels; i++) {
    const CollisionModel *model = &bsp->models[i];
    if (!model->entity || Str_Compare(cgi.EntityValue(model->entity, "classname")->string, "func_aerodrome")) {
      continue;
    }

    const char *name = cgi.EntityValue(model->entity, "name")->string;
    if (!*name || aerodromeTeam(model->bounds) != team) {
      continue;
    }

    if (count == MAX_RESPAWN_AERODROMES) {
      Cg_Warn("More than %d aerodromes for one side; %s is not offered\n", MAX_RESPAWN_AERODROMES, name);
      continue;
    }

    Str_Copy(aerodromes[count], name, sizeof(aerodromes[count]));
    $(self->spawnPoint, addOption, aerodromes[count], aerodromes[count]);
    count++;
  }

  $(self->spawnPoint, addOption, "In the air", "air");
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
 * @brief Offers the aircraft and the spawn points of the side the `team` setting names: those the
 * pilot has set, if the side offers them, or else those they last chose for it, or else its first.
 */
static void reloadForTeam(RespawnViewController *self, const char *name) {

  bool chosen;
  const int32_t team = requestedTeam(name, &chosen);
  const int32_t slot = team + 1;

  reloadAircraft(self, team, chosen);
  reloadSpawnPoints(self, team);

  $((View *) self->aircraft, updateBindings, NULL);
  $((View *) self->spawnPoint, updateBindings, NULL);

  selectChosen(self->aircraft, chosenSkins[slot]);
  selectChosen(self->spawnPoint, chosenSpawns[slot]);

  selectOffered(self->aircraft);
  selectOffered(self->spawnPoint);

  rememberChosen(self->aircraft, chosenSkins[slot]);
  rememberChosen(self->spawnPoint, chosenSpawns[slot]);

  const Option *option = $(self->aircraft, selectedOption);
  $(self->preview, setAircraft, option ? (const char *) option->value : NULL);
}

#pragma mark - Delegates

/**
 * @brief SelectDelegate for the side, which the aircraft and the spawn points follow.
 */
static void didSelectTeam(Select *select, Option *option) {
  reloadForTeam(select->delegate.self, option->value);
}

/**
 * @brief SelectDelegate for the aircraft, which is remembered for the side, and previewed.
 */
static void didSelectAircraft(Select *select, Option *option) {
  Str_Copy(chosenSkins[chosenSlot()], (const char *) option->value, MAX_QPATH);

  RespawnViewController *this = select->delegate.self;
  $(this->preview, setAircraft, (const char *) option->value);
}

/**
 * @brief SelectDelegate for the spawn, which is remembered for the side.
 */
static void didSelectSpawnPoint(Select *select, Option *option) {
  Str_Copy(chosenSpawns[chosenSlot()], (const char *) option->value, MAX_QPATH);
}

/**
 * @brief ButtonDelegate for Spawn: the pilot spawns as soon as their delay allows, and the menu
 * closes when they do.
 */
static void didClickSpawn(Button *button) {

  RespawnViewController *this = button->delegate.self;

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
    MakeOutlet("status", &this->status),
    MakeOutlet("team", &this->team),
    MakeOutlet("aircraft", &this->aircraft),
    MakeOutlet("preview", &this->preview),
    MakeOutlet("spawnPoint", &this->spawnPoint),
    MakeOutlet("spawn", &this->spawn),
    MakeOutlet("menu", &this->menu)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/RespawnViewController.json", outlets);
  assert(view);

  this->spawn->delegate.didClick = didClickSpawn;
  this->spawn->delegate.self = self;

  this->menu->delegate.didClick = didClickMenu;
  this->menu->delegate.self = self;

  this->team->delegate.didSelectOption = didSelectTeam;
  this->team->delegate.self = self;

  this->aircraft->delegate.didSelectOption = didSelectAircraft;
  this->aircraft->delegate.self = self;
  this->spawnPoint->delegate.didSelectOption = didSelectSpawnPoint;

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

  // the sides, by the names the server gives them, which the team setting holds
  $(this->team, removeAllOptions);
  for (int32_t i = 0; i < cgameState.numTeams; i++) {
    $(this->team, addOption, cgameState.teams[i].name, cgameState.teams[i].name);
  }

  $((View *) this->team, updateBindings, NULL);

  reloadForTeam(this, cgi.GetCvar("team")->string);

  $(this, update);
}

#pragma mark - RespawnViewController

/**
 * @fn void RespawnViewController::update(RespawnViewController *self)
 * @memberof RespawnViewController
 */
static void update(RespawnViewController *self) {

  const int32_t seconds = cgi.client->frame.ps.stats[STAT_RESPAWN];

  bool chosen;
  requestedTeam(cgi.GetCvar("team")->string, &chosen);

  const char *text;
  if (!chosen) {
    text = "Choose your side";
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
