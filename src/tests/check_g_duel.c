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

#include "tests.h"

#include "g_local.h"
#include "bg_warmup.h"

/**
 * @file
 * @brief The duel and its warmup, run frame by frame: no server and no level. What they ask of the rest of the
 * game is reimplemented here, as little as it takes to see the result.
 */

Quetoo quetoo;

GameImport gi;
GameExport ge;
GameLevel gameLevel;
GameMedia gameMedia;
GameItem *gameItems;
GameTeam gameTeamList[MAX_TEAMS];
Cvar *sv_maxClients;
Cvar *sv_maxEntities;
Cvar *editor;

static GameItem items[ITEM_TOTAL];
static GameClient clients[8];
static GameEntity entities[32];
static GameAi ais[8];

static int32_t resets, countdowns;

/**
 * @brief The tails of the chains that the duel installs over.
 */
static bool Test_HandleClientCommand(GameClient *cl, const char *cmd) {
  return false;
}

static void Test_Notify(void) {
}

static bool Test_ClientRequestJoin(GameClient *cl) {
  return true;
}

static void Test_ClientNotify(GameClient *cl) {
}

static void Test_ClientScoreKill(GameClient *cl, GameEntity *attacker, uint32_t mod) {
  attacker->client->persistent.frags++;
}

static bool Test_CheckWinner(void) {
  return true;
}

static void Test_LevelClock(uint32_t *time, uint32_t *limit) {
}

static bool Test_InhibitItem(const GameEntity *ent) {
  return false;
}

static void Test_InitInventory(GameClient *cl) {
  cl->inventory[WEAPON_BLASTER] = 1;
}

static int32_t Test_ReservedClients(void) {
  return 0;
}

GameHandleClientCommandHook G_HandleClientCommand = Test_HandleClientCommand;
GameFrameWillBeginHook G_FrameWillBegin = Test_Notify;
GameClientRequestJoinHook G_ClientRequestJoin = Test_ClientRequestJoin;
GameClientWillDisconnectHook G_ClientWillDisconnect = Test_ClientNotify;
GameClientScoreKillHook G_ClientScoreKill = Test_ClientScoreKill;
GameConfigureLevelHook G_ConfigureLevel = Test_Notify;
GameCheckWinnerHook G_CheckWinner = Test_CheckWinner;
GameLevelClockHook G_LevelClock = Test_LevelClock;
GameInhibitItemHook G_InhibitItem = Test_InhibitItem;
GameInitInventoryHook G_InitInventory = Test_InitInventory;
GameWriteStatsHook G_WriteStats = Test_ClientNotify;
GameAiReservedClientsHook G_Ai_ReservedClients = Test_ReservedClients;
GameTossInventoryHook G_TossInventory = Test_ClientNotify;

/**
 * @see g_client.c
 */
void G_ClientRespawn(GameClient *cl, bool voluntary) {
  memset(cl->inventory, 0, sizeof(cl->inventory));
  cl->entity->dead = cl->persistent.spectator;
  if (!cl->persistent.spectator) {
    G_InitInventory(cl);
  }
}

void G_ClientSpectate(GameClient *cl, bool voluntary) {
  cl->persistent.spectator = true;
  G_ClientRespawn(cl, voluntary);
}

void G_ClientResetStats(GameClient *cl) {
  cl->persistent.frags = cl->persistent.deaths = 0;
}

/**
 * @see g_item.c
 */
int16_t G_AmmoMax(const GameClient *cl, const GameItem *item) {
  return item->def.max;
}

bool G_SetAmmo(GameClient *cl, const GameItem *item, int16_t count) {
  cl->inventory[item->def.tag] = count;
  return true;
}

void G_ResetItems(void) {
  resets++;
}

void G_FreeEntity(GameEntity *ent) {
  memset(ent, 0, sizeof(*ent));
}

void G_MulticastSound(const GamePlaySound *play, Multicast to) {
  countdowns++;
}

const GameClient *G_Ai_KickChoice(void) {
  const GameClient *kick = NULL;
  G_ForEachClient(cl, {
    if (cl->ai) {
      kick = cl;
    }
  });
  return kick;
}

static void Test_BroadcastPrint(const int32_t level, const char *fmt, ...) {
}

static void Test_ClientPrint(const GameClient *cl, const int32_t level, const char *fmt, ...) {
}

/**
 * @brief Puts a client in the game, as `G_ClientBegin` does.
 */
static GameClient *Test_Begin(int32_t slot, bool ai) {

  GameClient *cl = &clients[slot];

  cl->inUse = true;
  cl->ai = ai ? &ais[slot] : NULL;

  cl->entity = &entities[slot];
  cl->entity->inUse = true;
  cl->entity->client = cl;

  if (!cl->persistent.spectator) {
    cl->persistent.spectator = !G_ClientRequestJoin(cl);
  }

  G_ClientRespawn(cl, true);

  return cl;
}

/**
 * @brief Takes a client out of the game, as `G_ClientDisconnect` does.
 */
static void Test_Disconnect(GameClient *cl) {

  G_ClientWillDisconnect(cl);

  const uint8_t client = cl->ps.client;
  memset(cl->entity, 0, sizeof(*cl->entity));
  memset(cl, 0, sizeof(*cl));
  cl->ps.client = client;
}

/**
 * @brief Runs the given number of frames.
 */
static void Test_Frames(int32_t frames) {

  for (int32_t i = 0; i < frames; i++) {
    gameLevel.frameNum++;
    gameLevel.time = gameLevel.frameNum * QUETOO_TICK_MILLIS;

    G_FrameWillBegin();
  }
}

/**
 * @brief The clock, as `G_RunTimers` reads it.
 * @return True if the time limit is hit.
 */
static bool Test_Clock(uint32_t *time, uint32_t *limit) {

  *time = gameLevel.time;
  *limit = gameLevel.timeLimit;

  G_LevelClock(time, limit);

  return *limit && *time >= *limit;
}

/**
 * @return The client's `STAT_WARMUP`, without the seconds.
 */
static GameWarmupStat Test_Stat(GameClient *cl) {
  G_WriteStats(cl);
  return cl->ps.stats[STAT_WARMUP] & 0xff;
}

/**
 * @brief Gets both clients ready, and runs the countdown.
 */
static void Test_Fight(GameClient *a, GameClient *b) {

  G_HandleClientCommand(a, "ready");
  G_HandleClientCommand(b, "ready");

  Test_Frames((WARMUP_COUNTDOWN + 1) * QUETOO_TICK_RATE);

  ck_assert(Test_Stat(a) == WARMUP_STAT_FIGHT || Test_Stat(a) == WARMUP_STAT_NONE);
}

/**
 * @brief Loads the next level, which every client begins again.
 */
static void Test_NextLevel(void) {

  const GameLevel level = gameLevel;

  memset(&gameLevel, 0, sizeof(gameLevel));
  gameLevel.gameplay = level.gameplay;
  gameLevel.timeLimit = level.timeLimit;
  gameLevel.frags = level.frags;

  G_ForEachClient(cl, {
    cl->entity = NULL;
  });

  G_ConfigureLevel();

  G_ForEachClient(cl, {
    Test_Begin(cl->ps.client, cl->ai != NULL);
  });
}

/**
 * @brief Setup fixture.
 */
static void setup(void) {

  Mem_Init();
  Cmd_Init();
  Cvar_Init();

  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.ClientPrint = Test_ClientPrint;

  memset(clients, 0, sizeof(clients));
  for (size_t i = 0; i < lengthof(clients); i++) {
    ge.clients[i] = &clients[i];
    clients[i].ps.client = i;
  }

  memset(entities, 0, sizeof(entities));
  for (size_t i = 0; i < lengthof(entities); i++) {
    ge.entities[i] = &entities[i];
  }

  sv_maxClients = Cvar_Add("sv_maxClients", "8", 0, "");
  sv_maxEntities = Cvar_Add("sv_maxEntities", "32", 0, "");
  editor = Cvar_Add("editor", "0", 0, "");

  for (GameItemTag tag = ITEM_NONE + 1; tag < ITEM_TOTAL; tag++) {
    items[tag].def = gameItemDefs[tag];
  }
  gameItems = items;

  memset(&gameLevel, 0, sizeof(gameLevel));
  gameLevel.gameplay = GAMEPLAY_DUEL;
  gameLevel.timeLimit = DUEL_TIME_LIMIT * 60 * 1000;
  gameLevel.frags = $(alloc(Vector), initWithSize, sizeof(GameFrag));

  resets = countdowns = 0;

  G_Warmup_Init();
  G_Duel_Init();
  G_ConfigureLevel();
}

/**
 * @brief Teardown fixture.
 */
static void teardown(void) {

  gameLevel.frags = release(gameLevel.frags);

  Cvar_Shutdown();
  Cmd_Shutdown();
  Mem_Shutdown();
}

/**
 * @brief The warmup lasts until both are ready, with every weapon, no score and the clock at rest.
 */
START_TEST(the_warmup_waits_for_both_players)
  {
    GameClient *a = Test_Begin(0, false);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_WAITING);

    GameClient *b = Test_Begin(1, false);
    ck_assert(!a->persistent.spectator && !b->persistent.spectator);

    Test_Frames(10 * QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_NOT_READY);

    ck_assert_int_eq(a->inventory[WEAPON_RAILGUN], 1);
    ck_assert_int_eq(a->inventory[WEAPON_BFG10K], 1);
    ck_assert_int_eq(a->inventory[WEAPON_QUAKE_NAILGUN], 0);
    ck_assert_int_eq(a->inventory[AMMO_ROCKETS], gameItemDefs[AMMO_ROCKETS].max);

    G_ClientScoreKill(b, a->entity, 0);
    ck_assert_int_eq(a->persistent.frags, 0);

    uint32_t time, limit;
    ck_assert(!Test_Clock(&time, &limit));
    ck_assert_uint_eq(time, 0);
    ck_assert_uint_eq(limit, 10 * 60 * 1000);

    ck_assert(G_HandleClientCommand(a, "ready"));
    Test_Frames(10 * QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_READY);
    ck_assert_int_eq(Test_Stat(b), WARMUP_STAT_NOT_READY);
  }
END_TEST

/**
 * @brief The countdown runs from 3 to 1, and the duel starts with nothing left of the warmup.
 */
START_TEST(the_countdown_starts_a_clean_duel)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);

    a->persistent.deaths = 4;
    $(gameLevel.frags, add, &(GameFrag) { .time = 1 });

    GameEntity *rocket = &entities[20], *corpse = &entities[21];
    rocket->inUse = corpse->inUse = corpse->dead = true;
    rocket->owner = corpse->owner = a->entity;

    G_HandleClientCommand(a, "ready");
    G_HandleClientCommand(b, "ready");

    Test_Frames(QUETOO_TICK_RATE); // to the next whole second
    for (int32_t i = WARMUP_COUNTDOWN; i > 0; i--) {
      ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_COUNTDOWN);
      ck_assert_int_eq(a->ps.stats[STAT_WARMUP] >> 8, i);
      Test_Frames(QUETOO_TICK_RATE - 1);
      ck_assert_int_eq(a->ps.stats[STAT_WARMUP] >> 8, i);
      Test_Frames(1);
    }

    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_FIGHT);
    ck_assert_int_eq(countdowns, WARMUP_COUNTDOWN);

    ck_assert_int_eq(a->persistent.deaths, 0);
    ck_assert_uint_eq(gameLevel.frags->count, 0);
    ck_assert(!rocket->inUse && corpse->inUse);
    ck_assert_int_eq(resets, 1);

    ck_assert_int_eq(a->inventory[WEAPON_BLASTER], 1);
    ck_assert_int_eq(a->inventory[WEAPON_RAILGUN], 0);

    uint32_t time, limit;
    ck_assert(!Test_Clock(&time, &limit));
    ck_assert_uint_eq(time, 0);

    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_NONE);
    Test_Clock(&time, &limit);
    ck_assert_uint_eq(time, 1000);

    G_ClientScoreKill(b, a->entity, 0);
    ck_assert_int_eq(a->persistent.frags, 1);
  }
END_TEST

/**
 * @brief `notReady`, in any case, stops the countdown.
 */
START_TEST(not_ready_cancels_the_countdown)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);

    G_HandleClientCommand(a, "ready");
    G_HandleClientCommand(b, "ready");
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_COUNTDOWN);

    ck_assert(G_HandleClientCommand(b, "notready"));
    Test_Frames(10 * QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_READY);
    ck_assert_int_eq(resets, 0);
  }
END_TEST

/**
 * @brief A tie at the time limit plays two more minutes, as often as it takes.
 */
START_TEST(a_tie_plays_overtime)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);
    Test_Fight(a, b);

    uint32_t time, limit;
    Test_Clock(&time, &limit);
    const uint32_t left = limit - time;

    Test_Frames(left / QUETOO_TICK_MILLIS - 1);
    ck_assert(!Test_Clock(&time, &limit));
    ck_assert_uint_eq(limit, 10 * 60 * 1000);

    Test_Frames(1);
    ck_assert(!Test_Clock(&time, &limit));
    ck_assert_uint_eq(limit, 12 * 60 * 1000);

    Test_Frames(2 * 60 * QUETOO_TICK_RATE);
    ck_assert(!Test_Clock(&time, &limit));
    ck_assert_uint_eq(limit, 14 * 60 * 1000);

    G_ClientScoreKill(b, a->entity, 0);
    Test_Frames(2 * 60 * QUETOO_TICK_RATE);
    ck_assert(Test_Clock(&time, &limit));
  }
END_TEST

/**
 * @brief Whoever joins a duel waits in line, without a trace in the duel, and plays when a seat opens.
 */
START_TEST(the_first_in_line_takes_an_open_seat)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);
    Test_Fight(a, b);

    GameClient *c = Test_Begin(2, false), *d = Test_Begin(3, false);
    ck_assert(c->persistent.spectator && d->persistent.spectator);

    Test_Frames(QUETOO_TICK_RATE);
    ck_assert(!a->persistent.spectator && !b->persistent.spectator);
    ck_assert_int_eq(a->inventory[WEAPON_RAILGUN], 0);

    // c would rather watch, so d is first, though c asks again
    ck_assert(G_HandleClientCommand(c, "spectate"));
    ck_assert(!G_HandleClientCommand(c, "spectate"));
    ck_assert(!G_ClientRequestJoin(c));

    Test_Disconnect(b);
    Test_Frames(1);
    ck_assert(c->persistent.spectator && !d->persistent.spectator);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_NOT_READY);
    ck_assert_int_eq(a->inventory[WEAPON_RAILGUN], 1);

    // a turns spectator, and is not in line
    G_ClientSpectate(a, true);
    Test_Frames(1);
    ck_assert(!c->persistent.spectator);
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert(a->persistent.spectator);
  }
END_TEST

/**
 * @brief A seat that has just opened is for the first in line, not for whoever asks first.
 */
START_TEST(no_one_jumps_the_line)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);
    Test_Fight(a, b);

    GameClient *c = Test_Begin(2, false);

    // within a frame of play
    Test_Disconnect(b);
    GameClient *d = Test_Begin(3, false);
    Test_Frames(1);
    ck_assert(!c->persistent.spectator && d->persistent.spectator);

    // and in the intermission, for the next level
    Test_Fight(a, c);
    gameLevel.intermission.time = gameLevel.time;
    Test_Frames(1);
    Test_Disconnect(c);
    GameClient *e = Test_Begin(4, false);
    Test_Frames(1);
    ck_assert(d->persistent.spectator && e->persistent.spectator);

    Test_NextLevel();
    Test_Frames(1);
    ck_assert(!a->persistent.spectator && !d->persistent.spectator && e->persistent.spectator);
  }
END_TEST

/**
 * @brief A bot is left alone in the intermission, and gives up its seat on the next level.
 */
START_TEST(no_one_is_seated_in_the_intermission)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, true);
    G_HandleClientCommand(a, "ready");
    Test_Frames((WARMUP_COUNTDOWN + 1) * QUETOO_TICK_RATE);

    G_ClientScoreKill(b, a->entity, 0);
    gameLevel.intermission.time = gameLevel.time;
    Test_Frames(1);

    GameClient *c = Test_Begin(2, false);
    ck_assert(c->persistent.spectator && !b->persistent.spectator);

    Test_NextLevel();
    Test_Frames(1);
    ck_assert(!a->persistent.spectator && !c->persistent.spectator && b->persistent.spectator);
  }
END_TEST

/**
 * @brief The score of a forfeited duel does not win the warmup that follows it.
 */
START_TEST(no_one_wins_the_warmup)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);
    Test_Fight(a, b);
    ck_assert(G_CheckWinner());

    Test_Disconnect(b);
    ck_assert(!G_CheckWinner());

    gameLevel.gameplay = GAMEPLAY_DEATHMATCH;
    ck_assert(G_CheckWinner());
  }
END_TEST

/**
 * @brief The winner stays for the next level, and the loser goes to the end of the line.
 */
START_TEST(the_winner_stays)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);
    GameClient *c = Test_Begin(2, false), *d = Test_Begin(3, false);
    Test_Fight(a, b);

    G_ClientScoreKill(a, b->entity, 0);
    gameLevel.intermission.time = gameLevel.time;
    Test_Frames(1);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_NONE);

    Test_NextLevel();
    Test_Frames(1);
    ck_assert(a->persistent.spectator && d->persistent.spectator);
    ck_assert(!b->persistent.spectator && !c->persistent.spectator);
    ck_assert_int_eq(Test_Stat(b), WARMUP_STAT_NOT_READY);
    ck_assert_int_eq(b->inventory[WEAPON_RAILGUN], 1);

    Test_Disconnect(b);
    Test_Frames(1);
    ck_assert(a->persistent.spectator && !d->persistent.spectator);
  }
END_TEST

/**
 * @brief With no one in line, both play again.
 */
START_TEST(a_rematch_keeps_both_players)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);
    Test_Fight(a, b);

    G_ClientScoreKill(a, b->entity, 0);
    gameLevel.intermission.time = gameLevel.time;
    Test_Frames(1);

    Test_NextLevel();
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert(!a->persistent.spectator && !b->persistent.spectator);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_NOT_READY);
  }
END_TEST

/**
 * @brief A bot is ready with the person it plays, and two bots after a few seconds.
 */
START_TEST(bots_get_ready)
  {
    Test_Begin(0, true);
    GameClient *b = Test_Begin(1, true);

    Test_Frames(WARMUP_AI_READY * QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(b), WARMUP_STAT_NOT_READY);
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(b), WARMUP_STAT_COUNTDOWN);
    Test_Frames(WARMUP_COUNTDOWN * QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(b), WARMUP_STAT_FIGHT);

    // a person takes the seat of a bot, even from a duel of bots
    GameClient *c = Test_Begin(2, false);
    ck_assert(!c->persistent.spectator && b->persistent.spectator);

    Test_Frames(10 * QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(c), WARMUP_STAT_NOT_READY);
    ck_assert(b->persistent.spectator);

    G_HandleClientCommand(c, "ready");
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(c), WARMUP_STAT_COUNTDOWN);
    Test_Frames(WARMUP_COUNTDOWN * QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(c), WARMUP_STAT_FIGHT);

    // but not from a duel with another person
    GameClient *d = Test_Begin(3, false);
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert(d->persistent.spectator && !c->persistent.spectator);

    ck_assert_int_eq(G_Ai_ReservedClients(), 6);
  }
END_TEST

/**
 * @brief The duel withholds powerups, and nothing else.
 */
START_TEST(a_duel_has_no_powerups)
  {
    for (GameItemTag tag = ITEM_NONE + 1; tag < ITEM_TOTAL; tag++) {
      const GameEntity ent = { .item = &items[tag] };
      const bool powerup = gameItemDefs[tag].type == ITEM_TYPE_POWERUP;

      gameLevel.gameplay = GAMEPLAY_DUEL;
      ck_assert_msg(G_InhibitItem(&ent) == powerup, "%s", gameItemDefs[tag].name);

      gameLevel.gameplay = GAMEPLAY_DEATHMATCH;
      ck_assert(!G_InhibitItem(&ent));
    }

    ck_assert_int_eq(gameItemDefs[POWERUP_QUAD].type, ITEM_TYPE_POWERUP);
    ck_assert_int_eq(gameItemDefs[POWERUP_INVISIBILITY].type, ITEM_TYPE_POWERUP);
    ck_assert_int_eq(gameItemDefs[POWERUP_INVULNERABILITY].type, ITEM_TYPE_POWERUP);
    ck_assert_int_eq(gameItemDefs[POWERUP_ADRENALINE].type, ITEM_TYPE_POWERUP);
    ck_assert_int_eq(gameItemDefs[POWERUP_QUAKE2_ADRENALINE].type, ITEM_TYPE_POWERUP);
  }
END_TEST

/**
 * @brief When the gameplay changes, whoever is in line plays, and the duel leaves no trace.
 */
START_TEST(another_gameplay_lets_everyone_play)
  {
    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false), *c = Test_Begin(2, false);
    Test_Fight(a, b);
    ck_assert(c->persistent.spectator);

    gameLevel.gameplay = GAMEPLAY_DEATHMATCH;
    G_ConfigureLevel();
    ck_assert(!c->persistent.spectator);
    ck_assert_int_eq(c->inventory[WEAPON_RAILGUN], 0);

    uint32_t time, limit;
    Test_Clock(&time, &limit);
    ck_assert_uint_eq(time, gameLevel.time);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_NONE);
    ck_assert_int_eq(G_Ai_ReservedClients(), 0);

    G_ClientScoreKill(b, a->entity, 0);
    ck_assert_int_eq(a->persistent.frags, 1);
  }
END_TEST

/**
 * @return True: the gameplay under test has a warmup, and is not a duel.
 */
static bool Test_HasWarmup(void) {
  return true;
}

/**
 * @brief Any gameplay can have a warmup, with teams of any size: all of them must be ready, and a
 * newcomer stops the countdown.
 */
START_TEST(teams_get_ready)
  {
    const GameHasWarmupHook hasWarmup = G_HasWarmup;
    G_HasWarmup = Test_HasWarmup;

    gameLevel.gameplay = GAMEPLAY_TEAM_DEATHMATCH;
    gameLevel.teams = true;
    G_ConfigureLevel();

    GameClient *a = Test_Begin(0, false), *b = Test_Begin(1, false);
    a->persistent.team = b->persistent.team = &gameTeamList[0];

    G_HandleClientCommand(a, "ready");
    G_HandleClientCommand(b, "ready");
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_WAITING);

    GameClient *c = Test_Begin(2, false);
    c->persistent.team = &gameTeamList[1];
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_READY);
    ck_assert_int_eq(Test_Stat(c), WARMUP_STAT_NOT_READY);

    G_HandleClientCommand(c, "ready");
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(c), WARMUP_STAT_COUNTDOWN);

    GameClient *d = Test_Begin(3, false);
    d->persistent.team = &gameTeamList[1];
    Test_Frames(1);
    ck_assert_int_eq(Test_Stat(d), WARMUP_STAT_NOT_READY);

    gameTeamList[0].frags = 3;
    G_HandleClientCommand(d, "ready");
    Test_Frames((WARMUP_COUNTDOWN + 1) * QUETOO_TICK_RATE);
    ck_assert(!G_IsWarmup());
    ck_assert_int_eq(gameTeamList[0].frags, 0);

    // whoever joins the match plays it, and those who leave do not stop it
    Test_Begin(4, false);
    Test_Disconnect(d);
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert(!G_IsWarmup());

    // and the gameplay may call for another
    G_Warmup_Begin();
    Test_Frames(QUETOO_TICK_RATE);
    ck_assert_int_eq(Test_Stat(a), WARMUP_STAT_NOT_READY);
    ck_assert_int_eq(a->inventory[WEAPON_RAILGUN], 1);

    G_HasWarmup = hasWarmup;
  }
END_TEST

int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  Suite *suite = suite_create("check_g_duel");

  TCase *tcase = tcase_create("duel");
  tcase_add_checked_fixture(tcase, setup, teardown);
  tcase_add_test(tcase, the_warmup_waits_for_both_players);
  tcase_add_test(tcase, the_countdown_starts_a_clean_duel);
  tcase_add_test(tcase, not_ready_cancels_the_countdown);
  tcase_add_test(tcase, a_tie_plays_overtime);
  tcase_add_test(tcase, the_first_in_line_takes_an_open_seat);
  tcase_add_test(tcase, no_one_jumps_the_line);
  tcase_add_test(tcase, no_one_is_seated_in_the_intermission);
  tcase_add_test(tcase, no_one_wins_the_warmup);
  tcase_add_test(tcase, the_winner_stays);
  tcase_add_test(tcase, a_rematch_keeps_both_players);
  tcase_add_test(tcase, bots_get_ready);
  tcase_add_test(tcase, a_duel_has_no_powerups);
  tcase_add_test(tcase, another_gameplay_lets_everyone_play);
  tcase_add_test(tcase, teams_get_ready);
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
