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

#include "g_local.h"
#include "bg_warmup.h"

/**
 * @file
 * @brief The warmup, for any gameplay that answers `G_HasWarmup`: everyone plays with every weapon, and
 * nothing counts, until all the players are `ready`. Then a countdown runs, and the match starts clean.
 * Who plays, and what the match is, are the gameplay's own.
 */

typedef enum {
  WARMUP_WAITING,
  WARMUP_COUNTING,
  WARMUP_OVER
} GameWarmupState;

static struct {
  GameWarmupState state;

  /**
   * @brief Who plays, and which of them said that they are ready, as bits by client number.
   */
  uint64_t players, ready;

  /**
   * @brief The level time at which the players last changed.
   */
  uint32_t playersTime;

  /**
   * @brief The level time at which the match starts, or started.
   */
  uint32_t startTime;

  /**
   * @brief True if the players who are in the game already are yet to be armed.
   */
  bool arm;
} module;

static struct {
  GameHandleClientCommandHook HandleClientCommand;
  GameFrameWillBeginHook FrameWillBegin;
  GameClientWillDisconnectHook ClientWillDisconnect;
  GameClientScoreKillHook ClientScoreKill;
  GameConfigureLevelHook ConfigureLevel;
  GameCheckWinnerHook CheckWinner;
  GameLevelClockHook LevelClock;
  GameInitInventoryHook InitInventory;
  GameWriteStatsHook WriteStats;
} previous;

static bool installed;

/**
 * @brief The tail of the `G_HasWarmup` chain: the match starts with the level.
 */
static bool G_HasWarmup_Common(void) {
  return false;
}

GameHasWarmupHook G_HasWarmup = G_HasWarmup_Common;

/**
 * @return True if the match has yet to start.
 */
bool G_IsWarmup(void) {
  return module.state != WARMUP_OVER && G_HasWarmup();
}

/**
 * @return The client's bit in `module.players` and `module.ready`.
 */
static uint64_t G_Warmup_Bit(const GameClient *cl) {
  return (uint64_t) 1 << cl->ps.client;
}

/**
 * @return True if the client plays, rather than watches.
 */
static bool G_Warmup_IsPlayer(const GameClient *cl) {
  return cl->entity && !cl->persistent.spectator;
}

/**
 * @return True if there is someone to play against: two players, on two teams if there are teams.
 */
static bool G_Warmup_HasOpponents(void) {

  const GameClient *first = NULL;

  G_ForEachClient(cl, {
    if (G_Warmup_IsPlayer(cl)) {
      if (first == NULL) {
        first = cl;
      } else if (!gameLevel.teams || cl->persistent.team != first->persistent.team) {
        return true;
      }
    }
  });

  return false;
}

/**
 * @return True if the player is ready. A bot is ready when every person who plays is, or a few seconds
 * after the last player joined, if they are all bots.
 */
static bool G_Warmup_IsReady(const GameClient *cl) {

  if (!cl->ai) {
    return module.ready & G_Warmup_Bit(cl);
  }

  bool people = false;

  G_ForEachClient(other, {
    if (!other->ai && G_Warmup_IsPlayer(other)) {
      if (!G_Warmup_IsReady(other)) {
        return false;
      }
      people = true;
    }
  });

  return people || gameLevel.time - module.playersTime >= WARMUP_AI_READY * 1000;
}

/**
 * @return True if the match may start: it has opponents, and every player is ready.
 */
static bool G_Warmup_CanStart(void) {

  if (!G_Warmup_HasOpponents()) {
    return false;
  }

  G_ForEachClient(cl, {
    if (G_Warmup_IsPlayer(cl) && !G_Warmup_IsReady(cl)) {
      return false;
    }
  });

  return true;
}

/**
 * @brief Gives the client every weapon of the level's items, and all the ammo they carry.
 */
static void G_Warmup_Arm(GameClient *cl) {

  const GameItems items = gameLevel.items == ITEMS_DEFAULT ? ITEMS_QUETOO : gameLevel.items;

  for (GameItemTag tag = WEAPON_FIRST; tag < WEAPON_LAST; tag++) {

    if (GameItems_MapTag(items, tag) != tag) {
      continue;
    }

    cl->inventory[tag] = 1;

    const GameItemTag ammo = gameItems[tag].def.ammo;
    if (ammo) {
      G_SetAmmo(cl, &gameItems[ammo], G_AmmoMax(cl, &gameItems[ammo]));
    }
  }
}

/**
 * @brief Starts a warmup, which ends any match that is on. No one is ready, and whoever plays already
 * is armed in the next frame, when a client who is leaving has left.
 */
void G_Warmup_Begin(void) {

  module.state = WARMUP_WAITING;
  module.ready = 0;
  module.playersTime = gameLevel.time;
  module.arm = true;
}

/**
 * @brief Starts the match, of which the warmup leaves nothing: the scores, the projectiles, the dropped
 * items and the weapons are cleared, the level's items are back, and the players spawn again.
 */
static void G_Warmup_End(void) {

  module.state = WARMUP_OVER;
  module.startTime = gameLevel.time;

  $(gameLevel.frags, removeAll);

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    gameTeamList[i].frags = 0;
  }

  G_ForEachClient(cl, {
    if (G_Warmup_IsPlayer(cl)) {
      G_ClientResetStats(cl);
      G_ClientRespawn(cl, false);
    }
  });

  G_ForEachEntity(ent, {
    if (ent->owner && ent->owner->client && !ent->item && !ent->dead) {
      G_FreeEntity(ent);
    }
  });

  G_ResetItems();
}

/**
 * @brief Runs the warmup for a frame, and the countdown. Both change on whole seconds, on which the
 * clock is published.
 */
static void G_Warmup_Run(void) {

  uint64_t players = 0;

  G_ForEachClient(cl, {
    if (G_Warmup_IsPlayer(cl)) {
      players |= G_Warmup_Bit(cl);

      if (module.arm && !cl->entity->dead) {
        G_Warmup_Arm(cl);
      }
    }
  });

  module.arm = false;

  if (module.players != players) {
    module.players = players;
    module.playersTime = gameLevel.time;
    module.ready &= players; // whoever stopped playing is not ready when they play again
  }

  const bool canStart = G_Warmup_CanStart();

  if (module.state == WARMUP_COUNTING && !canStart) {
    module.state = WARMUP_WAITING;
    gi.BroadcastPrint(PRINT_HIGH, "The countdown is cancelled\n");
  }

  if (!canStart || gameLevel.frameNum % QUETOO_TICK_RATE) {
    return;
  }

  if (module.state == WARMUP_WAITING) {
    module.state = WARMUP_COUNTING;
    module.startTime = gameLevel.time + WARMUP_COUNTDOWN * 1000;
  }

  if (gameLevel.time >= module.startTime) {
    G_Warmup_End();
  } else {
    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.countdown[(module.startTime - gameLevel.time) / 1000],
      .flags = SOUND_RELATIVE,
    }, MULTICAST_ALL_R);
  }
}

/**
 * @brief Runs the warmup ahead of the frame, so that whoever it spawns is seen spawned within it. The
 * match is over once the intermission begins.
 */
static void G_FrameWillBegin_Warmup(void) {

  if (gameLevel.intermission.time) {
    module.state = WARMUP_WAITING;
  } else if (G_IsWarmup()) {
    G_Warmup_Run();
  }

  previous.FrameWillBegin();
}

/**
 * @brief Client numbers are reused, so a client who leaves takes their `ready` with them.
 */
static void G_ClientWillDisconnect_Warmup(GameClient *cl) {

  module.ready &= ~G_Warmup_Bit(cl);

  previous.ClientWillDisconnect(cl);
}

/**
 * @brief `ready` and `notReady`.
 */
static void G_Warmup_Ready_f(GameClient *cl, bool ready) {

  if (!G_IsWarmup() || gameLevel.intermission.time || !G_Warmup_IsPlayer(cl)) {
    gi.ClientPrint(cl, PRINT_HIGH, "You have no match to get ready for\n");
    return;
  }

  const uint64_t bit = G_Warmup_Bit(cl);

  if (ready != !!(module.ready & bit)) {
    module.ready ^= bit;
    gi.BroadcastPrint(PRINT_HIGH, "%s is %s\n", cl->persistent.netName, ready ? "ready" : "not ready");
  }
}

/**
 * @brief Handles `ready` and `notReady`.
 */
static bool G_HandleClientCommand_Warmup(GameClient *cl, const char *cmd) {

  if (!Str_CaseCompare(cmd, "ready")) {
    G_Warmup_Ready_f(cl, true);
    return true;
  }

  if (!Str_CaseCompare(cmd, "notReady")) {
    G_Warmup_Ready_f(cl, false);
    return true;
  }

  return previous.HandleClientCommand(cl, cmd);
}

/**
 * @brief The warmup is not scored.
 */
static void G_ClientScoreKill_Warmup(GameClient *cl, GameEntity *attacker, uint32_t mod) {

  if (G_IsWarmup()) {
    return;
  }

  previous.ClientScoreKill(cl, attacker, mod);
}

/**
 * @brief No one wins in the warmup, where whoever stayed still shows the score of an abandoned match.
 */
static bool G_CheckWinner_Warmup(void) {

  if (G_IsWarmup()) {
    return false;
  }

  return previous.CheckWinner();
}

/**
 * @brief The clock stands still until the match starts, and counts from there.
 */
static void G_LevelClock_Warmup(uint32_t *time, uint32_t *limit) {

  previous.LevelClock(time, limit);

  if (G_HasWarmup()) {
    *time = G_IsWarmup() ? 0 : gameLevel.time - module.startTime;
  }
}

/**
 * @brief The warmup is played with every weapon.
 */
static void G_InitInventory_Warmup(GameClient *cl) {

  previous.InitInventory(cl);

  if (G_IsWarmup()) {
    G_Warmup_Arm(cl);
  }
}

/**
 * @brief Writes `STAT_WARMUP`, which the HUD shows the warmup and the countdown by.
 */
static void G_WriteStats_Warmup(GameClient *cl) {

  previous.WriteStats(cl);

  GameWarmupStat stat = WARMUP_STAT_NONE;
  int32_t seconds = 0;

  if (G_HasWarmup() && !gameLevel.intermission.time) {

    switch (module.state) {
      case WARMUP_WAITING:
        if (!G_Warmup_HasOpponents()) {
          stat = WARMUP_STAT_WAITING;
        } else if (G_Warmup_IsPlayer(cl) && G_Warmup_IsReady(cl)) {
          stat = WARMUP_STAT_READY;
        } else {
          stat = WARMUP_STAT_NOT_READY;
        }
        break;
      case WARMUP_COUNTING:
        stat = WARMUP_STAT_COUNTDOWN;
        seconds = (module.startTime - gameLevel.time + 999) / 1000;
        break;
      case WARMUP_OVER:
        if (gameLevel.time - module.startTime < 1000) {
          stat = WARMUP_STAT_FIGHT;
        }
        break;
    }
  }

  cl->ps.stats[STAT_WARMUP] = stat | (seconds << 8);
}

/**
 * @brief The level, or the game, starts over from a warmup.
 */
static void G_ConfigureLevel_Warmup(void) {

  G_Warmup_Begin();

  previous.ConfigureLevel();
}

/**
 * @brief Installs the warmup over the hooks it needs, once per module image. A gameplay that has a
 * warmup installs after it.
 */
void G_Warmup_Init(void) {

  memset(&module, 0, sizeof(module)); // the clients of the last server are gone

  if (!installed) {
    installed = true;

    previous.HandleClientCommand = G_HandleClientCommand;
    G_HandleClientCommand = G_HandleClientCommand_Warmup;

    previous.FrameWillBegin = G_FrameWillBegin;
    G_FrameWillBegin = G_FrameWillBegin_Warmup;

    previous.ClientWillDisconnect = G_ClientWillDisconnect;
    G_ClientWillDisconnect = G_ClientWillDisconnect_Warmup;

    previous.ClientScoreKill = G_ClientScoreKill;
    G_ClientScoreKill = G_ClientScoreKill_Warmup;

    previous.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Warmup;

    previous.CheckWinner = G_CheckWinner;
    G_CheckWinner = G_CheckWinner_Warmup;

    previous.LevelClock = G_LevelClock;
    G_LevelClock = G_LevelClock_Warmup;

    previous.InitInventory = G_InitInventory;
    G_InitInventory = G_InitInventory_Warmup;

    previous.WriteStats = G_WriteStats;
    G_WriteStats = G_WriteStats_Warmup;
  }
}
