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

#include "cm_types.h"

/**
 * @brief Builds the collision model from a BSP file that is already resident in memory.
 * @param file The BSP file, which the caller owns and which MUST outlive the collision model.
 * @return The world inline model (model 0).
 */
CollisionModel *Cm_LoadBspFile(struct BspFile *file);

/**
 * @brief Unloads all lumps from @p file and frees the collision model.
 */
void Cm_FreeBspFile(struct BspFile *file);

/**
 * @brief Resolves a scenario's entities file, `scenarios/<map>/<scenario>.ent`, from the map's BSP
 * and the scenario's name. A scenario overlays one map's entities, so it is that map's alone, and
 * two maps may each have one of the same name.
 * @param bsp The Quake path of the map's BSP, `maps/<map>.bsp`.
 * @return True if the name is a scenario's: a plain name, with no path, and none that begins with an underscore,
 * which names a part for the editor to import.
 */
bool Cm_ScenarioPath(const char *bsp, const char *scenario, char *path, size_t size);

/**
 * @brief Reads a scenario's title, the `message` of its worldspawn, from its file. The server labels
 * the scenario's map vote with it, and the client game its tile.
 * @param bsp The Quake path of the map's BSP, `maps/<map>.bsp`.
 * @param scenario The scenario's name.
 * @param title The title.
 * @param size The size of `title`.
 * @return True if the scenario has a file with a title.
 */
bool Cm_ScenarioTitle(const char *bsp, const char *scenario, char *title, size_t size);

/**
 * @brief Loads the BSP and all sub-models for collision detection, and overlays the scenario's
 * entities, if any, on the BSP's.
 * @details The server and the client both load the map this way, the server with the scenario its
 * map list entry names, and the client with the one the server announces in `CS_SCENARIO`, so that
 * all that reads the entities, the game, the client game and the renderer alike, reads the same.
 * A scenario that can not be loaded is warned of, and the BSP's own entities stand.
 * @param name The Quake path to the .bsp file, or `NULL` to unload.
 * @param scenario The scenario's name, or `NULL` or empty for none. See `Cm_ScenarioPath` and
 * `Entity_Overlay`.
 * @return The world inline model (model 0), or `NULL` on failure.
 */
CollisionModel *Cm_LoadModel(const char *name, const char *scenario);

/**
 * @brief Returns the inline BSP model with the given name (e.g. "*1").
 */
CollisionModel *Cm_Model(const char *name); // *1, *2, etc

/**
 * @brief Returns the number of inline BSP models in the loaded BSP.
 */
int32_t Cm_NumModels(void);

/**
 * @brief Returns the raw entity string from the loaded BSP.
 * @remarks This is the BSP's own, without its scenario's: the entities are `Cm_Bsp()->entities`.
 */
const char *Cm_EntityString(void);

/**
 * @brief Returns the worldspawn entity (first entity in the loaded BSP), with its scenario's keys.
 */
const Entity *Cm_Worldspawn(void);

/**
 * @brief Returns the contents mask for the given BSP leaf number.
 */
int32_t Cm_LeafContents(const int32_t leafNum);

/**
 * @brief Returns a const pointer to the global BSP collision model.
 */
const CollisionBsp *Cm_Bsp(void);

#if defined(__CM_LOCAL_H__)

extern CollisionBsp collisionBsp;

#endif
