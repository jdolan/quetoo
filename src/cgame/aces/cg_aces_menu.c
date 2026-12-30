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

#include <assert.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "cg_aces_menu.h"

/**
 * @see cg_aces_menu.h
 */
const CGameWorldSetting cgameWorldSettings[] = {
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
 * @see cg_aces_menu.h
 */
const size_t cgameNumWorldSettings = lengthof(cgameWorldSettings);

/**
 * @see cg_aces_menu.h
 */
const CGameRealismSetting cgameRealismSettings[] = {
  { "allowChart", "allow_chart" },
  { "allowIcons", "allow_icons" },
  { "allowAutoLevel", "allow_auto_level" },
  { "allowAutoMixture", "allow_auto_mixture" },
  { "allowAutoRadiator", "allow_auto_radiator" },
};

const size_t cgameNumRealismSettings = lengthof(cgameRealismSettings);

/**
 * @see cg_aces_menu.h
 */
const CGameWorldSetting *Cg_WorldSetting(const char *select) {

  for (size_t i = 0; i < cgameNumWorldSettings; i++) {
    if (!strcmp(cgameWorldSettings[i].select, select)) {
      return &cgameWorldSettings[i];
    }
  }

  return NULL;
}

#pragma mark - Reading entities

/**
 * @see cg_aces_menu.h
 */
size_t Cg_ScenarioAerodromes(const List *entities, CGameEntityValueFunc value, CGameScenarioAerodrome *aerodromes,
                           size_t max) {

  size_t count = 0;

  for (const ListNode *node = entities->head; node && count < max; node = node->next) {
    const Entity *entity = node->element;

    const char *classname = value(entity, "classname")->string;
    if (strncmp(classname, "func_aerodrome_team", 19) || (classname[19] != '1' && classname[19] != '2')) {
      continue;
    }

    // one that keeps no aircraft is idle, and the game leaves it out of the level
    if (!*value(entity, "aircraft")->string) {
      continue;
    }

    CGameScenarioAerodrome *a = &aerodromes[count++];
    memset(a, 0, sizeof(*a));

    snprintf(a->name, sizeof(a->name), "%s", value(entity, "name")->string);
    snprintf(a->aircraft, sizeof(a->aircraft), "%s", value(entity, "aircraft")->string);
    a->team = classname[19] - '0';
    a->air = !*value(entity, "mins")->string;
  }

  return count;
}

#pragma mark - Rewriting

typedef struct {
  char *chars;
  size_t length, capacity;
} CGameBuffer;

static void Cg_BufferAppend(CGameBuffer *buffer, const char *s, size_t n) {

  if (buffer->length + n + 1 > buffer->capacity) {
    buffer->capacity = (buffer->length + n + 1) * 2;
    buffer->chars = realloc(buffer->chars, buffer->capacity);
    assert(buffer->chars);
  }

  memcpy(buffer->chars + buffer->length, s, n);
  buffer->length += n;
  buffer->chars[buffer->length] = '\0';
}

static void Cg_BufferFormat(CGameBuffer *buffer, const char *fmt, ...) {

  char line[1024];

  va_list args;
  va_start(args, fmt);
  vsnprintf(line, sizeof(line), fmt, args);
  va_end(args);

  Cg_BufferAppend(buffer, line, strlen(line));
}

#define CGAME_SCENARIO_MAX_WORLD 64

typedef struct {
  char key[MAX_QPATH], value[MAX_QPATH];
} CGameWorldKey;

/**
 * @brief Reads the lines of `world`, each a key, a space and its value.
 */
static size_t Cg_ScenarioWorldKeys(const char *world, CGameWorldKey *keys) {

  size_t count = 0;

  while (world && *world && count < CGAME_SCENARIO_MAX_WORLD) {
    while (*world == '\t' || *world == ' ' || *world == '\n') {
      world++;
    }

    const char *eol = strchr(world, '\n');
    const size_t length = eol ? (size_t) (eol - world) : strlen(world);
    const char *space = memchr(world, ' ', length);

    if (length && space) {
      CGameWorldKey *key = &keys[count++];
      const size_t kl = (size_t) (space - world);
      const char *value = space + 1;
      size_t vl = length - kl - 1;

      memset(key, 0, sizeof(*key));
      memcpy(key->key, world, kl < sizeof(key->key) - 1 ? kl : sizeof(key->key) - 1);
      memcpy(key->value, value, vl < sizeof(key->value) - 1 ? vl : sizeof(key->value) - 1);
    }

    world += length;
  }

  return count;
}

/**
 * @brief Writes an entity, a pair to a line, but for the pairs that `keys` set, and then `keys`.
 */
static void Cg_ScenarioWrite(CGameBuffer *out, const Entity *entity, const CGameWorldKey *keys, size_t numKeys) {

  Cg_BufferAppend(out, "{\n", 2);

  for (const Entity *pair = entity; pair; pair = pair->next) {

    bool set = false;
    for (size_t i = 0; i < numKeys; i++) {
      set |= !strcmp(keys[i].key, pair->key);
    }

    if (!set) {
      Cg_BufferFormat(out, "\t\"%s\" \"%s\"\n", pair->key, pair->string);
    }
  }

  for (size_t i = 0; i < numKeys; i++) {
    Cg_BufferFormat(out, "\t\"%s\" \"%s\"\n", keys[i].key, keys[i].value);
  }

  Cg_BufferAppend(out, "}\n", 2);
}

/**
 * @return The choice of `scenario` that `entity` stays by, or `NULL` if it stays whatever is chosen.
 */
static bool *Cg_ScenarioChoice(CGameScenario *scenario, const Entity *entity, CGameEntityValueFunc value) {

  const char *classname = value(entity, "classname")->string;

  if (!strncmp(classname, "func_balloon_team", 17)) {
    return &scenario->balloons;
  }

  if (!strncmp(classname, "func_artillery_team", 19)) {
    return &scenario->artillery;
  }

  if (!strncmp(classname, "func_flak_team", 14) || !strncmp(classname, "func_searchlight_team", 21)) {
    return &scenario->flak;
  }

  if (!strncmp(classname, "func_machine_gun_nest_team", 26)) {
    return &scenario->nests;
  }

  // a lorry, a car of a train and a vessel, of a team or a civilian's: func_vehicle, func_vehicle_team1 and the rest
  if (!strncmp(classname, "func_vehicle", 12)) {
    return &scenario->vehicles;
  }

  if (!strncmp(classname, "func_train", 10)) {
    return &scenario->trains;
  }

  if (!strncmp(classname, "func_vessel", 11)) {
    return &scenario->vessels;
  }

  // the points that an artillery piece fires at
  if (!strcmp(classname, "info_notnull") && *value(entity, "team")->string) {
    return &scenario->artillery;
  }

  return NULL;
}

/**
 * @brief The choices of a scenario, by the names that the worldspawn's `without` lists those left out by.
 */
static const struct {
  const char *name;
  size_t offset;
} scenarioChoices[] = {
  { "balloons", offsetof(CGameScenario, balloons) },
  { "artillery", offsetof(CGameScenario, artillery) },
  { "flak", offsetof(CGameScenario, flak) },
  { "nests", offsetof(CGameScenario, nests) },
  { "vehicles", offsetof(CGameScenario, vehicles) },
  { "trains", offsetof(CGameScenario, trains) },
  { "vessels", offsetof(CGameScenario, vessels) },
};

/**
 * @see cg_aces_menu.h
 */
char *Cg_ScenarioRewrite(const List *entities, CGameEntityValueFunc value, const CGameScenario *scenario) {

  CGameBuffer out = { 0 };
  Cg_BufferAppend(&out, "", 0);

  CGameWorldKey keys[CGAME_SCENARIO_MAX_WORLD + 1];
  size_t numKeys = Cg_ScenarioWorldKeys(scenario->world, keys);

  CGameScenario choices = *scenario;

  // what is left out is told of by name, as a scenario that has none of a thing may never have had any
  CGameWorldKey without = { .key = "without" };
  for (size_t i = 0; i < lengthof(scenarioChoices); i++) {
    if (!*(const bool *) ((const char *) scenario + scenarioChoices[i].offset)) {
      const size_t length = strlen(without.value);
      snprintf(without.value + length, sizeof(without.value) - length, "%s%s", length ? " " : "", scenarioChoices[i].name);
    }
  }

  if (*without.value) {
    keys[numKeys++] = without;
  }

  // the flights that fly a raid of the template, and are not added as free flights
  bool routed[CGAME_SCENARIO_MAX_FLIGHTS] = { 0 };

  for (const ListNode *node = entities->head; node; node = node->next) {
    const Entity *entity = node->element;

    const char *classname = value(entity, "classname")->string;

    if (!strcmp(classname, "worldspawn")) {
      Cg_ScenarioWrite(&out, entity, keys, numKeys);
      continue;
    }

    if (!strcmp(classname, "info_flight")) {
      // a raid of the template flies only if a flight asks for its aircraft from its field, and then with the
      // count asked for
      const char *aerodrome = value(entity, "aerodrome")->string;
      const char *aircraft = value(entity, "aircraft")->string;

      for (size_t i = 0; i < scenario->numFlights; i++) {
        const CGameScenarioFlight *flight = &scenario->flights[i];
        if (flight->count > 0 && !routed[i] && flight->aircraft && flight->aerodrome &&
            !strcmp(flight->aerodrome, aerodrome) && !strcmp(flight->aircraft, aircraft) &&
            *value(entity, "target")->string) {
          Cg_BufferFormat(&out, "{\n\t\"classname\" \"info_flight\"\n\t\"name\" \"%s\"\n\t\"aerodrome\" \"%s\"\n"
                                "\t\"target\" \"%s\"\n\t\"aircraft\" \"%s\"\n\t\"count\" \"%d\"\n"
                                "\t\"delay\" \"0\"\n}\n",
                          value(entity, "name")->string, aerodrome, value(entity, "target")->string, aircraft,
                          flight->count);
          routed[i] = true;
          break;
        }
      }
      continue;
    }

    const bool *choice = Cg_ScenarioChoice(&choices, entity, value);
    if (!choice || *choice) {
      Cg_ScenarioWrite(&out, entity, NULL, 0);
    }
  }

  for (size_t i = 0; i < scenario->numFlights; i++) {
    const CGameScenarioFlight *flight = &scenario->flights[i];

    if (flight->count > 0 && !routed[i] && flight->aircraft && *flight->aircraft && flight->aerodrome && *flight->aerodrome) {
      Cg_BufferFormat(&out, "{\n\t\"classname\" \"info_flight\"\n\t\"name\" \"%s\"\n\t\"aerodrome\" \"%s\"\n"
                            "\t\"aircraft\" \"%s\"\n\t\"count\" \"%d\"\n\t\"delay\" \"0\"\n}\n",
                      flight->name, flight->aerodrome, flight->aircraft, flight->count);
    }
  }

  return out.chars;
}

#pragma mark - Reading back

/**
 * @see cg_aces_menu.h
 */
void Cg_ScenarioRead(const List *entities, CGameEntityValueFunc value, CGameScenario *scenario) {

  memset(scenario, 0, sizeof(*scenario));

  for (const ListNode *node = entities->head; node; node = node->next) {
    const Entity *entity = node->element;
    const char *classname = value(entity, "classname")->string;

    if (!strcmp(classname, "worldspawn")) {
      const char *without = value(entity, "without")->string;
      for (size_t i = 0; i < lengthof(scenarioChoices); i++) {
        *(bool *) ((char *) scenario + scenarioChoices[i].offset) = !strstr(without, scenarioChoices[i].name);
      }
    } else if (!strcmp(classname, "info_flight") && scenario->numFlights < CGAME_SCENARIO_MAX_FLIGHTS) {
      scenario->flights[scenario->numFlights++] = (CGameScenarioFlight) {
        .name = value(entity, "name")->string,
        .count = value(entity, "count")->integer,
        .aircraft = value(entity, "aircraft")->string,
        .aerodrome = value(entity, "aerodrome")->string,
      };
    }
  }
}

/**
 * @see cg_aces_menu.h
 */
bool Cg_ScenarioHasKeys(const List *entities, CGameEntityValueFunc value, const char *keys) {

  CGameWorldKey has[CGAME_SCENARIO_MAX_WORLD];
  const size_t count = Cg_ScenarioWorldKeys(keys, has);

  for (const ListNode *node = entities->head; node; node = node->next) {
    const Entity *entity = node->element;

    if (!strcmp(value(entity, "classname")->string, "worldspawn")) {
      for (size_t i = 0; i < count; i++) {
        if (strcmp(value(entity, has[i].key)->string, has[i].value)) {
          return false;
        }
      }
      return true;
    }
  }

  return false;
}

/**
 * @see cg_aces_menu.h
 */
int32_t Cg_LeadingTeam(const int32_t *points, const int32_t *objectives, size_t count, bool *onObjectives) {

  *onObjectives = false;

  if (count < 2) {
    return -1;
  }

  size_t first = 0, second = 1;
  for (size_t i = 0; i < count; i++) {
    const bool ahead = objectives[i] != objectives[first] ? objectives[i] > objectives[first] : points[i] > points[first];
    if (ahead) {
      second = first;
      first = i;
    } else if (i != first &&
               (second == first || (objectives[i] != objectives[second] ? objectives[i] > objectives[second] : points[i] > points[second]))) {
      second = i;
    }
  }

  if (objectives[first] == objectives[second] && points[first] == points[second]) {
    return -1;
  }

  *onObjectives = objectives[first] != objectives[second];
  return (int32_t) first;
}
