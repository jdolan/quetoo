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

/**
 * @file
 * @brief What `STAT_DUEL` tells the HUD, shared by the game and the client game.
 */

/**
 * @brief The state of a duel, as the client in view has it: the low byte of `STAT_DUEL`. The high byte
 * is the seconds left of the countdown.
 */
typedef enum {
  /**
   * @brief There is nothing to show: the gameplay is not a duel, or the duel is on.
   */
  DUEL_STAT_NONE,

  /**
   * @brief The warmup, with no opponent yet.
   */
  DUEL_STAT_WAITING,

  /**
   * @brief The warmup, and the client is not ready.
   */
  DUEL_STAT_WARMUP,

  /**
   * @brief The warmup, and the client is ready, but the opponent is not.
   */
  DUEL_STAT_READY,

  /**
   * @brief The countdown to the start.
   */
  DUEL_STAT_COUNTDOWN,

  /**
   * @brief The duel has just started.
   */
  DUEL_STAT_FIGHT
} GameDuelStat;
