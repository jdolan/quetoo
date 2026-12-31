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

#pragma once

#include "shared/shared.h"
#include "collision/entity.h"

/**
 * @file
 * @brief What aces's Create and Sortie tabs share, and what the Sortie tab does that needs no views: the time, the
 * season and the weather that a tab offers, and the rewriting of a map's sortie template, which is a scenario, for a flight. They are apart
 * from the views so that a test may run them.
 */

/**
 * @brief An option of a world setting: its title, and the keys that it writes, one to a line, each a tab, the key, a
 * space and its value, and a newline.
 */
typedef struct {
  const char *title, *keys;
} CGameWorldOption;

/**
 * @brief A setting of the world that a tab offers in a Select: the Select's identifier and its options.
 */
typedef struct {
  const char *select;
  CGameWorldOption options[8];
} CGameWorldSetting;

/**
 * @brief The time, the season and the weather that the Time, Wind and Sky boxes offer: each Select's options, and
 * the keys of the map list entry or the scenario that each writes.
 * @remarks The times are local solar time, at which the sun is due south at noon: early morning and late afternoon
 * are a low sun in winter, and evening is the golden hour in summer and dark in winter. A cloud height sets the
 * clouds' bases and tops together, so that the tops are never beneath the bases, where no cloud forms. A
 * precipitation sets the rain, the snow and the ash together, so that rain over a winter scenario stops its snow.
 * The wind blows from the point that its Select names, toward the yaw that `wind_angle` keeps: 0 is east, and so
 * from the west.
 */
extern const CGameWorldSetting cgameWorldSettings[];
extern const size_t cgameNumWorldSettings;

/**
 * @return The world setting of the Select `select`, or `NULL`.
 */
const CGameWorldSetting *Cg_WorldSetting(const char *select);

/**
 * @brief A realism that the Realism box offers: the Select and the key that it writes, which outranks the
 * scenario's, as the server's `g_allow*` does.
 */
typedef struct {
  const char *select, *key;
} CGameRealismSetting;

extern const CGameRealismSetting cgameRealismSettings[];
extern const size_t cgameNumRealismSettings;

/**
 * @brief The team that is ahead of every other, as the game reckons it: on objective points, where they
 * differ, which they do only where the level plays for them, or else on points.
 * @param points Each team's points.
 * @param objectives Each team's objective points.
 * @param count The number of teams.
 * @param onObjectives Set to true if it is ahead on objective points.
 * @return The index of the team, or -1 if the match is drawn.
 */
int32_t Cg_LeadingTeam(const int32_t *points, const int32_t *objectives, size_t count, bool *onObjectives);

/**
 * @brief The scenario that the Sortie tab starts from, `scenarios/<map>/sortie-template.ent`, which holds all that its
 * map can have, and the scenario that it writes to play. Both are sorties by name, which no other menu lists.
 */
#define CGAME_SCENARIO_TEMPLATE "sortie-template"
#define CGAME_SCENARIO_PLAYED "sortie-tmp"

/**
 * @brief Reads an entity's key, as `Entity_Value` and `cgi.EntityValue` do.
 */
typedef const Entity *(*CGameEntityValueFunc)(const Entity *entity, const char *key);

/**
 * @brief An aerodrome of a scenario's map: a field, or an air start, and the aircraft that it keeps.
 */
typedef struct {

  /**
   * @brief The aerodrome's name, which a flight and the `spawn` setting name it by.
   */
  char name[MAX_QPATH];

  /**
   * @brief The aerodrome's team, 1 or 2.
   */
  int32_t team;

  /**
   * @brief True if the aerodrome is an air start, where a pilot starts aloft, rather than a field.
   */
  bool air;

  /**
   * @brief The aircraft that it keeps, by name, and separated by spaces, or `PM_AIRCRAFT_ALL`.
   */
  char aircraft[512];
} CGameScenarioAerodrome;

/**
 * @brief Reads the aerodromes of a scenario's entities, in the order they are defined, but for those that it leaves
 * idle, which keep no aircraft.
 * @param entities The scenario's entities, a List of `Entity *`, as the template of `CGAME_SCENARIO_TEMPLATE` loads.
 * @param value Reads an entity's key, as `Entity_Value` does, which this file, in a module, can not link.
 * @param aerodromes The aerodromes.
 * @param max The number that `aerodromes` holds.
 * @return The number of aerodromes read.
 */
size_t Cg_ScenarioAerodromes(const List *entities, CGameEntityValueFunc value, CGameScenarioAerodrome *aerodromes,
                           size_t max);

/**
 * @brief A flight that the player asks of a scenario: `count` pilots of `aircraft` from the aerodrome named.
 */
typedef struct {
  const char *name;
  int32_t count;
  const char *aircraft;
  const char *aerodrome;
} CGameScenarioFlight;

#define CGAME_SCENARIO_MAX_FLIGHTS 8

/**
 * @brief The things of a scenario that the player may leave out: the balloons, the artillery, the anti-aircraft guns, the
 * machine-gun nests, and the vehicles, the trains and the vessels of either team and of none.
 */
typedef enum {
  CGAME_CHOICE_BALLOONS,
  CGAME_CHOICE_ARTILLERY,
  CGAME_CHOICE_FLAK,
  CGAME_CHOICE_NESTS,
  CGAME_CHOICE_VEHICLES,
  CGAME_CHOICE_TRAINS,
  CGAME_CHOICE_VESSELS,
  CGAME_CHOICE_COUNT
} CGameScenarioChoice;

/**
 * @brief What the player asks of a scenario.
 */
typedef struct {

  /**
   * @brief Whether each of the scenario's choices stays, indexed by `CGameScenarioChoice`.
   */
  bool choices[CGAME_CHOICE_COUNT];

  /**
   * @brief The keys that the world is given: the season, the time and the weather, and the realism, one to a line, as
   * the options of `cgameWorldSettings` write them. The scenario's own are replaced where they are set here.
   */
  const char *world;

  /**
   * @brief The flights to add, which fly free, and hunt as any bot does.
   */
  CGameScenarioFlight flights[CGAME_SCENARIO_MAX_FLIGHTS];
  size_t numFlights;
} CGameScenario;

/**
 * @brief Rewrites a scenario's entities to honour what the player asks: the entities of a class the player does not
 * want are left out (the artillery with the targets it fires at), the world is set, and the flights are added. The
 * template's own flights are left out, but a flight that asks for a bomber of the template from its field flies that
 * raid's route, and any other flies free. Comments are not kept. The worldspawn's `without` names what was left out.
 * @param entities The scenario's entities, a List of `Entity *`.
 * @param value Reads an entity's key, as `Entity_Value` does.
 * @param scenario What the player asks.
 * @return The rewritten text, which the caller frees with `free`.
 */
char *Cg_ScenarioRewrite(const List *entities, CGameEntityValueFunc value, const CGameScenario *scenario);

/**
 * @brief Reads what `entities` hold of a scenario, as `Cg_ScenarioRewrite` writes it: the flights, and the choices, each
 * made but for those that the worldspawn's `without` names, so that one which a sortie is older than is made too. The
 * strings are the entities' own, and `world` is left `NULL`.
 * @see Cg_ScenarioHasKeys
 */
void Cg_ScenarioRead(const List *entities, CGameEntityValueFunc value, CGameScenario *scenario);

/**
 * @return True if the worldspawn of `entities` has all of `keys`, an option of `cgameWorldSettings`, say, as they are.
 */
bool Cg_ScenarioHasKeys(const List *entities, CGameEntityValueFunc value, const char *keys);
