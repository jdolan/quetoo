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
 * @file
 * @brief Practice: a ladder of matches against AI players, played on a local server.
 */

/**
 * @brief A ladder, by name: every practice match by tier, in the map list's entity format.
 */
#define PRACTICE_LADDER "practice-%s.lst"

/**
 * @brief The entries of a ladder, by name, that the player has cleared, written to the module's
 * user directory.
 */
#define PRACTICE_PROGRESS "progress-%s.lst"

/**
 * @brief The most tiers of a ladder.
 */
#define PRACTICE_MAX_TIERS 4

/**
 * @brief The most entries of a tier.
 */
#define PRACTICE_MAX_TIER_ENTRIES 16

/**
 * @brief The most AI players of an entry.
 */
#define PRACTICE_MAX_AI 15

/**
 * @brief A ladder that a `practice-<name>.lst` file holds.
 */
typedef struct {

  /**
   * @brief The name, which `cg_practiceLadder` takes.
   */
  char name[MAX_QPATH];

  /**
   * @brief The title that the file's `title` entity gives, or the name if it gives none.
   */
  char title[MAX_QPATH];

  /**
   * @brief The gameplay that the file's `title` entity sets, or `NULL` to let the player choose.
   */
  const GamePlay *gamePlay;

  /**
   * @brief The number of teams that the file's `title` entity sets, or -1 if it sets none. A
   * ladder that sets it lets the player choose among team gameplays only, and one that does not,
   * among the others.
   */
  int32_t numTeams;

  /**
   * @brief The most players that a match of the ladder holds, as the file's `title` entity sets it, for the
   * matches whose scenarios bring players of their own, beyond those that they name; or 0.
   */
  int32_t maxClients;
} CGamePracticeLadder;

/**
 * @brief One match of the ladder.
 */
typedef struct {
  /**
   * @brief The tier, a positive number, which groups entries into rows: 1, 2 and 3, or the year
   * of the war that a scenario is set in. A ladder has at most `PRACTICE_MAX_TIERS`.
   */
  int32_t tier;

  /**
   * @brief The map.
   */
  char name[MAX_QPATH];

  /**
   * @brief The scenario played on the map, by name, or empty for the map as it was built. A ladder
   * may hold the same map more than once, with a different scenario each.
   */
  char scenario[MAX_QPATH];

  /**
   * @brief The AI players, by name and separated by spaces.
   */
  char ai[MAX_STRING_CHARS];

  /**
   * @brief The frag limit, the capture limit and the time limit in minutes, or -1 to leave them
   * to the level.
   */
  int32_t fragLimit, captureLimit, timeLimit;

  /**
   * @brief The number of teams, or else the ladder's, or -1 to leave it to the level.
   */
  int32_t numTeams;
} CGamePracticeEntry;

#if defined(__CG_LOCAL_H__)
extern Cvar *cg_practice;
extern Cvar *cg_practiceLadder;

void Cg_Practice_Init(void);
void Cg_Practice_Shutdown(void);

const CGamePracticeLadder *Cg_Practice_Ladders(size_t *count);
const CGamePracticeEntry *Cg_Practice_Ladder(size_t *count);
const GamePlay *Cg_Practice_LadderGamePlay(void);
bool Cg_Practice_OffersGamePlay(const GamePlay *gamePlay);
const GamePlay *Cg_Practice_DefaultGamePlay(void);
uint32_t Cg_Practice_LadderGeneration(void);
bool Cg_Practice_IsCleared(const CGamePracticeEntry *entry, const char *gameplay);

void Cg_Practice_Start(const CGamePracticeEntry *entry, const char *gameplay);
const CGamePracticeEntry *Cg_Practice_Current(void);
const CGamePracticeEntry *Cg_Practice_Next(void);
void Cg_Practice_ResetResult(void);
int32_t Cg_Practice_Result(void);

bool Cg_Practice_PlayNext(void);

/**
 * @brief Pauses a practice match while the menu is open, and resumes it when the menu closes.
 * @remarks A pause that the player made stays when the menu closes. A loss of window focus opens
 * the menu, so it pauses the match too.
 */
void Cg_Practice_CheckPause(void);

/**
 * @brief Resumes a practice match that the open menu paused, for a menu that sends the game a
 * command and stays open or closes with it: a paused server drops a command it does not own.
 * @remarks A pause that the player made stays.
 */
void Cg_Practice_Resume(void);

void Cg_Practice_Retry(void);
void Cg_Practice_Exit(void);
#endif
