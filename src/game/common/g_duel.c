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

/**
 * @file
 * @brief The duel, `g_gameplay duel`: two play, and everyone else waits in line. Each duel starts from
 * a warmup, `g_warmup.c`, once both players are ready.
 */

#define DUELISTS 2

static struct {
  /**
   * @brief The two who play.
   */
  GameClient *duelists[DUELISTS];

  /**
   * @brief The overtime added to the duel, in milliseconds.
   */
  uint32_t overtime;

  /**
   * @brief Each waiting client's place in line, as the ticket they drew, or 0 if they do not wait.
   */
  uint32_t tickets[MAX_CLIENTS], lastTicket;

  /**
   * @brief Who lost the duel that ended the level, and gives up their seat to the first in line.
   */
  GameClient *loser;
} module;

static struct {
  GameHandleClientCommandHook HandleClientCommand;
  GameFrameWillBeginHook FrameWillBegin;
  GameClientRequestJoinHook ClientRequestJoin;
  GameClientWillDisconnectHook ClientWillDisconnect;
  GameConfigureLevelHook ConfigureLevel;
  GameHasWarmupHook HasWarmup;
  GameLevelClockHook LevelClock;
  GameInhibitItemHook InhibitItem;
  GameAiReservedClientsHook Ai_ReservedClients;
} previous;

static bool installed;

/**
 * @return True if the level plays duels.
 */
static bool G_Duel_Active(void) {
  return gameLevel.gameplay == GAMEPLAY_DUEL && !editor->value;
}

/**
 * @return True if a duel is on, rather than warmed up for.
 */
static bool G_Duel_Live(void) {
  return G_Duel_Active() && !G_IsWarmup();
}

/**
 * @return The client's seat, or -1 if they do not play. The seat of `NULL` is the first empty one.
 */
static int32_t G_Duel_Seat(const GameClient *cl) {

  for (int32_t i = 0; i < DUELISTS; i++) {
    if (module.duelists[i] == cl) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief Puts the client at the end of the line, unless they are in it.
 */
static void G_Duel_Enqueue(const GameClient *cl) {

  uint32_t *ticket = &module.tickets[cl->ps.client];
  if (*ticket == 0) {
    *ticket = ++module.lastTicket;
  }
}

/**
 * @return True if `a` goes before `b` in line. People go before bots.
 */
static bool G_Duel_GoesBefore(const GameClient *a, const GameClient *b) {

  if (!a->ai != !b->ai) {
    return !a->ai;
  }

  return module.tickets[a->ps.client] < module.tickets[b->ps.client];
}

/**
 * @return The first in line, or `NULL` if no one waits.
 */
static GameClient *G_Duel_Next(void) {

  GameClient *next = NULL;

  G_ForEachClient(cl, {
    if (module.tickets[cl->ps.client] && (!next || G_Duel_GoesBefore(cl, next))) {
      next = cl;
    }
  });

  return next;
}

/**
 * @brief Seats the client, who leaves the line. Whether they are a spectator is the caller's.
 */
static void G_Duel_Sit(GameClient *cl, int32_t seat) {

  module.duelists[seat] = cl;
  module.tickets[cl->ps.client] = 0;
}

/**
 * @brief Empties a seat, which forfeits a duel that is on.
 */
static void G_Duel_Vacate(int32_t seat) {

  const GameClient *cl = module.duelists[seat];

  module.duelists[seat] = NULL;

  if (G_Duel_Live()) {
    gi.BroadcastPrint(PRINT_HIGH, "%s forfeits the duel\n", cl->persistent.netName);
    G_Warmup_Begin();
  }
}

/**
 * @brief Sends a duelist to the end of the line.
 */
static void G_Duel_Stand(int32_t seat) {

  GameClient *cl = module.duelists[seat];

  module.duelists[seat] = NULL;

  G_Duel_Enqueue(cl);

  if (cl->entity) {
    G_TossInventory(cl);
    G_ClientSpectate(cl, false);
  } else {
    cl->persistent.spectator = true;
  }
}

/**
 * @return An empty seat for the client, or -1 if there is none. A person may take a bot's, unless the
 * bot is playing another person.
 */
static int32_t G_Duel_OpenSeat(const GameClient *cl) {

  const int32_t empty = G_Duel_Seat(NULL);
  if (empty != -1 || cl->ai) {
    return empty;
  }

  int32_t seat = -1, bots = 0;

  // take the seat of the bot that the population control is about to drop, if it plays
  const GameClient *kick = G_Ai_KickChoice();

  for (int32_t i = 0; i < DUELISTS; i++) {
    if (module.duelists[i]->ai) {
      bots++;
      if (seat == -1 || module.duelists[i] == kick) {
        seat = i;
      }
    }
  }

  if (seat == -1 || (G_Duel_Live() && bots < DUELISTS)) {
    return -1;
  }

  G_Duel_Stand(seat);

  if (G_Duel_Live()) {
    G_Warmup_Begin();
  }

  return seat;
}

/**
 * @brief Lets the first in line play while there is a seat for them.
 */
static void G_Duel_FillSeats(void) {

  GameClient *next;
  while ((next = G_Duel_Next())) {

    const int32_t seat = G_Duel_OpenSeat(next);
    if (seat == -1) {
      break;
    }

    G_Duel_Sit(next, seat);

    next->persistent.spectator = false;

    if (next->entity) {
      G_ClientRespawn(next, true);
    }
  }
}

/**
 * @brief Runs the line for a frame.
 */
static void G_Duel_Run(void) {

  // whoever turned spectator, by their own wish or by a vote, does not play
  for (int32_t i = 0; i < DUELISTS; i++) {
    if (module.duelists[i] && module.duelists[i]->persistent.spectator) {
      G_Duel_Vacate(i);
    }
  }

  G_Duel_FillSeats();
}

/**
 * @brief The level is over, and with it the duel, whose loser is held to give up their seat.
 */
static void G_Duel_Finish(void) {

  if (G_Duel_Live()) {
    const GameClient *a = module.duelists[0], *b = module.duelists[1];

    if (a && b && a->persistent.frags != b->persistent.frags) {
      module.loser = module.duelists[a->persistent.frags > b->persistent.frags];
    }
  }
}

/**
 * @brief Runs the duel ahead of the warmup, which counts whoever was seated, and may start the duel.
 */
static void G_FrameWillBegin_Duel(void) {

  const bool live = G_Duel_Live();

  if (G_Duel_Active()) {
    if (gameLevel.intermission.time) {
      G_Duel_Finish();
    } else {
      G_Duel_Run();
    }
  }

  previous.FrameWillBegin();

  if (!live && G_Duel_Live()) {
    module.overtime = 0;

    gi.BroadcastPrint(PRINT_HIGH, "%s vs. %s: fight!\n",
                      module.duelists[0]->persistent.netName, module.duelists[1]->persistent.netName);
  }
}

/**
 * @brief The first two to join play. Anyone after them waits in line.
 */
static bool G_ClientRequestJoin_Duel(GameClient *cl) {

  if (!previous.ClientRequestJoin(cl)) {
    return false;
  }

  if (!G_Duel_Active() || G_Duel_Seat(cl) != -1) {
    return true;
  }

  G_Duel_Enqueue(cl);

  // the line may be waiting for a seat that has just opened, and no one is seated in the intermission
  if (G_Duel_Next() == cl && !gameLevel.intermission.time) {
    const int32_t seat = G_Duel_OpenSeat(cl);
    if (seat != -1) {
      G_Duel_Sit(cl, seat);
      return true;
    }
  }

  int32_t place = 1;
  G_ForEachClient(other, {
    if (other != cl && module.tickets[other->ps.client] && G_Duel_GoesBefore(other, cl)) {
      place++;
    }
  });

  gi.ClientPrint(cl, PRINT_HIGH, "You are number %d in line to play\n", place);

  return false;
}

/**
 * @brief A leaving client's seat goes to the first in line, and their place in line to no one.
 */
static void G_ClientWillDisconnect_Duel(GameClient *cl) {

  if (module.loser == cl) {
    module.loser = NULL;
  }

  module.tickets[cl->ps.client] = 0;

  const int32_t seat = G_Duel_Seat(cl);
  if (seat != -1) {
    G_Duel_Vacate(seat);
  }

  previous.ClientWillDisconnect(cl);
}

/**
 * @brief Handles the `spectate` of a client in line, who leaves it.
 */
static bool G_HandleClientCommand_Duel(GameClient *cl, const char *cmd) {

  if (!Str_Compare(cmd, "spectate") && module.tickets[cl->ps.client]) {
    module.tickets[cl->ps.client] = 0;
    gi.ClientPrint(cl, PRINT_HIGH, "You left the line to play\n");
    return true;
  }

  return previous.HandleClientCommand(cl, cmd);
}

/**
 * @brief Each duel starts from a warmup.
 */
static bool G_HasWarmup_Duel(void) {
  return G_Duel_Active() || previous.HasWarmup();
}

/**
 * @brief The clock runs on into overtime while the duel is tied.
 */
static void G_LevelClock_Duel(uint32_t *time, uint32_t *limit) {

  previous.LevelClock(time, limit);

  if (!G_Duel_Live() || *limit == 0) {
    return;
  }

  const GameClient *a = module.duelists[0], *b = module.duelists[1];

  if (*time >= *limit + module.overtime && a->persistent.frags == b->persistent.frags) {

    while (*time >= *limit + module.overtime) {
      module.overtime += DUEL_OVERTIME * 60 * 1000;
    }

    gi.BroadcastPrint(PRINT_HIGH, "Tied at %d: %d minutes of overtime\n", a->persistent.frags, DUEL_OVERTIME);
  }

  *limit += module.overtime;
}

/**
 * @brief A duel is played without powerups.
 */
static bool G_InhibitItem_Duel(const GameEntity *ent) {

  if (G_Duel_Active() && ent->item->def.type == ITEM_TYPE_POWERUP) {
    return true;
  }

  return previous.InhibitItem(ent);
}

/**
 * @brief The bots that top up the population leave every slot free but the two that play.
 */
static int32_t G_Ai_ReservedClients_Duel(void) {

  const int32_t reserved = previous.Ai_ReservedClients();

  return G_Duel_Active() ? Maxi(reserved, sv_maxClients->integer - DUELISTS) : reserved;
}

/**
 * @brief The level, or the game, starts over: the winner stays, the loser of the last duel lets the
 * first in line play. In any other gameplay, no one has to wait in line.
 */
static void G_ConfigureLevel_Duel(void) {

  if (G_Duel_Active()) {

    const int32_t loser = module.loser && G_Duel_Next() ? G_Duel_Seat(module.loser) : -1;
    if (loser != -1) {
      G_Duel_Stand(loser);
    }

    G_Duel_FillSeats();

  } else {
    memset(module.duelists, 0, sizeof(module.duelists));

    G_ForEachClient(cl, {
      if (module.tickets[cl->ps.client]) {
        module.tickets[cl->ps.client] = 0;

        if (!gameLevel.teams) { // whose players join by their team
          cl->persistent.spectator = false;

          if (cl->entity) {
            G_ClientRespawn(cl, false);
          }
        }
      }
    });
  }

  module.loser = NULL;

  previous.ConfigureLevel();
}

/**
 * @brief Installs the duel over the hooks it needs, the warmup's among them, once per module image.
 */
void G_Duel_Init(void) {

  memset(&module, 0, sizeof(module)); // the clients of the last server are gone

  if (!installed) {
    installed = true;

    previous.HandleClientCommand = G_HandleClientCommand;
    G_HandleClientCommand = G_HandleClientCommand_Duel;

    previous.FrameWillBegin = G_FrameWillBegin;
    G_FrameWillBegin = G_FrameWillBegin_Duel;

    previous.ClientRequestJoin = G_ClientRequestJoin;
    G_ClientRequestJoin = G_ClientRequestJoin_Duel;

    previous.ClientWillDisconnect = G_ClientWillDisconnect;
    G_ClientWillDisconnect = G_ClientWillDisconnect_Duel;

    previous.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Duel;

    previous.HasWarmup = G_HasWarmup;
    G_HasWarmup = G_HasWarmup_Duel;

    previous.LevelClock = G_LevelClock;
    G_LevelClock = G_LevelClock_Duel;

    previous.InhibitItem = G_InhibitItem;
    G_InhibitItem = G_InhibitItem_Duel;

    previous.Ai_ReservedClients = G_Ai_ReservedClients;
    G_Ai_ReservedClients = G_Ai_ReservedClients_Duel;
  }
}
