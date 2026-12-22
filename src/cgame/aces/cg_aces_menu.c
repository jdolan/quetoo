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
 * @brief Finds the next `{ ... }` of `s`, past whitespace and comments, and a quoted string's braces.
 * @return What follows the entity, or `NULL` if there is none, or it is not closed.
 */
static const char *Cg_SortieNextEntity(const char *s, const char **start, const char **end) {

  while (*s) {
    if (*s == '/' && s[1] == '/') {
      while (*s && *s != '\n') {
        s++;
      }
    } else if (*s == '{') {
      break;
    } else {
      s++;
    }
  }

  if (*s != '{') {
    return NULL;
  }

  *start = s++;

  bool quoted = false;
  for (; *s; s++) {
    if (*s == '"') {
      quoted = !quoted;
    } else if (*s == '}' && !quoted) {
      *end = ++s;
      return s;
    }
  }

  return NULL;
}

/**
 * @brief Reads the next quoted string of an entity.
 * @return What follows it, or `NULL` at the entity's end.
 */
static const char *Cg_SortieNextString(const char *s, const char *end, const char **string, size_t *length) {

  while (s < end && *s != '"') {
    s++;
  }

  if (s >= end) {
    return NULL;
  }

  *string = ++s;
  while (s < end && *s != '"') {
    s++;
  }

  *length = (size_t) (s - *string);
  return s < end ? s + 1 : NULL;
}

/**
 * @brief Copies the value of `key` in the entity into `value`, or empties it.
 * @return True if the entity has the key.
 */
static bool Cg_SortieValue(const char *start, const char *end, const char *key, char *value, size_t size) {

  const size_t keyLength = strlen(key);
  const char *s = start, *k, *v;
  size_t kl, vl;

  *value = '\0';

  while ((s = Cg_SortieNextString(s, end, &k, &kl)) && (s = Cg_SortieNextString(s, end, &v, &vl))) {
    if (kl == keyLength && !strncmp(k, key, kl)) {
      vl = vl < size - 1 ? vl : size - 1;
      memcpy(value, v, vl);
      value[vl] = '\0';
      return true;
    }
  }

  return false;
}

/**
 * @see cg_aces_menu.h
 */
size_t Cg_SortieAerodromes(const char *source, CGameSortieAerodrome *aerodromes, size_t max) {

  size_t count = 0;
  const char *s = source, *start, *end;

  while (count < max && (s = Cg_SortieNextEntity(s, &start, &end))) {

    char classname[MAX_QPATH];
    Cg_SortieValue(start, end, "classname", classname, sizeof(classname));

    if (strncmp(classname, "func_aerodrome_team", 19) || (classname[19] != '1' && classname[19] != '2')) {
      continue;
    }

    CGameSortieAerodrome *a = &aerodromes[count++];
    memset(a, 0, sizeof(*a));

    char mins[MAX_QPATH];
    Cg_SortieValue(start, end, "name", a->name, sizeof(a->name));
    Cg_SortieValue(start, end, "aircraft", a->aircraft, sizeof(a->aircraft));
    a->team = classname[19] - '0';
    a->air = !Cg_SortieValue(start, end, "mins", mins, sizeof(mins));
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

#define CGAME_SORTIE_MAX_WORLD 64

typedef struct {
  char key[MAX_QPATH], value[MAX_QPATH];
} CGameWorldKey;

/**
 * @brief Reads the lines of `world`, each a key, a space and its value.
 */
static size_t Cg_SortieWorldKeys(const char *world, CGameWorldKey *keys) {

  size_t count = 0;

  while (world && *world && count < CGAME_SORTIE_MAX_WORLD) {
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
 * @brief Writes the worldspawn of `start` to `end`, with its keys but for those that `keys` set, and then `keys`.
 */
static void Cg_SortieWorldspawn(CGameBuffer *out, const char *start, const char *end, const CGameWorldKey *keys,
                                size_t numKeys) {

  Cg_BufferAppend(out, "{\n", 2);

  const char *s = start, *k, *v;
  size_t kl, vl;

  while ((s = Cg_SortieNextString(s, end, &k, &kl)) && (s = Cg_SortieNextString(s, end, &v, &vl))) {

    bool set = false;
    for (size_t i = 0; i < numKeys; i++) {
      set |= strlen(keys[i].key) == kl && !strncmp(keys[i].key, k, kl);
    }

    if (!set) {
      Cg_BufferFormat(out, "\t\"%.*s\" \"%.*s\"\n", (int) kl, k, (int) vl, v);
    }
  }

  for (size_t i = 0; i < numKeys; i++) {
    Cg_BufferFormat(out, "\t\"%s\" \"%s\"\n", keys[i].key, keys[i].value);
  }

  Cg_BufferAppend(out, "}\n", 2);
}

/**
 * @see cg_aces_menu.h
 */
char *Cg_SortieRewrite(const char *source, const CGameSortie *sortie) {

  CGameBuffer out = { 0 };
  Cg_BufferAppend(&out, "", 0);

  CGameWorldKey keys[CGAME_SORTIE_MAX_WORLD];
  const size_t numKeys = Cg_SortieWorldKeys(sortie->world, keys);

  // the flights that fly a raid of the template, and are not added as free flights
  bool routed[CGAME_SORTIE_MAX_FLIGHTS] = { 0 };

  const char *s = source, *start, *end;
  while ((s = Cg_SortieNextEntity(s, &start, &end))) {

    char classname[MAX_QPATH], team[MAX_QPATH];
    Cg_SortieValue(start, end, "classname", classname, sizeof(classname));

    if (!strcmp(classname, "worldspawn")) {
      Cg_SortieWorldspawn(&out, start, end, keys, numKeys);
      continue;
    }

    bool keep = true;

    if (!strcmp(classname, "info_flight")) {
      // a raid of the template flies only if a flight asks for its aircraft from its field, and then with the
      // count asked for
      char aerodrome[MAX_QPATH], aircraft[MAX_QPATH], target[MAX_QPATH], name[MAX_QPATH];
      Cg_SortieValue(start, end, "aerodrome", aerodrome, sizeof(aerodrome));
      Cg_SortieValue(start, end, "aircraft", aircraft, sizeof(aircraft));
      Cg_SortieValue(start, end, "target", target, sizeof(target));
      Cg_SortieValue(start, end, "name", name, sizeof(name));

      for (size_t i = 0; i < sortie->numFlights; i++) {
        const CGameSortieFlight *flight = &sortie->flights[i];
        if (flight->count > 0 && !routed[i] && flight->aircraft && flight->aerodrome &&
            !strcmp(flight->aerodrome, aerodrome) && !strcmp(flight->aircraft, aircraft) && *target) {
          Cg_BufferFormat(&out, "{\n\t\"classname\" \"info_flight\"\n\t\"name\" \"%s\"\n\t\"aerodrome\" \"%s\"\n"
                                "\t\"target\" \"%s\"\n\t\"aircraft\" \"%s\"\n\t\"count\" \"%d\"\n"
                                "\t\"delay\" \"0\"\n}\n",
                          name, aerodrome, target, aircraft, flight->count);
          routed[i] = true;
          break;
        }
      }
      continue;
    }

    if (!strncmp(classname, "misc_balloon_team", 17)) {
      keep = sortie->balloons;
    } else if (!strncmp(classname, "func_artillery_team", 19)) {
      keep = sortie->artillery;
    } else if (!strncmp(classname, "func_flak_team", 14)) {
      keep = sortie->flak;
    } else if (!strncmp(classname, "func_machine_gun_nest_team", 26)) {
      keep = sortie->nests;
    } else if (!strcmp(classname, "info_notnull") && Cg_SortieValue(start, end, "team", team, sizeof(team)) && *team) {
      // the points that an artillery piece fires at
      keep = sortie->artillery;
    }

    if (keep) {
      Cg_BufferAppend(&out, start, (size_t) (end - start));
      Cg_BufferAppend(&out, "\n", 1);
    }
  }

  for (size_t i = 0; i < sortie->numFlights; i++) {
    const CGameSortieFlight *flight = &sortie->flights[i];

    if (flight->count > 0 && !routed[i] && flight->aircraft && *flight->aircraft && flight->aerodrome && *flight->aerodrome) {
      Cg_BufferFormat(&out, "{\n\t\"classname\" \"info_flight\"\n\t\"name\" \"%s\"\n\t\"aerodrome\" \"%s\"\n"
                            "\t\"aircraft\" \"%s\"\n\t\"count\" \"%d\"\n\t\"delay\" \"0\"\n}\n",
                      flight->name, flight->aerodrome, flight->aircraft, flight->count);
    }
  }

  return out.chars;
}
