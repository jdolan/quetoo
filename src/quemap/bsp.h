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

#include "quemap.h"

extern BspFile bspFile;

/**
 * @brief A vertex as the compiler works on it, in floats: Phong shading and the tangent frames
 * refine it in place. `EmitVertexes` packs each into the vertexes lump, at the same index.
 */
typedef struct {
  /**
   * @brief The position.
   */
  Vec3 position;

  /**
   * @brief The normal.
   */
  Vec3 normal;

  /**
   * @brief The tangent.
   */
  Vec3 tangent;

  /**
   * @brief The bitangent.
   */
  Vec3 bitangent;

  /**
   * @brief The diffusemap texture coordinates.
   */
  Vec2 diffusemap;
} MapVertex;

/**
 * @brief The vertexes, `bspFile.numVertexes` of them, until `EmitVertexes` packs them.
 */
extern MapVertex *vertexes;

void LoadBSPFile(const char *filename, const BspLumpId lumps);
void WriteBSPFile(const char *filename);
