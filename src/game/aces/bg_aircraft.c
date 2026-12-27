/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or(at your option) any later version.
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

#include "bg_aircraft.h"

#include <Objectively/Boole.h>
#include <Objectively/Data.h>
#include <Objectively/JSONContext.h>
#include <Objectively/Number.h>
#include <Objectively/String.h>

/**
 * @brief The engines and the guns the roster's aircraft name, each read once for each roster.
 */
#define MAX_ENGINES MAX_AIRCRAFT
#define MAX_GUN_TYPES 16

static PMoveEngine engines[MAX_ENGINES];
static int32_t numEngines;

static PMoveGun gunTypes[MAX_GUN_TYPES];
static int32_t numGunTypes;

/**
 * @brief The roster, in the server's order. An empty roster's one aircraft is zeroed.
 */
static PMoveAircraft roster[MAX_AIRCRAFT];
static int32_t numAircraft;

/**
 * @brief The types of bomb, each by its actual mass. The first, the 20 lb Cooper, is the one that every
 * other's blast and size are reckoned from (`Pm_BombScale`), and a bomb of no load's type is one.
 *
 * The British are the Air Ministry's, by their leaflets in "Details of Aerial Bombs" (1918), but for the
 * 1,650 lb SN, which came after it. The French are Michelin's 115 mm bomb, 32 of which a Breguet 14 B.2
 * carried, and the 155 mm "bombe de pénétration", type A. The German are the 10 kg Carbonit, of 1915,
 * and the PuW bombs that replaced it in 1916. Italian bombs, which no source we found names, are flown
 * as the PuW of their mass. See GitHub issue #1242.
 */
static const PMoveBomb bombTypes[] = {
  { "20lb", "20 lb Cooper", 10.9f },
  { "112lb", "112 lb", 52.8f },
  { "250lb", "250 lb", 113.4f },
  { "1650lb", "1,650 lb SN", 748.4f },
  { "8kg", "8 kg", 8.f },
  { "40kg", "40 kg", 40.f },
  { "10kg", "10 kg Carbonit", 10.f },
  { "12.5kg", "12.5 kg", 12.5f },
  { "50kg", "50 kg", 50.f },
  { "100kg", "100 kg", 100.f },
  { "300kg", "300 kg", 300.f },
};

/**
 * @brief The types of bomb that an event's byte may name.
 */
static_assert(lengthof(bombTypes) <= UINT8_MAX, "a type of bomb must fit a byte");

/**
 * @brief The deepest that parts may nest.
 */
#define MAX_PART_DEPTH 8

#pragma mark - Reading

/**
 * @see bg_aircraft.h
 */
void Pm_ReadError(PMoveReader *reader, const char *fmt, ...) {

  if (*reader->error) {
    return;
  }

  char message[MAX_STRING_CHARS];

  va_list args;
  va_start(args, fmt);
  vsnprintf(message, sizeof(message), fmt, args);
  va_end(args);

  Str_Format(reader->error, sizeof(reader->error), "%s: %s", reader->path, message);
}

/**
 * @brief Writes a value's place in its file, such as `parts[2].hub`, to `place`.
 */
static const char *Pm_ReadPlace(char *place, size_t size, const char *where, const char *key) {

  if (where) {
    Str_Format(place, size, "%s.%s", where, key);
  } else {
    Str_Copy(place, key, size);
  }

  return place;
}

/**
 * @see bg_aircraft.h
 */
Dictionary *Pm_ReadFile(PMoveReader *reader, const PMoveFiles *files, const char *path) {

  Str_Copy(reader->path, path, sizeof(reader->path));

  void *buffer;
  const int64_t length = files->LoadFile(path, &buffer);
  if (length == -1) {
    Pm_ReadError(reader, "not found");
    return NULL;
  }

  Data *data = $$(Data, dataWithConstMemory, buffer, (size_t) length);
  JSONContext *context = $(alloc(JSONContext), init);

  ident root = $(context, objectFromData, data, 0);
  if (root == NULL) {
    const Error *error = context->errors ? $(context->errors, firstObject) : NULL;
    Pm_ReadError(reader, "%s", error ? error->message->chars : "empty");
  } else if (!$((Object *) root, isKindOfClass, _Dictionary())) {
    Pm_ReadError(reader, "must hold an object");
    root = release(root);
  }

  release(context);
  release(data);

  files->FreeFile(buffer);

  return root;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadKeys(PMoveReader *reader, const Dictionary *object, const char *where, const char *const *keys) {

  bool known = true;

  Array *all = $(object, allKeys);
  for (size_t i = 0; i < all->count && known; i++) {
    const String *key = $(all, objectAtIndex, i);

    known = false;
    for (const char *const *k = keys; *k && !known; k++) {
      known = !strcmp(*k, key->chars);
    }

    if (!known) {
      char place[MAX_QPATH];
      Pm_ReadError(reader, "unknown key %s", Pm_ReadPlace(place, sizeof(place), where, key->chars));
    }
  }

  release(all);
  return known;
}

/**
 * @return The value of `object` at `key`, if it is a `clazz`, or `NULL`, with an error if it is
 * missing and `required`, or is not a `clazz`.
 */
static ident Pm_ReadValue(PMoveReader *reader, const Dictionary *object, const char *where, const char *key,
                          const Class *clazz, const char *expected, bool required) {

  char place[MAX_QPATH];

  ident value = $(object, objectForKeyPath, key);
  if (value == NULL) {
    if (required) {
      Pm_ReadError(reader, "%s is missing", Pm_ReadPlace(place, sizeof(place), where, key));
    }
    return NULL;
  }

  if (!$((Object *) value, isKindOfClass, clazz)) {
    Pm_ReadError(reader, "%s must be %s", Pm_ReadPlace(place, sizeof(place), where, key), expected);
    return NULL;
  }

  return value;
}

/**
 * @brief Reads the `count` numbers of `array`, which must hold that many.
 */
static bool Pm_ReadNumbers(PMoveReader *reader, const Array *array, const char *place, float *numbers, size_t count) {

  if (array->count != count) {
    Pm_ReadError(reader, "%s must hold %zu numbers", place, count);
    return false;
  }

  for (size_t i = 0; i < count; i++) {
    const Object *value = $(array, objectAtIndex, i);
    if (!$(value, isKindOfClass, _Number())) {
      Pm_ReadError(reader, "%s must hold %zu numbers", place, count);
      return false;
    }

    numbers[i] = (float) ((const Number *) value)->value;
    if (!isfinite(numbers[i])) {
      Pm_ReadError(reader, "%s is out of range", place);
      return false;
    }
  }

  return true;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadFloat(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, float *value, bool required) {

  const Number *number = Pm_ReadValue(reader, object, where, key, _Number(), "a number", required);
  if (number == NULL) {
    return false;
  }

  const float f = (float) number->value;
  if (!isfinite(f)) {
    char place[MAX_QPATH];
    Pm_ReadError(reader, "%s is out of range", Pm_ReadPlace(place, sizeof(place), where, key));
    return false;
  }

  *value = f;
  return true;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadInt(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, int32_t *value, bool required) {

  const Number *number = Pm_ReadValue(reader, object, where, key, _Number(), "a whole number", required);
  if (number == NULL) {
    return false;
  }

  if (number->value < INT32_MIN || number->value > INT32_MAX || number->value != (int32_t) number->value) {
    char place[MAX_QPATH];
    Pm_ReadError(reader, "%s must be a whole number", Pm_ReadPlace(place, sizeof(place), where, key));
    return false;
  }

  *value = (int32_t) number->value;
  return true;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadBool(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, bool *value, bool required) {

  const Boole *boolean = Pm_ReadValue(reader, object, where, key, _Boole(), "true or false", required);
  if (boolean == NULL) {
    return false;
  }

  *value = boolean->value;
  return true;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadString(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, char *value, size_t size, bool required) {

  const String *string = Pm_ReadValue(reader, object, where, key, _String(), "a string", required);
  if (string == NULL) {
    return false;
  }

  if (string->length >= size) {
    char place[MAX_QPATH];
    Pm_ReadError(reader, "%s is longer than %zu characters", Pm_ReadPlace(place, sizeof(place), where, key), size - 1);
    return false;
  }

  Str_Copy(value, string->chars, size);
  return true;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadVec3(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, Vec3 *value, bool required) {

  const Array *array = Pm_ReadValue(reader, object, where, key, _Array(), "three numbers", required);
  if (array == NULL) {
    return false;
  }

  char place[MAX_QPATH];
  Vec3 v;

  if (!Pm_ReadNumbers(reader, array, Pm_ReadPlace(place, sizeof(place), where, key), v.xyz, 3)) {
    return false;
  }

  *value = v;
  return true;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadPair(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, float *a, float *b, bool required) {

  const Array *array = Pm_ReadValue(reader, object, where, key, _Array(), "two numbers", required);
  if (array == NULL) {
    return false;
  }

  char place[MAX_QPATH];
  float pair[2];

  if (!Pm_ReadNumbers(reader, array, Pm_ReadPlace(place, sizeof(place), where, key), pair, 2)) {
    return false;
  }

  *a = pair[0];
  *b = pair[1];
  return true;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadEnum(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, const char *const *names, int32_t count, int32_t *value, bool required) {

  const String *string = Pm_ReadValue(reader, object, where, key, _String(), "a string", required);
  if (string == NULL) {
    return false;
  }

  for (int32_t i = 0; i < count; i++) {
    if (!strcmp(names[i], string->chars)) {
      *value = i;
      return true;
    }
  }

  char place[MAX_QPATH];
  Pm_ReadError(reader, "%s: \"%s\" is not one of its values", Pm_ReadPlace(place, sizeof(place), where, key), string->chars);
  return false;
}

/**
 * @see bg_aircraft.h
 */
const Array *Pm_ReadArray(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, size_t capacity, bool required) {

  const Array *array = Pm_ReadValue(reader, object, where, key, _Array(), "an array", required);
  if (array == NULL) {
    return NULL;
  }

  if (array->count > capacity) {
    char place[MAX_QPATH];
    Pm_ReadError(reader, "%s holds %zu, but may hold %zu", Pm_ReadPlace(place, sizeof(place), where, key), array->count, capacity);
    return NULL;
  }

  return array;
}

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadNumbersAt(PMoveReader *reader, const Array *array, const char *where, size_t index, float *numbers, size_t count) {

  char place[MAX_QPATH];
  Str_Format(place, sizeof(place), "%s[%zu]", where, index);

  const Object *element = $(array, objectAtIndex, index);
  if (!$(element, isKindOfClass, _Array())) {
    Pm_ReadError(reader, "%s must hold %zu numbers", place, count);
    return false;
  }

  return Pm_ReadNumbers(reader, (const Array *) element, place, numbers, count);
}

/**
 * @see bg_aircraft.h
 */
const Dictionary *Pm_ReadElement(PMoveReader *reader, const Array *array, const char *where, size_t index) {

  const Object *element = $(array, objectAtIndex, index);
  if (!$(element, isKindOfClass, _Dictionary())) {
    Pm_ReadError(reader, "%s[%zu] must be an object", where, index);
    return NULL;
  }

  return (const Dictionary *) element;
}

/**
 * @brief Records an error unless `condition` holds.
 */
static void Pm_ReadCheck(PMoveReader *reader, bool condition, const char *what) {

  if (!condition) {
    Pm_ReadError(reader, "%s", what);
  }
}

/**
 * @return True if `name` may name an aircraft's, an engine's or a gun's file: letters, digits,
 * hyphens and underscores, so that it names no other directory.
 */
static bool Pm_ValidName(const char *name) {

  if (!*name || strlen(name) >= MAX_QPATH) {
    return false;
  }

  for (const char *c = name; *c; c++) {
    if (!isalnum((unsigned char) *c) && *c != '-' && *c != '_') {
      return false;
    }
  }

  return true;
}

#pragma mark - Engines and guns

/**
 * @brief The kinds of engine, in `PMoveEngineType`'s order.
 */
static const char *const engineTypeNames[] = { "inline", "rotary", "counter-rotary" };

/**
 * @brief Where an engine's exhaust leaves its cowling, in `PMoveExhaust`'s order.
 */
static const char *const exhaustNames[] = { "bottom", "right", "sides" };

/**
 * @brief Reads a loop of an inline engine's sound.
 */
static void Pm_ReadEngineLoop(PMoveReader *reader, const Dictionary *sound, const char *key, PMoveEngineLoop *loop) {

  const Dictionary *object = Pm_ReadValue(reader, sound, "sound", key, _Dictionary(), "an object", true);
  if (object == NULL) {
    return;
  }

  char where[MAX_QPATH];
  Str_Format(where, sizeof(where), "sound.%s", key);

  Pm_ReadKeys(reader, object, where, (const char *[]) { "sample", "offset", "factor", "min", "max", NULL });
  Pm_ReadString(reader, object, where, "sample", loop->sample, sizeof(loop->sample), true);
  Pm_ReadFloat(reader, object, where, "offset", &loop->offset, true);
  Pm_ReadFloat(reader, object, where, "factor", &loop->factor, true);
  Pm_ReadFloat(reader, object, where, "min", &loop->min, true);
  Pm_ReadFloat(reader, object, where, "max", &loop->max, true);
}

/**
 * @brief Reads an engine's sound: the layers a rotary's loops are recorded in, or a running loop,
 * and an idle loop that gives way to it about its `crossing`.
 */
static void Pm_ReadEngineSound(PMoveReader *reader, const Dictionary *root, PMoveEngine *e) {

  const Dictionary *sound = Pm_ReadValue(reader, root, NULL, "sound", _Dictionary(), "an object", false);
  if (sound == NULL) {
    return;
  }

  const Array *layers = Pm_ReadArray(reader, sound, "sound", "layers", MAX_ENGINE_LAYERS, false);
  if (layers == NULL) {
    Pm_ReadKeys(reader, sound, "sound", (const char *[]) { "running", "idle", "crossing", NULL });
    Pm_ReadEngineLoop(reader, sound, "running", &e->running);

    if ($(sound, objectForKeyPath, "idle")) {
      Pm_ReadEngineLoop(reader, sound, "idle", &e->idle);
      Pm_ReadFloat(reader, sound, "sound", "crossing", &e->crossing, true);
    } else if ($(sound, objectForKeyPath, "crossing")) {
      Pm_ReadError(reader, "sound.crossing is for an idle loop, which it has not");
    }
    return;
  }

  Pm_ReadKeys(reader, sound, "sound", (const char *[]) { "layers", NULL });
  Pm_ReadCheck(reader, layers->count > 0, "sound.layers must hold one at least");

  for (size_t i = 0; i < layers->count; i++) {
    const Dictionary *layer = Pm_ReadElement(reader, layers, "sound.layers", i);
    if (layer == NULL) {
      return;
    }

    char where[MAX_QPATH];
    Str_Format(where, sizeof(where), "sound.layers[%zu]", i);

    PMoveEngineLayer *l = &e->layers[e->numLayers++];

    Pm_ReadKeys(reader, layer, where, (const char *[]) { "sample", "rpm", NULL });
    Pm_ReadString(reader, layer, where, "sample", l->sample, sizeof(l->sample), true);
    Pm_ReadFloat(reader, layer, where, "rpm", &l->rpm, true);

    Pm_ReadCheck(reader, l->rpm > 0.f && (i == 0 || l->rpm > e->layers[i - 1].rpm), "sound.layers' rpm must be positive, and rise");
  }
}

/**
 * @brief Reads an engine's file, `engines/<name>.json`.
 */
static void Pm_ReadEngine(PMoveReader *reader, const PMoveFiles *files, PMoveEngine *e) {

  Dictionary *root = Pm_ReadFile(reader, files, va("engines/%s.json", e->name));
  if (root == NULL) {
    return;
  }

  int32_t type = PM_ENGINE_INLINE;
  Pm_ReadEnum(reader, root, NULL, "type", engineTypeNames, lengthof(engineTypeNames), &type, true);
  e->type = type;

  if (e->type == PM_ENGINE_INLINE) {
    Pm_ReadKeys(reader, root, NULL, (const char *[]) {
      "title", "type", "exhaust", "rpm", "rpmMax", "temperatureMin", "temperatureMax", "autoMixture",
      "fullThrottleHeight", "reduction", "heat", "cooling", "airflow", "fuelBurn", "sound", NULL
    });
  } else {
    Pm_ReadKeys(reader, root, NULL, (const char *[]) {
      "title", "type", "exhaust", "rpm", "rpmMax", "temperatureMin", "temperatureMax", "autoMixture",
      "fullThrottleHeight", "reduction", "heat", "cooling", "airflow", "spinAirflow", "speedAirflow",
      "fuelBurn", "sound", NULL
    });
    Pm_ReadFloat(reader, root, NULL, "spinAirflow", &e->spinAirflow, true);
    Pm_ReadFloat(reader, root, NULL, "speedAirflow", &e->speedAirflow, true);
  }

  int32_t exhaust = e->type == PM_ENGINE_INLINE ? PM_EXHAUST_RIGHT : PM_EXHAUST_BOTTOM;
  Pm_ReadEnum(reader, root, NULL, "exhaust", exhaustNames, lengthof(exhaustNames), &exhaust, false);
  e->exhaust = exhaust;

  Pm_ReadString(reader, root, NULL, "title", e->title, sizeof(e->title), true);
  Pm_ReadFloat(reader, root, NULL, "rpm", &e->rpm, true);
  Pm_ReadFloat(reader, root, NULL, "rpmMax", &e->rpmMax, true);
  Pm_ReadFloat(reader, root, NULL, "temperatureMin", &e->temperatureMin, true);
  Pm_ReadFloat(reader, root, NULL, "temperatureMax", &e->temperatureMax, true);
  Pm_ReadBool(reader, root, NULL, "autoMixture", &e->autoMixture, false);
  Pm_ReadFloat(reader, root, NULL, "fullThrottleHeight", &e->fullThrottleHeight, false);
  e->reduction = 1.f;
  Pm_ReadFloat(reader, root, NULL, "reduction", &e->reduction, false);
  Pm_ReadFloat(reader, root, NULL, "heat", &e->heat, true);
  Pm_ReadFloat(reader, root, NULL, "cooling", &e->cooling, true);
  Pm_ReadFloat(reader, root, NULL, "airflow", &e->airflow, true);
  Pm_ReadFloat(reader, root, NULL, "fuelBurn", &e->fuelBurn, true);

  Pm_ReadEngineSound(reader, root, e);

  Pm_ReadCheck(reader, e->rpm > 0.f && e->rpmMax >= e->rpm, "rpm must be positive, and rpmMax no less");
  Pm_ReadCheck(reader, e->temperatureMax > e->temperatureMin, "temperatureMax must exceed temperatureMin");
  Pm_ReadCheck(reader, e->fullThrottleHeight >= 0.f, "fullThrottleHeight must not be negative");
  Pm_ReadCheck(reader, e->reduction > 0.f && e->reduction <= 1.f, "reduction must be positive, and no more than 1");
  Pm_ReadCheck(reader, e->heat > 0.f && e->cooling > 0.f && e->airflow > 0.f, "heat, cooling and airflow must be positive");
  Pm_ReadCheck(reader, e->fuelBurn > 0.f, "fuelBurn must be positive");

  release(root);
}

/**
 * @return The engine named, read once for each roster, or `NULL` with the reader's error set.
 */
static const PMoveEngine *Pm_LoadEngine(PMoveReader *reader, const PMoveFiles *files, const char *name) {

  for (int32_t i = 0; i < numEngines; i++) {
    if (!strcmp(engines[i].name, name)) {
      return &engines[i];
    }
  }

  if (!Pm_ValidName(name)) {
    Pm_ReadError(reader, "\"%s\" may not name an engine", name);
    return NULL;
  }

  if (numEngines == MAX_ENGINES) {
    Pm_ReadError(reader, "more than %d engines", MAX_ENGINES);
    return NULL;
  }

  PMoveEngine *e = &engines[numEngines];
  memset(e, 0, sizeof(*e));
  Str_Copy(e->name, name, sizeof(e->name));

  PMoveReader r = { 0 };
  Pm_ReadEngine(&r, files, e);

  if (*r.error) {
    if (!*reader->error) {
      Str_Copy(reader->error, r.error, sizeof(reader->error));
    }
    return NULL;
  }

  numEngines++;
  return e;
}

/**
 * @brief Reads a gun's file, `guns/<name>.json`.
 */
static void Pm_ReadGun(PMoveReader *reader, const PMoveFiles *files, PMoveGun *g) {

  Dictionary *root = Pm_ReadFile(reader, files, va("guns/%s.json", g->name));
  if (root == NULL) {
    return;
  }

  Pm_ReadKeys(reader, root, NULL, (const char *[]) { "title", "damage", "spread", "interval", "drum", "reload", NULL });

  int32_t interval = 0, reload = 0;

  Pm_ReadString(reader, root, NULL, "title", g->title, sizeof(g->title), true);
  Pm_ReadInt(reader, root, NULL, "damage", &g->damage, true);
  Pm_ReadFloat(reader, root, NULL, "spread", &g->spread, true);
  Pm_ReadInt(reader, root, NULL, "interval", &interval, true);
  Pm_ReadInt(reader, root, NULL, "drum", &g->drum, true);
  Pm_ReadInt(reader, root, NULL, "reload", &reload, true);

  Pm_ReadCheck(reader, g->damage >= 0 && g->spread >= 0.f, "damage and spread must not be negative");
  Pm_ReadCheck(reader, interval > 0 && g->drum > 0 && reload >= 0, "interval and drum must be positive, and reload not negative");

  g->interval = (uint32_t) Maxi(interval, 0);
  g->reload = (uint32_t) Maxi(reload, 0);

  release(root);
}

/**
 * @return The gun named, read once for each roster, or `NULL` with the reader's error set.
 */
static const PMoveGun *Pm_LoadGun(PMoveReader *reader, const PMoveFiles *files, const char *name) {

  for (int32_t i = 0; i < numGunTypes; i++) {
    if (!strcmp(gunTypes[i].name, name)) {
      return &gunTypes[i];
    }
  }

  if (!Pm_ValidName(name)) {
    Pm_ReadError(reader, "\"%s\" may not name a gun", name);
    return NULL;
  }

  if (numGunTypes == MAX_GUN_TYPES) {
    Pm_ReadError(reader, "more than %d guns", MAX_GUN_TYPES);
    return NULL;
  }

  PMoveGun *g = &gunTypes[numGunTypes];
  memset(g, 0, sizeof(*g));
  Str_Copy(g->name, name, sizeof(g->name));

  PMoveReader r = { 0 };
  Pm_ReadGun(&r, files, g);

  if (*r.error) {
    if (!*reader->error) {
      Str_Copy(reader->error, r.error, sizeof(reader->error));
    }
    return NULL;
  }

  numGunTypes++;
  return g;
}

#pragma mark - Aircraft

/**
 * @brief The nations, in `PMoveNation`'s order.
 */
static const char *const nationNames[PM_NUM_NATIONS] = {
  "britain", "france", "usa", "italy", "germany", "austria-hungary"
};

/**
 * @brief The zones a hit box may be in, in `PMoveZone`'s order. A gunner's boxes are in their mount.
 */
static const char *const zoneNames[] = { "airframe", "engine", "pilot", "elevator", "ailerons", "rudder", "gas" };

/**
 * @brief Reads a box, `{ "mins": [...], "maxs": [...] }`, of `object`.
 */
static bool Pm_ReadBox(PMoveReader *reader, const Dictionary *object, const char *where, Box3 *box) {

  Vec3 mins = Vec3_Zero(), maxs = Vec3_Zero();

  if (!Pm_ReadVec3(reader, object, where, "mins", &mins, true) ||
      !Pm_ReadVec3(reader, object, where, "maxs", &maxs, true)) {
    return false;
  }

  if (mins.x > maxs.x || mins.y > maxs.y || mins.z > maxs.z) {
    Pm_ReadError(reader, "%s: mins must not exceed maxs", where ?: "box");
    return false;
  }

  box->mins = mins;
  box->maxs = maxs;
  return true;
}

/**
 * @brief Reads the hit boxes of `object`, the aircraft, one of its parts or one of its mounts, in
 * order. A mount's are its gunner's, and name no zone.
 * @param mount The mount whose they are, or -1.
 */
static void Pm_ReadHitBoxes(PMoveReader *reader, const Dictionary *object, const char *where, int32_t mount, bool required, PMoveAircraft *a) {

  char place[MAX_QPATH];
  Pm_ReadPlace(place, sizeof(place), where, "hitBoxes");

  const Array *boxes = Pm_ReadArray(reader, object, where, "hitBoxes", MAX_AIRCRAFT_HIT_BOXES, required);
  for (size_t i = 0; boxes && i < boxes->count; i++) {

    const Dictionary *box = Pm_ReadElement(reader, boxes, place, i);
    if (box == NULL) {
      return;
    }

    if (a->numHitBoxes == MAX_AIRCRAFT_HIT_BOXES) {
      Pm_ReadError(reader, "more than %d hit boxes", MAX_AIRCRAFT_HIT_BOXES);
      return;
    }

    char boxPlace[MAX_QPATH];
    Str_Format(boxPlace, sizeof(boxPlace), "%s[%zu]", place, i);

    int32_t zone;
    if (mount >= 0) {
      Pm_ReadKeys(reader, box, boxPlace, (const char *[]) { "mins", "maxs", NULL });
      zone = PM_ZONE_GUNNER + mount;
    } else {
      Pm_ReadKeys(reader, box, boxPlace, (const char *[]) { "zone", "mins", "maxs", NULL });
      zone = PM_ZONE_AIRFRAME;
      Pm_ReadEnum(reader, box, boxPlace, "zone", zoneNames, lengthof(zoneNames), &zone, true);
    }

    if (Pm_ReadBox(reader, box, boxPlace, &a->hitBoxes[a->numHitBoxes])) {
      a->hitZones[a->numHitBoxes] = (PMoveZone) zone;
      if (zone == PM_ZONE_PILOT) {
        a->pilots++;
      }
      a->numHitBoxes++;
    }
  }
}

/**
 * @brief Reads the hit boxes of `object`'s parts, depth first, each part's before those of the
 * parts nested in it. The client game reads the rest of each part.
 */
static void Pm_ReadPartsHitBoxes(PMoveReader *reader, const Dictionary *object, const char *where, int32_t depth, PMoveAircraft *a) {

  char place[MAX_QPATH];
  Pm_ReadPlace(place, sizeof(place), where, "parts");

  const Array *parts = Pm_ReadArray(reader, object, where, "parts", SIZE_MAX, false);
  if (parts == NULL) {
    return;
  }

  if (depth == MAX_PART_DEPTH) {
    Pm_ReadError(reader, "%s: parts nest more than %d deep", place, MAX_PART_DEPTH);
    return;
  }

  for (size_t i = 0; i < parts->count; i++) {

    const Dictionary *part = Pm_ReadElement(reader, parts, place, i);
    if (part == NULL) {
      return;
    }

    char partPlace[MAX_QPATH];
    Str_Format(partPlace, sizeof(partPlace), "%s[%zu]", place, i);

    Pm_ReadHitBoxes(reader, part, partPlace, -1, false, a);
    Pm_ReadPartsHitBoxes(reader, part, partPlace, depth + 1, a);
  }
}

/**
 * @brief Reads the aircraft's propellers.
 */
static void Pm_ReadPropellers(PMoveReader *reader, const Dictionary *root, PMoveAircraft *a) {

  const Array *propellers = Pm_ReadArray(reader, root, NULL, "propellers", MAX_AIRCRAFT_PROPELLERS, true);
  if (propellers == NULL) {
    return;
  }

  Pm_ReadCheck(reader, propellers->count > 0, "propellers must hold one at least");

  for (size_t i = 0; i < propellers->count; i++) {

    const Dictionary *propeller = Pm_ReadElement(reader, propellers, "propellers", i);
    if (propeller == NULL) {
      return;
    }

    char where[MAX_QPATH];
    Str_Format(where, sizeof(where), "propellers[%zu]", i);

    PMovePropeller *p = &a->propellers[a->numPropellers++];

    Pm_ReadKeys(reader, propeller, where, (const char *[]) { "model", "hub", "spin", "radius", NULL });
    Pm_ReadString(reader, propeller, where, "model", p->model, sizeof(p->model), true);
    Pm_ReadVec3(reader, propeller, where, "hub", &p->hub, true);
    Pm_ReadFloat(reader, propeller, where, "spin", &p->spin, true);
    Pm_ReadFloat(reader, propeller, where, "radius", &p->radius, true);

    Pm_ReadCheck(reader, p->spin == 1.f || p->spin == -1.f, "a propeller's spin must be 1 or -1");
    Pm_ReadCheck(reader, p->radius > 0.f, "a propeller's radius must be positive");
  }
}

/**
 * @brief Reads the aircraft's fixed guns.
 */
static void Pm_ReadGuns(PMoveReader *reader, const PMoveFiles *files, const Dictionary *root, PMoveAircraft *a) {

  const Array *guns = Pm_ReadArray(reader, root, NULL, "guns", MAX_AIRCRAFT_GUNS, false);
  for (size_t i = 0; guns && i < guns->count; i++) {

    const Dictionary *gun = Pm_ReadElement(reader, guns, "guns", i);
    if (gun == NULL) {
      return;
    }

    char where[MAX_QPATH];
    Str_Format(where, sizeof(where), "guns[%zu]", i);

    char name[MAX_QPATH] = "";

    Pm_ReadKeys(reader, gun, where, (const char *[]) { "gun", "muzzle", "trigger", "direction", NULL });
    Pm_ReadString(reader, gun, where, "gun", name, sizeof(name), true);
    Pm_ReadVec3(reader, gun, where, "muzzle", &a->guns[a->numGuns], true);

    a->gunTriggers[a->numGuns] = 1;
    if (Pm_ReadInt(reader, gun, where, "trigger", &a->gunTriggers[a->numGuns], false) &&
        a->gunTriggers[a->numGuns] != 1 && a->gunTriggers[a->numGuns] != 2) {
      Pm_ReadError(reader, "%s.trigger must be 1 or 2", where);
    }

    Vec3 direction;
    if (Pm_ReadVec3(reader, gun, where, "direction", &direction, false)) {
      if (Vec3_Length(direction) < .001f) {
        Pm_ReadError(reader, "%s.direction must not be zero", where);
      } else {
        a->gunDirections[a->numGuns] = Vec3_Normalize(direction);
      }
    }

    a->gunTypes[a->numGuns++] = Pm_LoadGun(reader, files, name);
  }
}

/**
 * @brief Reads the aircraft's mounts, but for their gunners' hit boxes, which follow its parts'.
 */
static const Array *Pm_ReadMounts(PMoveReader *reader, const PMoveFiles *files, const Dictionary *root, PMoveAircraft *a) {

  const Array *mounts = Pm_ReadArray(reader, root, NULL, "mounts", MAX_AIRCRAFT_MOUNTS, false);
  for (size_t i = 0; mounts && i < mounts->count; i++) {

    const Dictionary *mount = Pm_ReadElement(reader, mounts, "mounts", i);
    if (mount == NULL) {
      return NULL;
    }

    char where[MAX_QPATH];
    Str_Format(where, sizeof(where), "mounts[%zu]", i);

    PMoveMount *m = &a->mounts[a->numMounts++];
    char name[MAX_QPATH] = "";

    Pm_ReadKeys(reader, mount, where,
                (const char *[]) { "gun", "muzzle", "seat", "bearing", "elevation", "masks", "hitBoxes", "weapon", "post", "tip", "pivot", "hang", NULL });
    Pm_ReadString(reader, mount, where, "weapon", m->weapon, sizeof(m->weapon), false);
    Pm_ReadString(reader, mount, where, "post", m->post, sizeof(m->post), false);
    Pm_ReadVec3(reader, mount, where, "tip", &m->tip, *m->weapon);
    Pm_ReadVec3(reader, mount, where, "pivot", &m->pivot, *m->weapon);
    Pm_ReadPair(reader, mount, where, "hang", &m->hangElevation, &m->hangSwing, *m->weapon);
    Pm_ReadString(reader, mount, where, "gun", name, sizeof(name), true);
    Pm_ReadVec3(reader, mount, where, "muzzle", &m->gun, true);
    Pm_ReadInt(reader, mount, where, "seat", &m->seat, false);
    Pm_ReadPair(reader, mount, where, "bearing", &m->bearingMin, &m->bearingMax, true);
    Pm_ReadPair(reader, mount, where, "elevation", &m->elevationMin, &m->elevationMax, true);

    Pm_ReadCheck(reader, m->bearingMin >= 0.f && m->bearingMin <= m->bearingMax && m->bearingMax <= 180.f,
                 "a mount's bearing must run from 0 to 180 degrees, its least first");
    Pm_ReadCheck(reader, m->elevationMin <= m->elevationMax, "a mount's elevation must run from its lowest to its highest");

    const Array *masks = Pm_ReadArray(reader, mount, where, "masks", PM_MAX_MOUNT_MASKS, false);
    for (size_t j = 0; masks && j < masks->count; j++) {
      char place[MAX_QPATH];
      Str_Format(place, sizeof(place), "%s.masks", where);

      float *mask = m->masks[m->numMasks];
      if (Pm_ReadNumbersAt(reader, masks, place, j, mask, 4)) {
        Pm_ReadCheck(reader, mask[0] >= 0.f && mask[0] <= mask[1] && mask[1] <= 180.f && mask[2] <= mask[3],
                     "a mask must run from the least bearing, 0 to 180, to the greatest, and from the lowest elevation to the highest");
        m->numMasks++;
      }
    }

    m->gunType = Pm_LoadGun(reader, files, name);
  }

  return mounts;
}

/**
 * @brief The stances of a seat's crewman, by `PMoveStance`.
 */
static const char *const stanceNames[] = { "seated", "standing" };

/**
 * @see bg_aircraft.h
 */
bool Pm_ReadSeats(PMoveReader *reader, const Dictionary *object, PMoveAircraft *a) {

  a->numSeats = 0;

  const Array *seats = Pm_ReadArray(reader, object, NULL, "seats", MAX_AIRCRAFT_SEATS, true);
  if (seats == NULL) {
    return false;
  }

  Pm_ReadCheck(reader, seats->count > 0, "seats must hold one at least, its pilot's");

  for (size_t i = 0; i < seats->count; i++) {

    const Dictionary *seat = Pm_ReadElement(reader, seats, "seats", i);
    if (seat == NULL) {
      return false;
    }

    char where[MAX_QPATH];
    Str_Format(where, sizeof(where), "seats[%zu]", i);

    Pm_ReadKeys(reader, seat, where, (const char *[]) { "origin", "stance", NULL });

    PMoveSeat *s = &a->seats[a->numSeats++];
    Pm_ReadVec3(reader, seat, where, "origin", &s->origin, true);

    int32_t stance = PM_STANCE_SEATED;
    Pm_ReadEnum(reader, seat, where, "stance", stanceNames, lengthof(stanceNames), &stance, false);
    s->stance = stance;
  }

  return *reader->error == '\0';
}

/**
 * @brief Reads the aircraft's `bombLoads`, each `count` of one type of bomb, as
 * `"bombLoads": [ { "bomb": "112lb", "count": 16 }, ... ]`, and offers each whole and then halved, at
 * half as many bombs, unless it has but one.
 */
static void Pm_ReadBombLoads(PMoveReader *reader, const Dictionary *root, PMoveAircraft *a) {

  const Array *loads = Pm_ReadArray(reader, root, NULL, "bombLoads", MAX_AIRCRAFT_BOMB_LOADS / 2, false);
  if (loads == NULL) {
    return;
  }

  for (size_t i = 0; i < loads->count; i++) {

    const Dictionary *load = Pm_ReadElement(reader, loads, "bombLoads", i);
    if (load == NULL) {
      return;
    }

    char where[MAX_QPATH];
    Str_Format(where, sizeof(where), "bombLoads[%zu]", i);

    Pm_ReadKeys(reader, load, where, (const char *[]) { "bomb", "count", NULL });

    char name[MAX_QPATH] = "";
    int32_t count = 0;

    if (!Pm_ReadString(reader, load, where, "bomb", name, sizeof(name), true) ||
        !Pm_ReadInt(reader, load, where, "count", &count, true)) {
      return;
    }

    const PMoveBomb *bomb = Pm_FindBomb(name);
    if (bomb == NULL) {
      Pm_ReadError(reader, "%s.bomb: \"%s\" is no type of bomb", where, name);
      return;
    }

    // the bombs are carried in the int16_t inventory
    if (count < 1 || count > INT16_MAX) {
      Pm_ReadError(reader, "%s.count: %d bombs, which must be 1 at least, and no more than %d", where, count, INT16_MAX);
      return;
    }

    a->bombLoads[a->numBombLoads++] = (PMoveBombLoad) { .bomb = bomb, .count = count };

    if (count > 1) {
      a->bombLoads[a->numBombLoads++] = (PMoveBombLoad) { .bomb = bomb, .count = count / 2 };
    }
  }
}

/**
 * @brief Reads the nations that flew an aircraft, its builder first, whose team is the one that
 * flies it here.
 */
static void Pm_ReadNations(PMoveReader *reader, const Dictionary *root, PMoveAircraft *a) {

  const Array *nations = Pm_ReadArray(reader, root, NULL, "nations", PM_NUM_NATIONS, true);
  if (nations == NULL) {
    return;
  }

  for (size_t i = 0; i < nations->count; i++) {
    const Object *value = $(nations, objectAtIndex, i);
    const char *name = $(value, isKindOfClass, _String()) ? ((const String *) value)->chars : "";

    int32_t nation = 0;
    while (nation < PM_NUM_NATIONS && strcmp(nationNames[nation], name)) {
      nation++;
    }

    if (nation == PM_NUM_NATIONS || a->nations & (1u << nation)) {
      Pm_ReadError(reader, "nations[%zu] is not a nation, or is named twice", i);
      return;
    }

    a->nations |= 1u << nation;

    if (i == 0) {
      a->nation = nation;
    }
  }

  if (nations->count == 0) {
    Pm_ReadError(reader, "nations must name its builder");
  }

  a->faction = a->nation < PM_NATION_GERMANY ? PM_FACTION_ENTENTE : PM_FACTION_CENTRAL;
}

/**
 * @brief Reads an aircraft's file, `models/aircraft/<name>/aircraft.json`, and the engine and guns
 * it names.
 */
static void Pm_ReadAircraft(PMoveReader *reader, const PMoveFiles *files, PMoveAircraft *a) {

  Dictionary *root = Pm_ReadFile(reader, files, va("models/aircraft/%s/aircraft.json", a->name));
  if (root == NULL) {
    return;
  }

  Pm_ReadKeys(reader, root, NULL, (const char *[]) {
    "title", "model", "nations", "mass", "emptyMass", "crew", "heavyFighter", "bullets", "bombLoads",
    "wingArea", "bounds", "flaps", "engine", "power", "fuel", "stallSpeed", "maxSpeed", "climbRate",
    "climbSpeed", "ceiling", "vne", "rollRate", "pitchRate", "yawRate", "gLimit", "crashSpeed", "robustness", "wheels",
    "skid", "track", "incidence", "gasVolume", "gasLift", "wakes", "propellers", "guns", "mounts", "seats", "bombSight", "hitBoxes", "parts", NULL
  });

  Pm_ReadString(reader, root, NULL, "title", a->title, sizeof(a->title), true);
  Pm_ReadString(reader, root, NULL, "model", a->model, sizeof(a->model), false);
  Pm_ReadNations(reader, root, a);

  Pm_ReadFloat(reader, root, NULL, "mass", &a->mass, true);
  Pm_ReadFloat(reader, root, NULL, "emptyMass", &a->emptyMass, true);
  Pm_ReadInt(reader, root, NULL, "crew", &a->crew, true);
  a->heavyFighter = false;
  Pm_ReadBool(reader, root, NULL, "heavyFighter", &a->heavyFighter, false);
  Pm_ReadInt(reader, root, NULL, "bullets", &a->bullets, true);
  Pm_ReadBombLoads(reader, root, a);

  // an airship is held up by its gas, and has none of what an aeroplane is fitted by
  a->airship = Pm_ReadFloat(reader, root, NULL, "gasVolume", &a->gasVolume, false);
  if (a->airship) {
    Pm_ReadFloat(reader, root, NULL, "gasLift", &a->gasLift, true);
  }

  bool wakes = true;
  Pm_ReadBool(reader, root, NULL, "wakes", &wakes, false);

  const bool wing = !a->airship;
  Pm_ReadFloat(reader, root, NULL, "wingArea", &a->wingArea, wing);

  const Dictionary *bounds = Pm_ReadValue(reader, root, NULL, "bounds", _Dictionary(), "an object", true);
  if (bounds) {
    Pm_ReadKeys(reader, bounds, "bounds", (const char *[]) { "mins", "maxs", NULL });
    Pm_ReadBox(reader, bounds, "bounds", &a->bounds);
  }

  Pm_ReadBool(reader, root, NULL, "flaps", &a->flaps, false);

  char engine[MAX_QPATH] = "";
  if (Pm_ReadString(reader, root, NULL, "engine", engine, sizeof(engine), true)) {
    a->powerplant = Pm_LoadEngine(reader, files, engine);
    if (a->powerplant) {
      a->engine = a->powerplant->type;
      a->autoMixture = a->powerplant->autoMixture;
      a->fullThrottleHeight = a->powerplant->fullThrottleHeight;
      a->rpm = a->powerplant->rpm;
      a->rpmMax = a->powerplant->rpmMax;
      a->temperatureMin = a->powerplant->temperatureMin;
      a->temperatureMax = a->powerplant->temperatureMax;
    }
  }

  Pm_ReadFloat(reader, root, NULL, "power", &a->power, true);
  Pm_ReadFloat(reader, root, NULL, "fuel", &a->fuel, true);

  Pm_ReadFloat(reader, root, NULL, "stallSpeed", &a->stallSpeed, wing);
  Pm_ReadFloat(reader, root, NULL, "maxSpeed", &a->maxSpeed, true);
  Pm_ReadFloat(reader, root, NULL, "climbRate", &a->climbRate, wing);
  Pm_ReadFloat(reader, root, NULL, "climbSpeed", &a->climbSpeed, wing);
  Pm_ReadFloat(reader, root, NULL, "ceiling", &a->ceiling, false);
  Pm_ReadFloat(reader, root, NULL, "vne", &a->vne, true);
  Pm_ReadFloat(reader, root, NULL, "rollRate", &a->rollRate, true);
  Pm_ReadFloat(reader, root, NULL, "pitchRate", &a->pitchRate, true);
  Pm_ReadFloat(reader, root, NULL, "yawRate", &a->yawRate, true);
  Pm_ReadFloat(reader, root, NULL, "gLimit", &a->gLimit, true);
  Pm_ReadFloat(reader, root, NULL, "crashSpeed", &a->crashSpeed, true);
  Pm_ReadFloat(reader, root, NULL, "robustness", &a->robustness, true);
  Pm_ReadCheck(reader, a->robustness > 0.f, "robustness must be positive");
  Pm_ReadVec3(reader, root, NULL, "wheels", &a->wheels, wing);
  Pm_ReadVec3(reader, root, NULL, "skid", &a->skid, wing);
  Pm_ReadFloat(reader, root, NULL, "track", &a->track, wing);
  Pm_ReadFloat(reader, root, NULL, "incidence", &a->incidence, false);

  Pm_ReadPropellers(reader, root, a);
  a->numWakers = wakes ? a->numPropellers : 0;
  Pm_ReadGuns(reader, files, root, a);

  const Array *mounts = Pm_ReadMounts(reader, files, root, a);

  Pm_ReadSeats(reader, root, a);
  for (int32_t i = 0; i < a->numMounts; i++) {
    Pm_ReadCheck(reader, a->mounts[i].seat >= 0 && a->mounts[i].seat < a->numSeats,
                 "a mount's seat must be one of the aircraft's seats");
  }

  a->hasBombSight = Pm_ReadVec3(reader, root, NULL, "bombSight", &a->bombSight, false);

  // its boxes: its own, then its parts', then its gunners'
  Pm_ReadHitBoxes(reader, root, NULL, -1, true, a);
  Pm_ReadPartsHitBoxes(reader, root, NULL, 0, a);

  for (size_t i = 0; mounts && i < mounts->count; i++) {
    char where[MAX_QPATH];
    Str_Format(where, sizeof(where), "mounts[%zu]", i);
    Pm_ReadHitBoxes(reader, $(mounts, objectAtIndex, i), where, (int32_t) i, false, a);
  }

  Pm_ReadCheck(reader, a->mass > 0.f && a->emptyMass > 0.f && a->emptyMass <= a->mass,
               "mass and emptyMass must be positive, emptyMass no more than mass");
  Pm_ReadCheck(reader, a->crew > 0 && a->bullets >= 0, "crew must be positive, and bullets not negative");
  Pm_ReadCheck(reader, a->numSeats <= a->crew, "seats must be no more than its crew");
  Pm_ReadCheck(reader, !a->heavyFighter || a->numSeats > 1, "heavyFighter is for a two-seater: it must have more than one seat");
  Pm_ReadCheck(reader, (!wing || a->wingArea > 0.f) && a->power > 0.f && a->fuel > 0.f,
               "wingArea, power and fuel must be positive");
  Pm_ReadCheck(reader, a->fuel * 10.f <= INT16_MAX, "fuel must be no more than 3,276 litres, which are counted by the decilitre");
  Pm_ReadCheck(reader, !wing || (a->stallSpeed > 0.f && a->maxSpeed > a->stallSpeed), "stallSpeed must be positive, and maxSpeed exceed it");
  Pm_ReadCheck(reader, a->maxSpeed > 0.f && a->vne >= a->maxSpeed, "maxSpeed must be positive, and vne no less than it");
  Pm_ReadCheck(reader, !wing || (a->climbSpeed > 0.f && a->climbRate > 0.f && a->climbRate < a->climbSpeed),
               "climbSpeed and climbRate must be positive, climbRate the less");
  Pm_ReadCheck(reader, wing || (a->gasVolume > 0.f && a->gasLift > 0.f), "gasVolume and gasLift must be positive");
  Pm_ReadCheck(reader, a->ceiling >= 0.f, "ceiling must not be negative");
  Pm_ReadCheck(reader, a->rollRate > 0.f && a->pitchRate > 0.f && a->yawRate > 0.f && a->gLimit > 0.f && a->crashSpeed > 0.f,
               "the rates, gLimit and crashSpeed must be positive");
  Pm_ReadCheck(reader, !wing || a->wheels.x != a->skid.x, "its wheels and its skid must differ in x");

  release(root);
}

/**
 * @brief Loads one aircraft, zeroing it first.
 * @return True if its files loaded.
 */
static bool Pm_LoadAircraft_(PMoveAircraft *a, const char *name, const PMoveFiles *files) {

  memset(a, 0, sizeof(*a));

  PMoveReader reader = { 0 };

  if (Pm_ValidName(name)) {
    Str_Copy(a->name, name, sizeof(a->name));
    Pm_ReadAircraft(&reader, files, a);
  } else {
    Pm_ReadError(&reader, "\"%s\" may not name an aircraft", name);
  }

  if (*reader.error) {
    files->Warn(__func__, "%s\n", reader.error);
    return false;
  }

  return true;
}

/**
 * @see bg_aircraft.h
 */
int32_t Pm_LoadAircraft(const char *const *names, int32_t count, const PMoveFiles *files, bool *loaded) {

  numEngines = 0;
  numGunTypes = 0;

  memset(roster, 0, sizeof(roster));
  numAircraft = Mini(Maxi(count, 0), MAX_AIRCRAFT);

  bool ok[MAX_AIRCRAFT] = { false };
  int32_t numLoaded = 0, first = -1;

  for (int32_t i = 0; i < numAircraft; i++) {
    ok[i] = Pm_LoadAircraft_(&roster[i], names[i], files);
    if (ok[i]) {
      Pm_InitAircraft(&roster[i]);
      if (first == -1) {
        first = i;
      }
      numLoaded++;
    }
  }

  // an aircraft that did not load takes the place of the first that did, under its own name
  for (int32_t i = 0; i < numAircraft; i++) {
    if (!ok[i]) {
      if (first == -1) {
        memset(&roster[i], 0, sizeof(roster[i]));
      } else {
        roster[i] = roster[first];
        Str_Copy(roster[i].model, Pm_AircraftModel(&roster[first]), sizeof(roster[i].model));
      }
      Str_Copy(roster[i].name, names[i], sizeof(roster[i].name));
      Str_Copy(roster[i].title, names[i], sizeof(roster[i].title));
    }
    if (loaded) {
      loaded[i] = ok[i];
    }
  }

  return numLoaded;
}

/**
 * @brief `Pm_EnumerateAircraft` context.
 */
typedef struct {
  const PMoveFiles *files;
  char directories[MAX_AIRCRAFT * 2][MAX_QPATH];
  int32_t numDirectories;
  bool found;
} PMoveEnumerate;

/**
 * @brief Collects each directory of `models/aircraft`.
 */
static void Pm_EnumerateAircraft_directory(const char *path, void *data) {
  PMoveEnumerate *e = data;

  if (e->numDirectories < (int32_t) lengthof(e->directories)) {
    Str_Copy(e->directories[e->numDirectories++], path, MAX_QPATH);
  }
}

/**
 * @brief Notes that a directory holds an `aircraft.json`.
 */
static void Pm_EnumerateAircraft_file(const char *path, void *data) {
  PMoveEnumerate *e = data;

  (void) path;
  e->found = true;
}

/**
 * @brief Sorts aircraft names.
 */
static int32_t Pm_EnumerateAircraft_compare(const void *a, const void *b) {
  return strcmp(a, b);
}

/**
 * @see bg_aircraft.h
 */
int32_t Pm_EnumerateAircraft(const PMoveFiles *files, char names[MAX_AIRCRAFT][MAX_QPATH]) {

  static PMoveEnumerate e;
  memset(&e, 0, sizeof(e));
  e.files = files;

  files->EnumerateFiles("models/aircraft/*", Pm_EnumerateAircraft_directory, &e);

  int32_t count = 0;

  for (int32_t i = 0; i < e.numDirectories; i++) {

    const char *name = Basename(e.directories[i]);
    if (!Pm_ValidName(name)) {
      continue;
    }

    bool listed = false;
    for (int32_t j = 0; j < count && !listed; j++) {
      listed = !strcmp(names[j], name);
    }
    if (listed) {
      continue;
    }

    e.found = false;
    files->EnumerateFiles(va("%s/aircraft.json", e.directories[i]), Pm_EnumerateAircraft_file, &e);
    if (!e.found) {
      continue;
    }

    if (count == MAX_AIRCRAFT) {
      files->Warn(__func__, "More than %d aircraft: %s is left out\n", MAX_AIRCRAFT, name);
      continue;
    }

    Str_Copy(names[count++], name, MAX_QPATH);
  }

  qsort(names, count, MAX_QPATH, Pm_EnumerateAircraft_compare);
  return count;
}

/**
 * @see bg_aircraft.h
 */
void Pm_FormatRoster(const char *const *names, int32_t count, int32_t index, char *string, size_t size) {

  *string = '\0';

  const int32_t first = index * AIRCRAFT_PER_STRING;
  for (int32_t i = first; i < Mini(count, first + AIRCRAFT_PER_STRING); i++) {
    if (*string) {
      Str_Append(string, " ", size);
    }
    Str_Append(string, names[i], size);
  }
}

/**
 * @see bg_aircraft.h
 */
int32_t Pm_ParseRoster(const char *string, char names[MAX_AIRCRAFT][MAX_QPATH], int32_t count) {

  while (*string && count < MAX_AIRCRAFT) {
    const size_t length = strcspn(string, " ");

    if (length) {
      Str_Copy(names[count++], string, Minz(length + 1, MAX_QPATH));
    }

    string += length + strspn(string + length, " ");
  }

  return count;
}

/**
 * @see bg_flight.h
 */
const PMoveAircraft *Pm_Aircraft(int32_t index) {

  if (index < 0 || index >= numAircraft) {
    index = 0;
  }

  return &roster[index];
}

/**
 * @see bg_flight.h
 */
const char *Pm_AircraftModel(const PMoveAircraft *a) {
  return *a->model ? a->model : a->name;
}

/**
 * @see bg_flight.h
 */
const char *Pm_NationName(PMoveNation nation) {
  return nationNames[nation];
}

/**
 * @see bg_flight.h
 */
int32_t Pm_AircraftIndex(const char *name) {

  for (int32_t i = 0; i < numAircraft; i++) {
    if (name && !Str_CaseCompare(roster[i].name, name)) {
      return i;
    }
  }

  return 0;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_NumAircraft(void) {
  return numAircraft;
}

/**
 * @see bg_flight.h
 */
const PMoveBomb *Pm_Bomb(int32_t index) {

  if (index < 0 || index >= (int32_t) lengthof(bombTypes)) {
    index = 0;
  }

  return &bombTypes[index];
}

/**
 * @see bg_flight.h
 */
int32_t Pm_BombIndex(const PMoveBomb *bomb) {

  if (bomb < bombTypes || bomb >= bombTypes + lengthof(bombTypes)) {
    return 0;
  }

  return (int32_t) (bomb - bombTypes);
}

/**
 * @see bg_flight.h
 */
const PMoveBomb *Pm_FindBomb(const char *name) {

  for (size_t i = 0; name && i < lengthof(bombTypes); i++) {
    if (!strcmp(bombTypes[i].name, name)) {
      return &bombTypes[i];
    }
  }

  return NULL;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_NumBombs(void) {
  return (int32_t) lengthof(bombTypes);
}

/**
 * @see bg_flight.h
 */
float Pm_BombScale(const PMoveBomb *bomb) {
  return cbrtf(bomb->mass / bombTypes[0].mass);
}

/**
 * @see bg_flight.h
 */
int32_t Pm_MaxBombs(const PMoveAircraft *a) {

  int32_t max = 0;

  for (int32_t i = 0; i < a->numBombLoads; i++) {
    max = Maxi(max, a->bombLoads[i].count);
  }

  return max;
}
