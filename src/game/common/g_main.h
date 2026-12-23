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

#if defined(__G_LOCAL_H__)

extern GameInfo gameInfo;
extern GameLevel gameLevel;
extern GameMedia gameMedia;

/**
 * @brief The movement a level falls back to when neither `g_movement`, its
 * metadata nor its worldspawn choose one. A module's `g_types.h` MAY say otherwise.
 */
#if !defined(G_MOVEMENT_DEFAULT)
#define G_MOVEMENT_DEFAULT PM_MOVEMENT_QUETOO
#endif

/**
 * @brief How long the intermission runs before the level advances.
 */
#define INTERMISSION (10.0 * 1000)

char *G_FormatTime(uint32_t time);
PMoveParams G_MovementParams(void);
float G_LevelSetting(const Cvar *cvar, float requested, const char **source);
float G_LevelOption(const GameEntity *worldspawn, const Cvar *cvar, const char *key, float builtin, float *requested);
const Entity *G_MapListEntryValue(const char *key);
const char *G_LevelString(const char *key, const char **source);
float G_LevelGravity(void);
PMovement G_ResolveMovement(const char *name);
GamePlayId G_ResolveGamePlay(const char *name);

extern GameImport gi;

/**
 * @brief Console logging, in the shape `Com_Debug`, `Com_Warn` and `Com_Error`
 * take in the engine: a prefixed macro supplying `__func__`, which C gives a
 * function no way to learn for itself, over the real function behind it.
 * @details These live here rather than in `g_local.h` because that is per-module,
 * and a macro every common source uses should not be copied into each mod.
 */
#define G_Debug(...) gi.Debug(DEBUG_GAME, __func__, __VA_ARGS__)
#define G_Warn(...) gi.Warn(__func__, __VA_ARGS__)
#define G_Error(...) gi.Error(__func__, __VA_ARGS__)
extern GameExport ge;

extern Cvar *g_adminPassword;
#if G_PICKUPS
extern Cvar *g_ammoRespawnTime;
#endif
#if G_GAMEPLAY
extern Cvar *g_autoJoin;
#endif
#if G_PICKUPS
extern Cvar *g_balanceAdrenalineBoost;
extern Cvar *g_balanceAdrenalineRespawnTime;
extern Cvar *g_balanceArmorShardRespawn;
extern Cvar *g_balanceArmorJacketRespawn;
extern Cvar *g_balanceArmorCombatRespawn;
extern Cvar *g_balanceArmorBodyRespawn;
#endif
#if G_PICKUPS
extern Cvar *g_balanceHealthSmallRespawn;
extern Cvar *g_balanceHealthMediumRespawn;
extern Cvar *g_balanceHealthLargeRespawn;
extern Cvar *g_balanceHealthMegaRespawn;
#endif
#if G_PICKUPS
extern Cvar *g_balanceQuadDamageRespawnTime;
extern Cvar *g_balanceQuadDamageTime;
#endif
#if G_PICKUPS
extern Cvar *g_balanceInvisibilityRespawnTime;
extern Cvar *g_balanceInvisibilityTime;
extern Cvar *g_balanceInvulnerabilityRespawnTime;
extern Cvar *g_balanceInvulnerabilityTime;
#endif
extern Cvar *g_cheats;
#if G_GAMEPLAY
extern Cvar *g_fragLimit;
#endif
extern Cvar *g_friendlyFire;
#if G_GAMEPLAY
extern Cvar *g_gameplay;
#endif

// player movement parameters (hydrated into PMoveParams by G_MovementParams)
#if G_WALKING
extern Cvar *g_airAcceleration;
extern Cvar *g_airFriction;
extern Cvar *g_airSpeed;
extern Cvar *g_duckSpeed;
extern Cvar *g_duckStandSpeed;
extern Cvar *g_gravity;
extern Cvar *g_movement;
#endif
#if G_PICKUPS
extern Cvar *g_items;
#endif
GameItems G_ResolveItems(const char *name);
#if G_WALKING
extern Cvar *g_groundAcceleration;
extern Cvar *g_groundAccelerationSlick;
extern Cvar *g_groundFriction;
extern Cvar *g_groundFrictionSlick;
extern Cvar *g_groundSpeed;
extern Cvar *g_jumpSpeed;
extern Cvar *g_ladderAcceleration;
extern Cvar *g_ladderFriction;
extern Cvar *g_ladderSpeed;
#endif
extern Cvar *g_spectatorAcceleration;
extern Cvar *g_spectatorFriction;
#if G_WALKING
extern Cvar *g_spectatorSpeed;
extern Cvar *g_stopSpeed;
extern Cvar *g_waterAcceleration;
extern Cvar *g_waterFriction;
extern Cvar *g_waterJumpSpeed;
extern Cvar *g_waterSpeed;
#endif
#if G_GAMEPLAY
extern Cvar *g_deathCam;
extern Cvar *g_deathCamDistance;
extern Cvar *g_deathCamHeight;
extern Cvar *g_deathCamRise;
extern Cvar *g_deathCamTime;
extern Cvar *g_deathCamVelocity;
#endif
#if G_PICKUPS
extern Cvar *g_dropBackpacks;
extern Cvar *g_itemTimers;
#endif
extern Cvar *g_numTeams;
extern Cvar *g_motd;
extern Cvar *g_password;
#if G_GAMEPLAY
extern Cvar *g_spawnProtection;
#endif
extern Cvar *g_respawnDelay;
extern Cvar *g_forceRespawn;
#if G_WALKING
extern Cvar *g_fallDamage;
#endif
extern Cvar *g_selfDamage;
#if G_GAMEPLAY
extern Cvar *g_selfKnockback;
#endif
extern Cvar *g_showAttackerStats;
#if G_GAMEPLAY
extern Cvar *g_spawnFarthest;
#endif
extern Cvar *g_spectatorChat;
extern Cvar *g_timeLimit;
#if G_WEAPONS
extern Cvar *g_weaponRespawnTime;
extern Cvar *g_weaponStay;
#endif

extern Cvar *sv_maxClients;
extern Cvar *sv_maxEntities;
extern Cvar *sv_minClients;
extern Cvar *sv_hostname;
extern Cvar *sv_practice;
extern Cvar *dedicated;
extern Cvar *editor;

extern GameTeam gameTeamList[MAX_TEAMS];

void G_Init(void);
void G_Shutdown(void);
void G_ResetItems(void);
void G_ResetTeams(void);
void G_InitNumTeams(void);
void G_SetTeamNames(void);
void G_SetTeamState(void);
void G_ResetSpawnPoints(void);
void G_RunTimers(void);
void G_MuteClient(char *name, bool mute);
void G_SetClientMuted(GameClient *cl, bool mute);

GameExport *G_LoadGame(GameImport *import);

#endif
