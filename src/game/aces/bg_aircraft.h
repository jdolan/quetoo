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

#pragma once

#include "bg_flight.h"

#include <Objectively/Array.h>
#include <Objectively/Dictionary.h>

/**
 * @brief How the game, the client game or a test reads files and reports their errors, for the
 * aircraft's files: `models/aircraft/<name>/aircraft.json`, `engines/<name>.json` and
 * `guns/<name>.json`, whose formats the README describes.
 */
typedef struct {
  /**
   * @brief Loads a file, returning its length, or -1, and a buffer that `FreeFile` frees.
   */
  int64_t (*LoadFile)(const char *path, void **buffer);

  /**
   * @brief Frees a buffer that `LoadFile` returned.
   */
  void (*FreeFile)(void *buffer);

  /**
   * @brief Calls `enumerator` with each file whose path matches `pattern`, in one directory.
   */
  void (*EnumerateFiles)(const char *pattern, FsEnumerator enumerator, void *data);

  /**
   * @brief Reports an error in a file.
   */
  void (*Warn)(const char *func, const char *fmt, ...) __attribute__((format(printf, 2, 3)));
} PMoveFiles;

/**
 * @brief Finds the aircraft in the files: each directory of `models/aircraft` that holds an
 * `aircraft.json`, by name, sorted, at most `MAX_AIRCRAFT` of them.
 * @return The count found.
 */
int32_t Pm_EnumerateAircraft(const PMoveFiles *files, char names[MAX_AIRCRAFT][MAX_QPATH]);

/**
 * @brief Writes the names that the roster's config string of the index holds, `CS_AIRCRAFT`.
 */
void Pm_FormatRoster(const char *const *names, int32_t count, int32_t index, char *string, size_t size);

/**
 * @brief Reads the names that a config string of the roster holds, and adds them to those before it.
 * @return The number of names.
 */
int32_t Pm_ParseRoster(const char *string, char names[MAX_AIRCRAFT][MAX_QPATH], int32_t count);

/**
 * @brief Loads the roster, replacing the one before it: the aircraft named, in order, from their
 * files, with the engines and guns they name, and solves each one's coefficients. An aircraft whose
 * files do not load is reported, and takes the first one's place that did, under its own name, so
 * that the roster's indices are still the server's.
 * @param loaded If not `NULL`, set true for each aircraft whose files loaded, and false for the rest.
 * @return The count whose files loaded.
 */
int32_t Pm_LoadAircraft(const char *const *names, int32_t count, const PMoveFiles *files, bool *loaded);

/**
 * @brief Reads an aircraft's file, or a part of one: the file's path, and its first error.
 */
typedef struct {
  char path[MAX_QPATH];
  char error[MAX_STRING_CHARS];
} PMoveReader;

/**
 * @brief Reads a JSON file whose root is an object.
 * @return The object, retained, or `NULL` with the reader's error set.
 */
Dictionary *Pm_ReadFile(PMoveReader *reader, const PMoveFiles *files, const char *path);

/**
 * @brief Sets the reader's error, unless it has one: the first error stands.
 */
void Pm_ReadError(PMoveReader *reader, const char *fmt, ...) __attribute__((format(printf, 2, 3)));

/**
 * @brief Checks that each key of `object` is one of the `NULL`-terminated `keys`: any other is an
 * error, so that a misspelt key is not silently ignored.
 * @param where The object's place in its file, such as `parts[2]`, or `NULL` for its root.
 */
bool Pm_ReadKeys(PMoveReader *reader, const Dictionary *object, const char *where, const char *const *keys);

/**
 * @brief Reads a value of `object`. An absent key is an error if it is `required`, and otherwise
 * leaves the value as it was. A value of the wrong type is an error.
 * @return True if the value was read.
 */
bool Pm_ReadFloat(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, float *value, bool required);
bool Pm_ReadInt(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, int32_t *value, bool required);
bool Pm_ReadBool(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, bool *value, bool required);
bool Pm_ReadString(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, char *value, size_t size, bool required);
bool Pm_ReadVec3(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, Vec3 *value, bool required);

/**
 * @brief Reads a pair of numbers, `[a, b]`.
 */
bool Pm_ReadPair(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, float *a, float *b, bool required);

/**
 * @brief Reads a string that is one of the `count` `names`, as its index.
 */
bool Pm_ReadEnum(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, const char *const *names, int32_t count, int32_t *value, bool required);

/**
 * @brief Reads an array of at most `capacity` elements.
 * @return The array, or `NULL` if it is absent or is not one.
 */
const Array *Pm_ReadArray(PMoveReader *reader, const Dictionary *object, const char *where, const char *key, size_t capacity, bool required);

/**
 * @brief Reads the aircraft's `seats` from its file's root `object`: one at least, and no more than
 * `MAX_AIRCRAFT_SEATS`, each `{ "origin": [x, y, z] }`, where the pilot model is seated, in the
 * aircraft's space. The first is its pilot's, from which it is flown; the rest are its crew's. Its
 * loader reads them so; a test may too.
 * @return True if they were read, false with the reader's error set if they were not.
 */
bool Pm_ReadSeats(PMoveReader *reader, const Dictionary *object, PMoveAircraft *a);

/**
 * @brief Reads the element at `index` of `array`, which must hold `count` numbers.
 */
bool Pm_ReadNumbersAt(PMoveReader *reader, const Array *array, const char *where, size_t index, float *numbers, size_t count);

/**
 * @brief Reads the object at `index` of `array`.
 * @return The object, or `NULL` with the reader's error set.
 */
const Dictionary *Pm_ReadElement(PMoveReader *reader, const Array *array, const char *where, size_t index);
