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

#include "cg_types.h"

/**
 * @brief The player model and skin that a client wears by default, and wears whose own cannot be
 * loaded: the enforcer, or in aces, the pilot. As the game's `DEFAULT_USER_MODEL` and
 * `DEFAULT_USER_SKIN`.
 */
#if defined(G_ACES)
#define CG_DEFAULT_MODEL "pilot"
#else
#define CG_DEFAULT_MODEL "enforcer"
#endif
#define CG_DEFAULT_SKIN "default"

/**
 * @brief The most materials a model skin replaces.
 */
#define CG_MAX_MODEL_SKIN_MAPS 32

/**
 * @brief A `.skin` file for a model that is not a player's: the materials it replaces, each with the
 * material that stands in for it. A face whose material the skin does not name keeps its own, unlike
 * a player's skin, whose unnamed faces are not drawn, so that a skin lists only what it changes.
 */
typedef struct {

  /**
   * @brief The replacements, by material, as the faces of a model hold them.
   */
  struct {
    RenderMaterial *from, *to;
  } maps[CG_MAX_MODEL_SKIN_MAPS];

  /**
   * @brief The number of replacements.
   */
  int32_t numMaps;
} CGameModelSkin;

#if defined(__CG_LOCAL_H__)
bool Cg_LoadModelSkin(const char *path, CGameModelSkin *skin);
void Cg_ApplyModelSkin(const CGameModelSkin *skin, RenderEntity *e);
void Cg_LoadClient(CGameClientInfo *ci, const char *s);
void Cg_LoadClients(void);
void Cg_SkinAutocomplete_f(const uint32_t argi, List *matches);
void Cg_ClientRagdoll(ClientEntity *ent);
void Cg_Animate(const RenderModel *model, ClientEntityAnimation *a, RenderEntity *e);
void Cg_AddClientEntity(ClientEntity *ent, RenderEntity *e);
#endif
