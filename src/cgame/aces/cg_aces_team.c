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
#include "cg_aces_names.h"

/**
 * @file
 * @brief Friend and foe, as the HUD's views tell them apart: by the colors of their styles, and the team
 * of the player in view; and the pilots' names, in the colors of friend and foe, wherever they are drawn.
 */

/**
 * @brief The inlets of the colors of friend and foe, by their attributes in the palette of ui/aces.css.
 */
#define TEAM_COLOR_INLETS(colors) MakeInlets( \
    MakeInlet("x-aces-friendly-color", InletTypeColor, &(colors)->friendly, NULL), \
    MakeInlet("x-aces-enemy-color", InletTypeColor, &(colors)->enemy, NULL) \
  )

/**
 * @see cg_aces.h
 */
void Cg_BindTeamColors(View *view, const Style *style, CGameTeamColors *colors) {

  const Inlet inlets[] = TEAM_COLOR_INLETS(colors);

  $(view, bind, inlets, style->attributes);
}

/**
 * @see cg_aces.h
 */
void Cg_UpdateMusic(void) {

  static int32_t team = TEAM_NONE, flown = TEAM_NONE;

  const PlayerState *ps = &cgi.client->frame.ps;
  const int32_t next = ps->stats[STAT_SPECTATOR] ? TEAM_NONE : ps->stats[STAT_TEAM];

  if (next == team) {
    return;
  }

  const char *music[] = { GAME_ENTENTE_MUSIC, GAME_CENTRAL_MUSIC };

  // who joins their first team hears its music at once; who changes teams, by way of none, from the next track
  cgi.FilterMusic(next >= 0 && next < (int32_t) lengthof(music) ? music[next] : "", flown == TEAM_NONE);

  team = next;
  flown = next == TEAM_NONE ? flown : next;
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
 * @brief Resolves the color of friend or foe.
 * @return True with the color, or false for neither.
 */
static bool Cg_RelationColor(CGameTeamRelation relation, const CGameTeamColors *colors, SDL_Color *color) {

  switch (relation) {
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

/**
 * @see cg_aces.h
 */
bool Cg_TeamColor(const CGameTeamInfo *team, const CGameTeamColors *colors, SDL_Color *color) {
  return Cg_RelationColor(Cg_TeamRelation(team), colors, color);
}

/**
 * @see cg_aces.h
 */
CGameTeamRelation Cg_ClientRelation(const CGameClientInfo *client) {

  const PlayerState *ps = &cgi.client->frame.ps;

  if (!client || (ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE])) {
    return CG_TEAM_NEUTRAL;
  }

  // the pilot in view: the player, or the pilot they follow
  int32_t self = ps->client;
  if (ps->stats[STAT_CHASE] > 0 && ps->stats[STAT_CHASE] < MAX_ENTITIES) {
    const ClientEntity *ent = &cgi.client->entities[ps->stats[STAT_CHASE]];
    if (ent->current.effects & EF_CLIENT) {
      self = ent->current.client;
    }
  }

  if (self >= 0 && self < MAX_CLIENTS && client == &cgameState.clients[self]) {
    return CG_TEAM_FRIENDLY;
  }

  if (cgameState.numTeams) {
    return Cg_TeamRelation(client->team);
  }

  return CG_TEAM_ENEMY;
}

/**
 * @see cg_aces.h
 */
bool Cg_ClientColor(const CGameClientInfo *client, const CGameTeamColors *colors, SDL_Color *color) {
  return Cg_RelationColor(Cg_ClientRelation(client), colors, color);
}

/**
 * @see cg_aces.h
 */
int32_t Cg_RelationEscape(CGameTeamRelation relation) {

  switch (relation) {
    case CG_TEAM_FRIENDLY:
      return ESC_COLOR_BLUE;
    case CG_TEAM_ENEMY:
      return ESC_COLOR_RED;
    default:
      return -1;
  }
}

/**
 * @see cg_aces.h
 */
void Cg_FormatNames_Aces(const char *text, char *out, size_t size) {

  CGameNameTint names[MAX_CLIENTS];
  size_t count = 0;

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {

    // a slot that a pilot has left is given the default info, and its name, which is no one's
    if (!*cgi.ConfigString(CS_CLIENTS + i)) {
      continue;
    }

    const CGameClientInfo *client = &cgameState.clients[i];

    names[count++] = (CGameNameTint) { .name = client->name, .color = Cg_RelationEscape(Cg_ClientRelation(client)) };
  }

  Cg_TintNames(text, names, count, out, size);
}

/**
 * @brief The engine's colors for the escapes that aces draws friend and foe in, which it gives back as
 * the client game shuts down.
 */
static struct {
  bool installed;
  SDL_Color friendly, enemy;
} nameColors;

/**
 * @see cg_aces.h
 */
void Cg_InstallNameColors(const Stylesheet *stylesheet) {

  // an init that follows another, with no shutdown between, would take aces' own as the engine's
  if (!nameColors.installed) {
    nameColors.friendly = TextEscapeColors[ESC_COLOR_BLUE];
    nameColors.enemy = TextEscapeColors[ESC_COLOR_RED];
    nameColors.installed = true;
  }

  // the palette's rule, the first that gives a color of friend or foe; the engine's pure blue is hard
  // to read over the ground
  CGameTeamColors colors = {
    .friendly = TextEscapeColors[ESC_COLOR_BLUE],
    .enemy = TextEscapeColors[ESC_COLOR_RED]
  };

  const Array *selectors = stylesheet ? (Array *) stylesheet->selectors : NULL;
  for (size_t i = 0; selectors && i < selectors->count; i++) {

    const Selector *selector = $(selectors, objectAtIndex, i);
    if ($(selector->style, attributeValue, "x-aces-friendly-color")) {

      const Inlet inlets[] = TEAM_COLOR_INLETS(&colors);

      bindInlets(inlets, selector->style->attributes);
      break;
    }
  }

  TextEscapeColors[ESC_COLOR_BLUE] = colors.friendly;
  TextEscapeColors[ESC_COLOR_RED] = colors.enemy;
}

/**
 * @see cg_aces.h
 */
void Cg_RestoreNameColors(void) {

  if (!nameColors.installed) {
    return;
  }

  TextEscapeColors[ESC_COLOR_BLUE] = nameColors.friendly;
  TextEscapeColors[ESC_COLOR_RED] = nameColors.enemy;
  nameColors.installed = false;
}
