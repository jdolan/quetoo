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

#if defined(__G_LOCAL_H__)
void G_Ai_InitSkins(void);
void G_Ai_ShutdownSkins(void);
void G_Ai_GetRosterInfo(const GameClient *cl, const GameAiRoster *entry, char *info);
const GameAiRoster *G_Ai_GetRoster(const GameClient *cl, const GameTeam *team, char *info);
const GameAiRoster *G_Ai_FindRoster(const char *name);
const GameAiRoster *G_Ai_FindGroupRoster(const char *group);
bool G_Ai_RosterInGame(const GameAiRoster *entry);

/**
 * @return The roster entry at the index, in the order of the roster file, or NULL past its end.
 */
const GameAiRoster *G_Ai_RosterAt(uint32_t index);

/**
 * @brief Whether the level offers the roster entry's own machine to the team that the entry would
 * join, so that the entry is a pilot who flies it in this level.
 * @details Replaceable. A game whose pilots fly machines of their own, and whose levels offer some
 * of them, answers here; `G_Ai_GetRoster` then hands out the entries that fly their own first. The
 * default answers true for every entry, so that the order is the roster's alone.
 */
typedef bool (*GameAiRosterFliesHook)(const GameAiRoster *entry, const GameTeam *team);

extern GameAiRosterFliesHook G_Ai_RosterFlies;

/**
 * @brief Draws the roster entry of a bot that joins with none named, for the team, or for whichever has
 * the fewest players if none is given, and writes its user info.
 * @details Replaceable. A game whose levels draw their bots from a pool of their own answers here, and
 * passes on what it does not. The default draws from the entries of no group.
 * @return The roster entry, or NULL if the roster has none to give.
 */
typedef const GameAiRoster *(*GameAiDrawRosterHook)(const GameClient *cl, const GameTeam *team, char *info);

extern GameAiDrawRosterHook G_Ai_DrawRoster;

/**
 * @brief Gives the prefix of an AI player's name the color of its team: the prefix's red, which
 * `g_aiNamePrefix` documents, becomes the team's. Outside team play, or for any other client, or
 * when the name no longer begins with the prefix, it leaves the name as it is.
 * @param cl The client.
 * @param name The client's name, which the color escape replaces in place.
 */
void G_Ai_ColorNamePrefix(const GameClient *cl, char *name);

/**
 * @return The highest skill of the AI players that join: `g_aiMaxSkill`, from 0 to 1, or 1 in a
 * practice match, whose ladder names its AI players.
 */
float G_Ai_MaxSkill(void);

/**
 * @return True if the roster entry's skill is at most `G_Ai_MaxSkill`, so that it MAY join. The
 * fill and the level's `ai` key never add an entry above it, nor with a lower skill than its own,
 * because players know each AI player by its name. Only `addAi` with a skill MAY do so.
 */
bool G_Ai_IsAllowed(const GameAiRoster *entry);

/**
 * @return True if a roster entry MAY be drawn: one of no group that MAY join (`G_Ai_IsAllowed`).
 */
bool G_Ai_IsAnyAllowed(void);
uint32_t G_Ai_RosterCount(void);
int32_t G_Ai_LevelRosterCount(void);
bool G_Ai_IsLevelRoster(const GameAiRoster *entry);
const GameClient *G_Ai_KickChoice(void);
void G_Ai_CheckLevelRoster(void);
void G_Ai_PrintRoster(void);
#endif
