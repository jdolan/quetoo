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

#include "g_aces.h"
#include "bg_vegetation.h"
#include <time.h>

/**
 * @file
 * @brief The level's trees, which the client game draws: the game places them as the client game does, by the one
 * code, `bg_vegetation.c`, from the same entities, the same terrain mask and the same models, so that an
 * aircraft strikes the trees that its pilot sees.
 */


/**
 * @brief The level's trees, or `NULL` where there are none.
 */
static Vegetation *woods;

/**
 * @brief Allocates from the level's memory, which is freed as the level changes.
 */
static void *G_Vegetation_alloc(size_t size) {
  return gi.Malloc(size, MEM_TAG_GAME_LEVEL);
}

/**
 * @brief Warns of a fault in an entity.
 */
static void G_Vegetation_warn(const char *message) {
  gi.Warn(__func__, "%s", message);
}


/**
 * @see g_aces.h
 */
void G_InitVegetation(void) {

  woods = NULL;

  // a test's game has no engine to read the models and images from
  if (!gi.LoadSurface) {
    return;
  }

  char terrain[MAX_QPATH];
  Str_Format(terrain, sizeof(terrain), "charts/%s/terrain", gameLevel.name);

  char borders[MAX_QPATH];
  Str_Format(borders, sizeof(borders), "charts/%s/borders.dat", gameLevel.name);

  const clock_t start = clock();

  woods = Vegetation_Load(&(const VegetationImports) {
    .bsp = gi.Bsp(),
    .value = gi.EntityValue,
    .trace = gi.BoxTrace,
    .freeSurface = gi.FreeSurface,
    .loadSurface = gi.LoadSurface,
    .terrainMask = terrain,
    .borders = borders,
    .loadFile = gi.LoadFile,
    .freeFile = gi.FreeFile,
    .allocate = G_Vegetation_alloc,
    .deallocate = gi.Free,
    .warn = G_Vegetation_warn,
  });

  for (int32_t i = 0; i < woods->numSpecies; i++) {
    VegetationSpecies *species = &woods->species[i];
    Vegetation_Place(woods, species, Vegetation_Count(species, VEGETATION_DENSITY));
  }

  const int64_t numTrees = Vegetation_NumTrees(woods);
  const uint64_t hash = Vegetation_Hash(woods);

  gi.Print("Vegetation: %" PRId64 " trees of %d species, hash %016" PRIx64 ", in %.0f ms\n", numTrees,
           woods->numSpecies, hash, (clock() - start) * 1000.0 / CLOCKS_PER_SEC);

  const clock_t indexed = clock();
  Vegetation_Index(woods);
  G_Debug("trees indexed in %.0f ms\n", (clock() - indexed) * 1000.0 / CLOCKS_PER_SEC);

  // the client game places its own, and compares them with these
  gi.SetConfigString(CS_TREES, numTrees ? va("%" PRId64 " %016" PRIx64, numTrees, hash) : "");
}

/**
 * @see g_aces.h
 */
bool G_HasTrees(void) {
  return woods && woods->grid;
}

/**
 * @see g_aces.h
 */
float G_TreeTop(void) {
  return Vegetation_Top(woods);
}

/**
 * @see g_aces.h
 */
void G_NearTrees(const Vec3 point, float radius, VegetationNearFunc func, void *data) {
  Vegetation_Near(woods, point, radius, func, data);
}
