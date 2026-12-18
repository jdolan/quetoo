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
