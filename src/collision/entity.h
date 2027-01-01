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

#include <Objectively/List.h>
#include <Objectively/Vector.h>

#include "cm_types.h"

/**
 * @brief Frees the entity and all subsequent pairs in its linked list.
 */
void Entity_Free(Entity *entity);

/**
 * @brief Allocates and returns a new zeroed entity key-value pair.
 */
Entity *Entity_Alloc(void);

/**
 * @brief Returns a deep copy of the entity linked list.
 */
Entity *Entity_Copy(const Entity *entity);

/**
 * @brief Returns a new entity list with keys from src assigned into a copy of dst.
 * @details Keys already present in dst take priority; keys only in src are appended.
 *   Analogous to JavaScript's `Object.assign(dst, src)`.
 * @return A newly allocated entity list; the caller must free with `Entity_Free`.
 */
Entity *Entity_Assign(const Entity *dst, const Entity *src);

/**
 * @brief Parses the string field of an entity pair into its typed fields.
 */
void Entity_Parse(Entity *pair);

/**
 * @brief Sets the key and the value of a single entity pair, and parses the value.
 * @param pair The pair.
 * @param key The key.
 * @param string The value.
 * @return The pair.
 */
Entity *Entity_SetPair(Entity *pair, const char *key, const char *string);

/**
 * @brief Sorts the entity key-value pairs, placing classname first.
 */
Entity *Entity_Sort(Entity *entity);

/**
 * @brief Parses an entity string into a List of entity linked lists.
 * @return A List of `Entity`* head pointers (one per entity).
 */
List *Entity_LoadAll(const char *entityString);

/**
 * @brief Returns the index of the entity in the BSP entities array, or -1 if not found.
 */
int32_t Entity_Number(const Entity *entity);

/**
 * @brief Returns the entity pair matching key, or a null entity if not found.
 */
const Entity *Entity_Value(const Entity *entity, const char *key);

/**
 * @brief Sets or adds the key-value pair on the entity.
 * @return The updated or newly created entity pair.
 */
Entity *Entity_SetKeyValue(Entity *entity, const char *key, EntityParsed field, const void *value);

/**
 * @brief Returns a Vector of brushes belonging to the given entity.
 */
Vector *Entity_Brushes(const Entity *entity);

/**
 * @brief Serializes the entity linked list to a Quake info string.
 */
char *Entity_ToInfoString(const Entity *entity);

/**
 * @brief Parses a Quake info string into an entity linked list.
 */
Entity *Entity_FromInfoString(const char *str);

/**
 * @brief Parses brushes from .map text and attaches them to the corresponding entities.
 */
void Entity_ParseBrushes(const char *mapText, Entity **entities, int32_t numEntities);

/**
 * @brief An entity that a .map file has and its .bsp lacks, because it is in a TrenchBroom layer that
 * is omitted from export.
 */
typedef struct {
  /**
   * @brief The number of the entity of the .bsp that it comes before in the .map.
   */
  int32_t number;

  /**
   * @brief The entity as the .map has it, braces and brushes included. Free with `Mem_Free`.
   */
  char *text;
} EntityOmitted;

/**
 * @brief Finds the entities that the .map text has and its .bsp lacks.
 * @return The entities, as `EntityOmitted`, in their order. The caller must release it, and free each text.
 */
Vector *Entity_ParseOmitted(const char *mapText);

/**
 * @brief Overlays the entities of an entity string, such as a scenario's, on a list of entities, such
 * as a map's. Each overlay entity, in order:
 *
 * - The `worldspawn` sets its keys on the list's worldspawn.
 * - One with a `name`, else a `targetname`, is its identity: it sets its keys on every entity of its
 *   class with the same name, or targetname. If there is none, it is added.
 * - One with neither is added.
 * - One with `"remove" "1"` removes the entities of its class with its identity, or with no identity,
 *   every entity of its class. A removed entity is emptied to an `info_null` in its place, so that
 *   each entity of the list keeps its index, which the map's brushes and inline models find it by.
 * - One added can have no brush: it may not name an inline model, nor be of a class that has one in
 *   the list. Only the map's own brush entities can be overridden.
 *
 * Each key set is the overlay's string, whatever it was: `""` empties it. The overlay's `classname`
 * and `remove` are never set.
 * @param entities The entities, a List of `Entity *` as `Entity_LoadAll` makes, which are overlaid in
 * place, and to which any added are appended.
 * @param string The entity string to overlay on them, in the format of a map's, without brushes.
 * @param name The overlay's name, for its warnings.
 */
void Entity_Overlay(List *entities, const char *string, const char *name);

/**
 * @brief Reads the title of an entity string, such as a scenario's: the `message` of its `worldspawn`,
 * without colors, and cut at its first newline or backslash, so that it is one plain line.
 * @param string The entity string.
 * @param title The title.
 * @param size The size of `title`.
 * @return True if the string has a worldspawn with a message.
 */
bool Entity_Title(const char *string, char *title, size_t size);

/**
 * @return True if an overlay can make the entity the edited one by overriding its keys in place: it
 * is of the same class, has the same name, and has a name, or else the same targetname. An overlay's
 * entity is matched by its name, or else its targetname, so a name can never be set by one, and a
 * targetname only on an entity matched by its name.
 */
bool Entity_OverlayCanOverride(const Entity *entity, const Entity *edited);

/**
 * @brief Writes the overlay that `Entity_Overlay` applies to a list of entities, such as a map's, to
 * make them the edited ones, such as the map's as the editor left them with a scenario overlaid:
 *
 * - The worldspawn sets the keys of the edited worldspawn that differ from the list's.
 * - An entity that can be overridden (see `Entity_OverlayCanOverride`) sets the keys that differ, as
 *   one entry for every entity of its class and identity, by the targetname or the name that fewer
 *   of them share.
 * - An entity that is removed is removed by its identity, or by its class if it has none. Those of
 *   its identity, or class, that stand are removed with it, and added back as they were edited, as is
 *   an entity that can not be overridden. A class with no identity is so taken over from the map.
 * - Each entity edited after the list's is added.
 *
 * An entity with a brush can be overridden, but never added back, so an edit that would need it to
 * be is left out, as is an added entity with a brush. Whatever is left out, and any entity that the
 * overlay written does not make as it was edited, which `Entity_Overlay` is applied to a copy of the
 * entities to find, is warned of.
 *
 * Of the overlay read, each entry that still applies is kept in its place, with the comments directly
 * above it, and its text, if its pairs are as they were; and its other comments are kept too. A new
 * worldspawn heads the overlay, and other new entries follow the rest, but for the entries of each
 * class, which are written in the order they must apply in: its removals, its overrides, and then its
 * additions. An overlay read and written unedited is written as it was.
 * @param entities The entities the overlay is applied to, a List of `Entity *`, which are not changed.
 * @param edited What each of them should become, by index, or `NULL` to remove it; and after them, the
 * entities to add, where `NULL` adds none. The worldspawn, the first, can not be removed.
 * @param numEdited The number of `edited`, at least the number of `entities`.
 * @param string The overlay as it was, or `NULL` for none.
 * @param name The overlay's name, for its warnings.
 * @param errors If not `NULL`, the number of entities edited that the overlay does not make so.
 * @return The overlay, in the format of a map's entities, which the caller frees with `Mem_Free`.
 */
char *Entity_WriteOverlay(const List *entities, const Entity *const *edited, size_t numEdited,
                          const char *string, const char *name, int32_t *errors);
