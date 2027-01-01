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

#include "g_types.h"
#include "bg_pmove.h"
#include "bg_weather.h"

#if defined(__G_LOCAL_H__)

/**
 * @brief The contract every game module implements for the common sources.
 *
 * @details Common code calls these; each module defines them. This is
 * deliberately not a set of #if guards: a guard would put knowledge of every
 * module that will ever exist into shared code, whereas a module implementing a
 * named function keeps that knowledge where it belongs.
 *
 * Variation points that several optional features may each want a say in are
 * chainable hooks rather than named functions. Common holds the default
 * behaviour; a feature installs itself over the top in its own `_Init`, keeping
 * the value it displaced to call as `previous`. Composition then falls out: a
 * module with flags and techs gets both, one with only techs gets only that, and neither
 * feature has to know the other exists.
 *
 * Hooks MUST be installed from `G_Init`, once per module load. Installing from
 * anything per-level would grow the chain on every map restart. Chain order is
 * installation order, so the order of the `_Init` calls in a module's `G_Init`
 * is part of its behaviour.
 */

/**
 * @defgroup module-contract Module contract
 * @brief What every module defines for itself. A missing definition is a link error,
 * which is how a new module learns what it owes.
 * @{
 */

/**
 * @brief The module's own initialization, called once per module load from
 * `G_Init`, after the features common ships have installed themselves.
 * @details This is where a module installs the hooks for behaviour that is its
 * own rather than one of common's features. It exists because a mod Quetoo does
 * not ship can only add files to its own directory: it cannot add a call to
 * `G_Init`, and a guard named after it could never be committed here, so without
 * this seam its only way to install a hook would be to fork `g_main.c`.
 *
 * Every module MUST define it, even if the body is empty. A missing definition
 * is a link error, which is the right way to tell a new module what it owes.
 * Installing from here rather than from `G_Init` also means a module's hooks sit
 * at the head of every chain, so they may wrap a shipped feature.
 */
void G_Module_Init(void);

/**
 * @brief The module's own shutdown, called from `G_Shutdown` before the game's
 * memory tags are freed, so that a module may still touch what it allocated.
 * @details Every module MUST define it, even if the body is empty.
 *
 * This is for what a module allocated or opened, and **MUST NOT uninstall
 * hooks**. `G_Init` and `G_Shutdown` run on every server initialization, while a
 * hook installs exactly once per module image, behind a `static bool installed` -
 * so uninstalling here would tear a link out of a chain that the next `G_Init`
 * declines to rebuild. Chains are not unwound; they are built once and left.
 */
void G_Module_Shutdown(void);

/**
 * @}
 * @defgroup hooks-level Level
 * @brief Setting the level up, and resolving what a feature holds for it. Tails in
 * g_entity.c.
 * @{
 */

/**
 * @brief Resolves the settings a feature holds for the level ahead, after the
 * worldspawn has been read, and again whenever the game restarts.
 * @details Nothing to do by default. A feature decides here whether it is
 * enabled this level, and publishes any config strings the client needs.
 */
typedef void (*GameConfigureLevelHook)(void);

extern GameConfigureLevelHook G_ConfigureLevel;

/**
 * @brief The day that a level has though it names no time of day, and the bearing of the world's
 * north, by which the time of day places the sun. Tail in g_weather.c.
 * @details Replace it; it does not chain, because the world has one compass. The tail answers false:
 * the world is built to no compass, and a level that names no time keeps its map's sun where the map
 * aims it, and its sky as it is painted, while one that names a time turns the sun along the day's
 * path through where the map aims it. A module whose world is the real one, built to a compass, as
 * aces's is, fills the sun with its day, its time, its season, its rate, its latitude and its north,
 * which the level's keys and the server's cvars then override, and answers true: its levels have a
 * time of day though they name none, and the sun keeps to its compass, wherever a map aims it.
 * @return True if the world is built to a compass, and has a day of its own.
 */
typedef bool (*GameDefaultSunHook)(WeatherSun *sun);

extern GameDefaultSunHook G_DefaultSun;

/**
 * @brief Indexes the models and sounds the module needs for the level ahead.
 * @details The whole of the deathmatch media is the default; a feature indexes
 * its own on top, and keeps the indices itself rather than growing `gMedia`.
 */
typedef void (*GameInitMediaHook)(void);

extern GameInitMediaHook G_InitMedia;

/**
 * @brief The level is about to be spawned: `gLevel` is reset and named, the
 * previous level's entities are about to be freed, and nothing of the new one,
 * not even the worldspawn, exists yet. A feature that layers per-level
 * settings over cvars the worldspawn reads does so here.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameLevelWillSpawnHook)(void);

extern GameLevelWillSpawnHook G_LevelWillSpawn;

/**
 * @brief Initializes a freshly spawned entity by its class name. The default
 * knows the items, the weapons' projectiles and the built-in classes.
 * @details Chainable. A feature adding entities initializes the class names it
 * owns and defers to previous for the rest. An entity nobody claims is warned
 * about and freed by `G_SpawnEntity`. The editor spawns its inert placeholders
 * without consulting the chain.
 * @return True if the entity was initialized.
 */
typedef bool (*GameInitEntityHook)(GameEntity *ent);

extern GameInitEntityHook G_InitEntity;

/**
 * @}
 * @defgroup hooks-items Items
 * @brief Placing items in the world, and what becomes of them. Tails in g_item.c.
 * @{
 */

/**
 * @brief Decides whether the current gameplay withholds an item from the level
 * altogether.
 * @details Arena and instagib withhold everything by default. A feature whose
 * items are the point of the level, such as the flags, exempts its own.
 */
typedef bool (*GameInhibitItemHook)(const GameEntity *ent);

extern GameInhibitItemHook G_InhibitItem;

/**
 * @brief Fills in an item's behaviour - how it is picked up, and how it is
 * dropped - from its type.
 * @details The default answers for the deathmatch item types and errors on any
 * type it does not recognise, so a feature bringing its own item type MUST
 * install ahead of it and answer for that type rather than deferring.
 */
typedef void (*GameInitItemHook)(GameItem *it);

extern GameInitItemHook G_InitItem;

/**
 * @brief Disposes of a dropped item that has left the world - fallen into the
 * void, or been caught by a hurt trigger or an explosion.
 * @details A plain deathmatch module frees it. A module with flags returns them
 * to their base instead, and one with techs respawns them.
 */
typedef void (*GameResetDroppedItemHook)(GameEntity *ent);

extern GameResetDroppedItemHook G_ResetDroppedItem;

/**
 * @brief Places an item in the world for the start of a level, deciding whether
 * it can be seen and touched.
 * @details The whole of the deathmatch placement is the default, and a feature
 * that has more to say about its own items installs over the top. Anything it
 * changes after deferring to previous MUST be linked again, because previous links.
 */
typedef void (*GameResetItemHook)(GameEntity *ent);

extern GameResetItemHook G_ResetItem;

/**
 * @}
 * @defgroup hooks-inventory Inventory
 * @brief What a client carries: given at the spawn, parted from on death or
 * disconnect. Tails in g_item.c, and in g_client.c for the spawn.
 * @{
 */

/**
 * @brief Gives a client their starting inventory when they spawn.
 * @details The default is the machinegun with its ammo, or the item set's
 * equivalent. Chainable: a feature that adds to the loadout calls previous and
 * then gives; a mode with no weapons at all does not defer to previous. The
 * tail lives in g_client.c, beside the spawn.
 */
typedef void (*GameInitInventoryHook)(GameClient *cl);

extern GameInitInventoryHook G_InitInventory;

/**
 * @brief Resolves the item a client named to one they are carrying, or `NULL`
 * when the name means nothing here.
 * @details Deathmatch resolves the name against the item list. Features that
 * answer to a category rather than an item name, such as the "flag" a client
 * happens to be carrying, return that item outright.
 *
 * The chain resolves to an item rather than to another name because a name can
 * not say *which* item is meant: all four flags are called "Enemy Flag", so
 * handing a name back to the item list finds the first of them and not the one
 * being carried.
 */
typedef const GameItem *(*GameResolveInventoryItemHook)(GameClient *cl, const char *name);

extern GameResolveInventoryItemHook G_ResolveInventoryItem;

/**
 * @brief Tosses whatever the client is carrying that must not leave play with
 * them, when they change team or become a spectator.
 * @details The quad damage powerup is the default. Flags, techs and the grapple
 * each add their own, which is why this is a chain rather than a list of calls
 * in whichever command happens to need it.
 */
typedef void (*GameTossInventoryHook)(GameClient *cl);

extern GameTossInventoryHook G_TossInventory;

/**
 * @}
 * @defgroup hooks-combat Combat
 * @brief What an attack does. Tails in g_combat.c.
 * @{
 */

/**
 * @brief Scales the damage and the knockback an attack is about to impart, or
 * vetoes the attack outright. Runs once the target is known to take damage and
 * is not under respawn protection, before invulnerability, friendly fire and
 * self damage are resolved, so that a veto precedes every side effect of being
 * hit. Respawn protection runs first because it has no side effects of its own,
 * and a hook that ran ahead of it would fire its own for a hit that never lands.
 * @details The quad damage powerup is the default. A feature carrying its own
 * modifiers, such as the resist and strength techs, installs over the top;
 * because the modifiers multiply, where it calls previous decides only how the
 * integer truncation falls, and whether its own side effects precede a veto
 * further down the chain. A feature that forbids an attack entirely, one in
 * which players never hurt each other, say, returns false without calling
 * previous, and `G_Damage` does nothing at all: no pain, no blood, no knockback.
 * A link that calls previous MUST return false when previous does. `attacker`
 * is the world entity when the attack had none.
 * @return False to abort the attack.
 */
typedef bool (*GameModifyDamageHook)(GameEntity *target, GameEntity *attacker, int32_t *damage, int32_t *knockback);

extern GameModifyDamageHook G_ModifyDamage;

/**
 * @brief Resolves the part of the target an attack strikes, by where it lands and
 * from which way, and what it does there: a head that takes more of the damage,
 * say, or an aircraft's engine, which takes it in place of its pilot. `dmg` holds
 * the damage and the knockback the target is about to take, after every modifier,
 * friendly fire and self damage; the link sets what the target's health and
 * velocity take instead. The default strikes the target as a whole.
 * @details The link may change `damage`, `knockback`, `flags` and `mod`, all of which `G_Damage`
 * reads back: a feature whose part is struck by a means of its own may name it. The attacker and
 * target are not the link's to change. Chainable. A feature whose targets have parts finds the part with
 * `G_HitBox`, and acts on it. One that leaves the target whole defers to previous.
 */
typedef void (*GameLocateDamageHook)(GameDamage *dmg);

extern GameLocateDamageHook G_LocateDamage;

/**
 * @}
 * @defgroup hooks-movement Movement
 * @brief How a client moves. Tails in g_client.c.
 * @{
 */

/**
 * @brief Seeds the player move with the state it should start from, before the
 * client's command is applied.
 * @details The default hands the move the entity's own velocity. A feature that
 * takes the movement over, as the grapple does while pulling, sets the move type
 * and the velocity it wants and does not defer to previous.
 */
typedef void (*GamePrepareMoveHook)(GameClient *cl, PMove *pm);

extern GamePrepareMoveHook G_PrepareMove;

/**
 * @brief Sets the angles of the client's entity, which others see them by, once
 * the client has moved. The default turns a person to the yaw they face, tilts
 * them by a fraction of their pitch, and leans them into their movement. Tail in
 * g_client_view.c.
 * @details Chainable. A feature whose clients are not people, such as aircraft,
 * sets the angles otherwise and does not defer to previous.
 */
typedef void (*GameClientWorldAnglesHook)(GameClient *cl);

extern GameClientWorldAnglesHook G_ClientWorldAngles;

/**
 * @brief Sets the animation sequences of the client's entity, its torso's and its legs', towards the
 * end of each frame, once its ground entity and water level are resolved. The default runs, walks,
 * jumps, swims and crouches a person as they move. Tail in g_client_view.c.
 * @details A feature whose clients are not people on foot, such as pilots, sets its own sequences
 * and does not defer to the default.
 */
typedef void (*GameClientAnimationHook)(GameClient *cl);

extern GameClientAnimationHook G_ClientAnimation;

/**
 * @brief Decides whether `ent` clips a trace made on behalf of `mover`, after the
 * server has applied its own skip rules. There is no tail: the chain is `NULL`
 * until a feature installs a link, and the server does not call an empty one.
 * @details Chainable; a link whose previous is `NULL` treats it as true. A
 * feature that makes an entity solid to some movers and not others, such as a
 * one-way wall, returns false for the movers it lets through and defers to
 * previous otherwise. `mover` is `NULL` for a trace with no entity behind it.
 * An implementation MUST be pure: the server and the client both call it, from
 * `Sv_Trace` and `Cl_Trace`, and speculative traces such as the bots' lookahead
 * run it many times for a move that never happens.
 */
typedef bool (*GameClipEntityHook)(const GameEntity *mover, const GameEntity *ent);

extern GameClipEntityHook G_ClipEntity;

#if defined(G_HOOK)
/**
 * @brief Whether a client may use the grapple hook right now. The default says
 * yes whenever the movement they are running has a hook; a client refused here
 * has their hook detached.
 * @details Chainable. A mode that allows the hook only some of the time answers
 * for its cases and defers to previous.
 * @return True if the client may hook.
 */
typedef bool (*GameAllowHookHook)(const GameClient *cl);

extern GameAllowHookHook G_AllowHook;
#endif

/**
 * @}
 * @defgroup hooks-ai AI
 * @brief What a module asks of its bots, beyond the items that they collect. Tail in g_ai_state.c.
 * @{
 */

/**
 * @brief Gives the bot a task, such as to capture or defend a flag, which goes before the items
 * that it collects. The game asks each time that the bot's state machine runs.
 * @param task Receives the task. The bot's last task is still in `cl->ai->task` during the call.
 * @return True if the bot has a task. The tail gives none.
 * @details Chainable. A feature answers for the bots to which it gives a task, and defers to
 * previous for the others.
 */
typedef bool (*GameAiTaskHook)(const GameClient *cl, GameAiTask *task);

extern GameAiTaskHook G_Ai_Task;

/**
 * @brief Writes the bot's command for one pass of its think, as a player's would be written, before
 * it moves. The tail, in g_ai_main.c, runs the common goals: targeting, state, weaponry, acrobatics,
 * turning and moving, for a bot that walks.
 * @details Chainable. A module whose players do not walk, as aces' fly, writes its bots' commands
 * itself, and need not defer to previous.
 */
typedef void (*GameAiPrepareCommandHook)(GameClient *cl, PMoveCmd *cmd);

extern GameAiPrepareCommandHook G_Ai_PrepareCommand;

/**
 * @return The client slots that the AI players who top up the level's population leave free, for
 * bots that the module adds itself. The default reserves none.
 * @details Replaceable. A module whose bots join at moments of its own, as the crews of aces'
 * flights do as they take off, answers how many slots they need.
 */
typedef int32_t (*GameAiReservedClientsHook)(void);

extern GameAiReservedClientsHook G_Ai_ReservedClients;

/**
 * @}
 * @defgroup hooks-rules Rules
 * @brief The rules a module enforces, once per frame or once per level. Tails in
 * g_rules.c.
 * @{
 */

/**
 * @brief Applies whichever of a feature's own cvars have been modified, once
 * per server frame.
 * @return True if the change requires the level to restart.
 * @details A feature announces the change itself, so that the module enforcing
 * the rules does not have to know which cvars exist. Every implementation MUST
 * clear the `modified` flag of each cvar it consumes, or it will announce the
 * same change on every frame.
 */
typedef bool (*GameCheckCvarsHook)(void);

extern GameCheckCvarsHook G_CheckCvars;

/**
 * @brief Decides whether the level has been won, once per server frame.
 * @details A single owner: frag limit and capture limit are answers to the same
 * question, not additions to each other, so a module that plays for captures
 * replaces this rather than chaining onto it. Announce the reason before
 * returning true; the caller only ends the level.
 */
typedef bool (*GameCheckWinnerHook)(void);

extern GameCheckWinnerHook G_CheckWinner;

/**
 * @brief Adjusts the clock that the time limit is held against, and that the HUD shows, once per
 * server frame.
 * @param time The time played, in milliseconds: by default, the level's.
 * @param limit The time limit, in milliseconds, or 0 for none: by default, the level's.
 * @details Chainable; call previous, then adjust. A feature whose match starts after the level does
 * counts from there, and one that plays overtime extends the limit.
 */
typedef void (*GameLevelClockHook)(uint32_t *time, uint32_t *limit);

extern GameLevelClockHook G_LevelClock;

/**
 * @return True if the gameplay starts from a warmup, in which everyone plays with every weapon and
 * nothing counts until all the players are `ready`. By default the match starts with the level.
 * @details Chainable; answer true, or call previous. `G_IsWarmup` tells whether the match has started,
 * and `G_Warmup_Begin` ends it, for another warmup.
 */
typedef bool (*GameHasWarmupHook)(void);

extern GameHasWarmupHook G_HasWarmup;

/**
 * @brief Whether the level may advance now that the intermission has run its
 * course. The default says yes.
 * @details Chainable. A feature that holds the level for a vote answers false
 * until the vote is in, then defers to previous.
 * @return True to advance to the next map.
 */
typedef bool (*GameAllowNextMapHook)(void);

extern GameAllowNextMapHook G_AllowNextMap;

/**
 * @brief Validates a vote a client is calling, writing the argument in the
 * form the vote will be applied and announced with. The default knows the
 * votes in `bg_vote.h`.
 * @details Chainable. A feature with votes of its own validates the types it
 * owns and defers to previous for the rest.
 * @return True if the vote may be called.
 */
typedef bool (*GamePrepareVoteHook)(const GameClient *cl, const char *type, const char *arg, char *canonical, size_t size);

extern GamePrepareVoteHook G_PrepareVote;

/**
 * @brief Applies a vote that passed. The default applies the votes in
 * `bg_vote.h`.
 * @details Chainable. A feature applies the types it owns and defers to
 * previous for the rest.
 * @return True if the vote was applied.
 */
typedef bool (*GameApplyVoteHook)(const char *type, const char *arg);

extern GameApplyVoteHook G_ApplyVote;

/**
 * @brief Names the gameplay the server is running, for its info strings.
 * @param name The buffer to format into, holding the gameplay name.
 * @param size The size of that buffer.
 * @details Chainable so that a feature can qualify what it was handed, but a
 * feature that renames the gameplay outright does not defer to previous.
 */
typedef void (*GameFormatGameNameHook)(char *name, size_t size);

extern GameFormatGameNameHook G_FormatGameName;

/**
 * @brief Formats one team's entry in `CS_TEAM_STATE`, which the HUD shows beside the clock.
 * @param team The team.
 * @param state The buffer to format into, empty.
 * @param size The size of that buffer.
 * @details The entry MUST start with the team's score, because the client finds a team's entry
 * by its place. A feature MAY append its own state after a ':'. A feature that scores teams by other means replaces this, and does not defer to previous.
 */
typedef void (*GameFormatTeamStateHook)(const GameTeam *team, char *state, size_t size);

extern GameFormatTeamStateHook G_FormatTeamState;

/**
 * @}
 * @defgroup hooks-clients Clients
 * @brief A client's life on the server, from connection to disconnection. Tails
 * in g_client.c.
 *
 * Most of these are notifications: the module is told what happened and MUST
 * NOT try to change it. Their names say so - `ClientDidBegin` - where a hook
 * the module decides is named for the decision - `PrepareSpawn`.
 * @{
 */

/**
 * @brief Where and how a client is about to spawn.
 */
typedef struct {
  /**
   * @brief The spawn origin and view angles, from the selected spawn point. The
   * origin is the floor, as a spawn point's is; `PM_STEP_HEIGHT` is added once
   * the chain has run.
   */
  Vec3 origin, angles;

  /**
   * @brief The clip mask the client's entity moves with.
   */
  int32_t clipMask;

  /**
   * @brief Whether whatever occupies the spawn is telefragged.
   */
  bool killBox;
} GameClientSpawn;

/**
 * @brief Adjusts where and how a client spawns, after the spawn point has been
 * selected and before the entity is placed. The default changes nothing.
 * @details Chainable. A feature that spawns players somewhere of its own, or
 * lets them pass through each other, edits `spawn` and calls previous.
 */
typedef void (*GamePrepareSpawnHook)(GameClient *cl, GameClientSpawn *spawn);

extern GamePrepareSpawnHook G_PrepareSpawn;

/**
 * @brief Shows a client arriving, as they spawn into play: by default, the teleport's flash and its
 * sound where they appear.
 * @details Replaceable. A feature whose players arrive otherwise, as aircraft that are simply
 * there, on their field or in the air, shows it its own way, or not at all.
 */
typedef void (*GameClientSpawnEffectHook)(GameClient *cl);

extern GameClientSpawnEffectHook G_ClientSpawnEffect;

/**
 * @brief Shows the pain of a client who took damage this frame: by default, a pain sound by their
 * health, at most one each 700 ms.
 * @details Replaceable. A feature whose players are hurt otherwise, as pilots whose aircraft are
 * damaged, shows it its own way, or not at all. A module whose media leave the pain sounds unset
 * replaces it, because an unset sound is index 0, the first sound that the level registered.
 */
typedef void (*GameClientPainEffectHook)(GameClient *cl);

extern GameClientPainEffectHook G_ClientPainEffect;

/**
 * @brief The client is about to enter the game: nothing of their entity exists yet.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientWillBeginHook)(GameClient *cl);

extern GameClientWillBeginHook G_ClientWillBegin;

/**
 * @brief The client has entered the game: their entity exists and is placed.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientDidBeginHook)(GameClient *cl);

extern GameClientDidBeginHook G_ClientDidBegin;

/**
 * @brief The client was killed: the obituary is not printed yet, and their inventory is still
 * intact, so a feature may still read what they carried.
 * @param attacker The entity that killed the client, which MAY be the client's own entity.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientWillDieHook)(GameClient *cl, GameEntity *attacker, uint32_t mod);

extern GameClientWillDieHook G_ClientWillDie;

/**
 * @brief The client's user info is about to be applied: `cl->persistent` still
 * holds what it held, and `userInfo` what they sent, unvalidated.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientWillChangeUserInfoHook)(GameClient *cl, const char *userInfo);

extern GameClientWillChangeUserInfoHook G_ClientWillChangeUserInfo;

/**
 * @brief The client's user info was applied: name, skin, colors and the rest
 * are current on `cl->persistent`.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientDidChangeUserInfoHook)(GameClient *cl);

extern GameClientDidChangeUserInfoHook G_ClientDidChangeUserInfo;

/**
 * @brief The client is about to leave: their inventory is still intact, and so
 * is their entity if they ever began, so a feature may still read them.
 * `cl->entity` is `NULL` for a client that connected and left without spawning.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientWillDisconnectHook)(GameClient *cl);

extern GameClientWillDisconnectHook G_ClientWillDisconnect;

/**
 * @brief The client has left: their entity is freed and their slot is about to
 * be forgotten.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientDidDisconnectHook)(GameClient *cl);

extern GameClientDidDisconnectHook G_ClientDidDisconnect;

/**
 * @brief A movement command has arrived and the buttons are latched, before
 * the client moves or fires. Not called during the intermission, when commands
 * are ignored.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientWillThinkHook)(GameClient *cl, const PMoveCmd *cmd);

extern GameClientWillThinkHook G_ClientWillThink;

/**
 * @brief The client's entity has moved for this command and is linked, before
 * weapons are handled. Not called for a client chasing another.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientDidMoveHook)(GameClient *cl, const PMoveCmd *cmd);

extern GameClientDidMoveHook G_ClientDidMove;

/**
 * @brief The client has died and leaves their body: by default a corpse, or giblets if
 * they were overkilled, which their view follows while their own entity is hidden, and
 * a death camera that watches it after certain deaths. `velocity` is what they died
 * with.
 * @details Replaceable. A module whose dead are not left as a body replaces it and
 * does not call previous: the client is dead, takes no damage, and respawns as ever,
 * but their entity stays as it is, and their view with it.
 */
typedef void (*GameClientLeaveBodyHook)(GameClient *cl, uint32_t mod, const Vec3 velocity);

extern GameClientLeaveBodyHook G_ClientLeaveBody;

/**
 * @return The entity credited with the client's death, which the obituary names and
 * `G_ClientScoreKill` scores: by default the attacker that dealt the killing blow.
 * @details Replaceable. A module that credits a death otherwise, as to whoever did the
 * victim the most harm, replaces it.
 */
typedef GameEntity *(*GameClientKillerHook)(GameClient *cl, GameEntity *attacker, uint32_t mod);

extern GameClientKillerHook G_ClientKiller;

/**
 * @brief Writes the obituary of the client's death, which `attacker`, as `G_ClientKiller` credits it,
 * is credited with, by `mod`, and which everyone is told: by default a frag's by its weapon, with a
 * teamkill marked, and a death by the client's own hand or the world's by its means.
 * @param obituary The buffer to format into, empty.
 * @param size The size of that buffer.
 * @details Chainable. A feature that has its own words for a death writes them, and defers to
 * previous for the rest.
 */
typedef void (*GameFormatObituaryHook)(const GameClient *cl, const GameEntity *attacker, uint32_t mod, char *obituary, size_t size);

extern GameFormatObituaryHook G_FormatObituary;

/**
 * @return The name of the weapon, or the cause, that the means of death is, as the stats service keeps it.
 * @details Chainable. A feature names its own means of death, and defers to previous for the rest.
 */
typedef const char *(*GameWeaponNameHook)(uint32_t mod);

extern GameWeaponNameHook G_WeaponName;

/**
 * @brief Scores the client's death, which `attacker`, as `G_ClientKiller` credits it, is
 * credited with: by default a frag and a point to them, and their team, or from them for a
 * teammate; or from the client and their team for a suicide.
 * @details Replaceable. A module that scores otherwise, as with assists, replaces it.
 */
typedef void (*GameClientScoreKillHook)(GameClient *cl, GameEntity *attacker, uint32_t mod);

extern GameClientScoreKillHook G_ClientScoreKill;

/**
 * @return True if the client joins a team without choosing one, as they begin, as the
 * level changes and when they `join`: by default a bot always does, and a player when
 * `g_autoJoin` is set.
 * @details Replaceable. A module whose players must choose their team answers false
 * for them.
 */
typedef bool (*GameAutoJoinHook)(const GameClient *cl);

extern GameAutoJoinHook G_AutoJoin;

/**
 * @brief Decides whether a client may play now, in a gameplay without teams: as they begin, as the
 * game restarts, and when they `join`. By default there is room for everyone.
 * @details Chainable. A feature with a limited number of players answers false for those it has no
 * room for, who spectate, and lets them in itself when it does. A link that calls previous MUST
 * return false when previous does.
 * @return True if the client plays, false if they spectate.
 */
typedef bool (*GameClientRequestJoinHook)(GameClient *cl);

extern GameClientRequestJoinHook G_ClientRequestJoin;

/**
 * @return True if the client's coming and going are announced to everyone, as "connected" and
 * "disconnected": by default every client's are.
 * @details Replaceable. A module whose games are the player's own, with bots that its level brings
 * and sends home as it plays, has nothing to announce, and answers false for them.
 */
typedef bool (*GameClientAnnouncedHook)(const GameClient *cl);

extern GameClientAnnouncedHook G_ClientAnnounced;

/**
 * @brief A client in the game asked for another team, by their `team` user info,
 * which `G_RequestedTeam` resolves: by default they join it and respawn on it, at
 * once. A connecting client is answered as they begin, by `G_AutoJoin`.
 * @details Replaceable. A module that joins a client to their team at another moment,
 * as when they next spawn, replaces it and does not call previous.
 */
typedef void (*GameClientRequestTeamHook)(GameClient *cl);

extern GameClientRequestTeamHook G_ClientRequestTeam;

/**
 * @brief Writes the skin the client is published as, in their client info and their
 * corpses', which everyone draws them by: by default the one their user info asks for,
 * and on a team its model's default skin. Called as their user info changes.
 * @details Replaceable. A module whose players' models are what the server gives them,
 * rather than what they ask for, replaces it, and publishes it again as that changes.
 */
typedef void (*GameClientSkinHook)(const GameClient *cl, const char *userInfo, char *skin, size_t size);

extern GameClientSkinHook G_ClientSkin;

/**
 * @brief Writes the module's own fields of the client's info, which follow the common ones in their
 * client info and in their corpses', each led by a backslash: `\field`. Called as their user info
 * changes, once it is validated. A field that changes claims their corpses a new slot, as a new skin
 * does, so that a corpse keeps what it was.
 * @details Replaceable. The tail writes none.
 */
typedef void (*GameClientInfoHook)(const GameClient *cl, const char *userInfo, char *info, size_t size);

extern GameClientInfoHook G_ClientInfo;

/**
 * @brief Handles a command the client sent, ahead of the built-in commands.
 * @details Chainable. A feature that adds commands answers true for the ones it
 * owns and defers to previous for the rest; one that overrides a built-in
 * command answers true for that name and the built-in never sees it. The tail
 * handles nothing, so an unclaimed command falls through to the built-in table
 * and, failing that, to chat. While the level is ending the built-in table
 * ignores everything but chat; `gameLevel.intermission.time` says so. `cmd` is
 * `gi.Argv(0)`;
 * an implementation MUST NOT call `gi.TokenizeString`, which would replace it
 * under the built-in table that runs next.
 * @return True if the command was handled.
 */
typedef bool (*GameHandleClientCommandHook)(GameClient *cl, const char *cmd);

extern GameHandleClientCommandHook G_HandleClientCommand;

/**
 * @brief The client is about to say `text`: their message after variable
 * expansion, without their name, in a buffer of `size` that is theirs to edit.
 * A feature that muzzles returns false, and nothing is delivered or reported;
 * one that filters rewrites `text` in place. Empty, flooding and muted messages
 * never get this far.
 * @details Chainable. A link that calls previous MUST return false when previous
 * does. The tail says yes.
 * @return True to deliver the message.
 */
typedef bool (*GameClientWillChatHook)(GameClient *cl, char *text, size_t size, bool team);

extern GameClientWillChatHook G_ClientWillChat;

/**
 * @brief The client said something, and it was delivered. `text` is the line as
 * the other clients saw it: the name, its color escapes and a trailing newline,
 * in a buffer that lives only for this call; a feature that keeps it copies it.
 * A muted, empty or flood-limited message is not delivered and not reported.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientDidChatHook)(GameClient *cl, const char *text, bool team);

extern GameClientDidChatHook G_ClientDidChat;

/**
 * @brief Writes a client's stats for this frame, after the built-in ones. A
 * feature that shows something on the HUD writes its stat here, into the slots
 * its module's `g_types.h` numbers. A spectator chasing another client inherits
 * that client's stats wholesale and does not run the chain.
 * @details Chainable; call previous, then write.
 */
typedef void (*GameWriteStatsHook)(GameClient *cl);

extern GameWriteStatsHook G_WriteStats;

/**
 * @brief Writes the stats of a client's items, first of the built-in ones: the armour they wear and
 * the harm it took, the pickup message, and their powerups' seconds. Tail in g_client_stats.c.
 * @details Replaceable. A game whose players hold no items writes none, and numbers their stats in
 * its `g_types.h` as one slot of its own, which then reads 0, as none, to the HUD that names them.
 */
typedef void (*GameWriteItemStatsHook)(GameClient *cl);

extern GameWriteItemStatsHook G_WriteItemStats;

/**
 * @brief Writes a client's scoreboard entry, after the built-in fields. A
 * feature with its own columns fills the fields its module's `GameScore`
 * carries.
 * @details Chainable; call previous, then write.
 */
typedef void (*GameWriteScoreHook)(const GameClient *cl, GameScore *s);

extern GameWriteScoreHook G_WriteScore;

/**
 * @brief Writes a team's aggregate scoreboard entry, after the built-in fields, as `G_WriteScore`
 * does a client's.
 * @details Chainable; call previous, then write.
 */
typedef void (*GameWriteTeamScoreHook)(const GameTeam *team, GameScore *s);

extern GameWriteTeamScoreHook G_WriteTeamScore;

/**
 * @brief The client's score and match stats are about to be cleared, as a level loads, as the match is
 * restarted, or as they leave play to spectate: a feature that keeps them takes them now.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientWillResetStatsHook)(GameClient *cl);

extern GameClientWillResetStatsHook G_ClientWillResetStats;

/**
 * @brief The client's match stats have been cleared: a feature clears the counts of its own that
 * its module's `GamePersistent` carries.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameClientDidResetStatsHook)(GameClient *cl);

extern GameClientDidResetStatsHook G_ClientDidResetStats;

/**
 * @}
 * @defgroup hooks-frame Frame
 * @brief The server frame. Tail in g_client_view.c.
 * @{
 */

/**
 * @brief The frame is about to run: the level's time has advanced, and nothing
 * has thought yet.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameFrameWillBeginHook)(void);

extern GameFrameWillBeginHook G_FrameWillBegin;

/**
 * @brief The frame is complete: every entity has run, the rules are checked and
 * every client's player state is built.
 * @details Notification; the tail does nothing.
 */
typedef void (*GameFrameDidEndHook)(void);

extern GameFrameDidEndHook G_FrameDidEnd;

/**
 * @}
 */
#endif
