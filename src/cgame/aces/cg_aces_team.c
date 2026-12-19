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

#include "cg_aces.h"

/**
 * @file
 * @brief Friend and foe, as the HUD's views tell them apart: by the colors of their styles, and the team
 * of the player in view.
 */

/**
 * @see cg_aces.h
 */
void Cg_BindTeamColors(View *view, const Style *style, CGameTeamColors *colors) {

  const Inlet inlets[] = MakeInlets(
    MakeInlet("x-aces-friendly-color", InletTypeColor, &colors->friendly, NULL),
    MakeInlet("x-aces-enemy-color", InletTypeColor, &colors->enemy, NULL)
  );

  $(view, bind, inlets, style->attributes);
}

/**
 * @see cg_aces.h
 */
CGameTeamRelation Cg_TeamRelation(const CGameTeamInfo *team) {

  const int32_t index = cgi.client->frame.ps.stats[STAT_TEAM];
  if (!team || index < 0 || index >= cgameState.numTeams) {
    return CG_TEAM_NEUTRAL;
  }

  return team == &cgameState.teams[index] ? CG_TEAM_FRIENDLY : CG_TEAM_ENEMY;
}

/**
 * @see cg_aces.h
 */
bool Cg_TeamColor(const CGameTeamInfo *team, const CGameTeamColors *colors, SDL_Color *color) {

  switch (Cg_TeamRelation(team)) {
    case CG_TEAM_FRIENDLY:
      *color = colors->friendly;
      return true;
    case CG_TEAM_ENEMY:
      *color = colors->enemy;
      return true;
    default:
      return false;
  }
}
