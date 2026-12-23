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

#include <Objectively/List.h>

#include "g_local.h"

GameImport gi;
GameExport ge;

GameInfo gameInfo;
GameLevel gameLevel;
GameMedia gameMedia;

Cvar *g_adminPassword;
#if G_PICKUPS
Cvar *g_ammoRespawnTime;
#endif
#if G_GAMEPLAY
Cvar *g_autoJoin;
#endif
#if G_PICKUPS
Cvar *g_balanceAdrenalineBoost;
Cvar *g_balanceAdrenalineRespawnTime;
Cvar *g_balanceArmorShardRespawn;
Cvar *g_balanceArmorJacketRespawn;
Cvar *g_balanceArmorCombatRespawn;
Cvar *g_balanceArmorBodyRespawn;
#endif
#if G_WEAPONS
Cvar *g_balanceBfgDamage;
Cvar *g_balanceBfgKnockback;
Cvar *g_balanceBfgPrefire;
Cvar *g_balanceBfgRadius;
Cvar *g_balanceBfgRefire;
Cvar *g_balanceBfgSpeed;
Cvar *g_balanceBlasterDamage;
Cvar *g_balanceBlasterKnockback;
Cvar *g_balanceBlasterRefire;
Cvar *g_balanceBlasterSpeed;
Cvar *g_balanceHandgrenadeRefire;
#endif
#if G_PICKUPS
Cvar *g_balanceHealthSmallRespawn;
Cvar *g_balanceHealthMediumRespawn;
Cvar *g_balanceHealthLargeRespawn;
Cvar *g_balanceHealthMegaRespawn;
#endif
#if G_WEAPONS
Cvar *g_balanceHyperblasterClimbDamage;
Cvar *g_balanceHyperblasterClimbKnockback;
Cvar *g_balanceHyperblasterDamage;
Cvar *g_balanceHyperblasterKnockback;
Cvar *g_balanceHyperblasterRefire;
Cvar *g_balanceHyperblasterSpeed;
Cvar *g_balanceLightningDamage;
Cvar *g_balanceLightningKnockback;
Cvar *g_balanceLightningLength;
Cvar *g_balanceLightningRefire;
Cvar *g_balanceMachinegunDamage;
Cvar *g_balanceMachinegunKnockback;
Cvar *g_balanceMachinegunRefire;
Cvar *g_balanceMachinegunSpreadX;
Cvar *g_balanceMachinegunSpreadY;
Cvar *g_balanceGrenadeLauncherDamage;
Cvar *g_balanceGrenadeLauncherKnockback;
Cvar *g_balanceGrenadeLauncherRadius;
Cvar *g_balanceGrenadeLauncherRefire;
Cvar *g_balanceGrenadeLauncherSpeed;
Cvar *g_balanceGrenadeLauncherTimer;
#endif
#if G_PICKUPS
Cvar *g_balanceQuadDamageRespawnTime;
Cvar *g_balanceQuadDamageTime;
#endif
#if G_WEAPONS
Cvar *g_balanceQuakeShotgunDamage;
Cvar *g_balanceQuakeShotgunKnockback;
Cvar *g_balanceQuakeShotgunPellets;
Cvar *g_balanceQuakeShotgunRefire;
Cvar *g_balanceQuakeShotgunSpreadX;
Cvar *g_balanceQuakeShotgunSpreadY;
Cvar *g_balanceQuakeSuperShotgunDamage;
Cvar *g_balanceQuakeSuperShotgunKnockback;
Cvar *g_balanceQuakeSuperShotgunPellets;
Cvar *g_balanceQuakeSuperShotgunRefire;
Cvar *g_balanceQuakeSuperShotgunSpreadX;
Cvar *g_balanceQuakeSuperShotgunSpreadY;
Cvar *g_balanceQuakeNailgunDamage;
Cvar *g_balanceQuakeNailgunKnockback;
Cvar *g_balanceQuakeNailgunRefire;
Cvar *g_balanceQuakeNailgunSpeed;
Cvar *g_balanceQuakeSuperNailgunDamage;
Cvar *g_balanceQuakeSuperNailgunKnockback;
Cvar *g_balanceQuakeSuperNailgunRefire;
Cvar *g_balanceQuakeSuperNailgunSpeed;
Cvar *g_balanceQuakeGrenadeLauncherDamage;
Cvar *g_balanceQuakeGrenadeLauncherKnockback;
Cvar *g_balanceQuakeGrenadeLauncherRadius;
Cvar *g_balanceQuakeGrenadeLauncherRefire;
Cvar *g_balanceQuakeGrenadeLauncherSpeed;
Cvar *g_balanceQuakeGrenadeLauncherTimer;
Cvar *g_balanceQuakeRocketLauncherDamage;
Cvar *g_balanceQuakeRocketLauncherKnockback;
Cvar *g_balanceQuakeRocketLauncherRadius;
Cvar *g_balanceQuakeRocketLauncherRefire;
Cvar *g_balanceQuakeRocketLauncherSpeed;
Cvar *g_balanceQuakeThunderboltDamage;
Cvar *g_balanceQuakeThunderboltKnockback;
Cvar *g_balanceQuakeThunderboltLength;
Cvar *g_balanceQuakeThunderboltRefire;
Cvar *g_balanceQuake2BlasterDamage;
Cvar *g_balanceQuake2BlasterKnockback;
Cvar *g_balanceQuake2BlasterRefire;
Cvar *g_balanceQuake2BlasterSpeed;
Cvar *g_balanceQuake2ShotgunDamage;
Cvar *g_balanceQuake2ShotgunKnockback;
Cvar *g_balanceQuake2ShotgunPellets;
Cvar *g_balanceQuake2ShotgunRefire;
Cvar *g_balanceQuake2ShotgunSpreadX;
Cvar *g_balanceQuake2ShotgunSpreadY;
Cvar *g_balanceQuake2SuperShotgunDamage;
Cvar *g_balanceQuake2SuperShotgunKnockback;
Cvar *g_balanceQuake2SuperShotgunPellets;
Cvar *g_balanceQuake2SuperShotgunRefire;
Cvar *g_balanceQuake2SuperShotgunSpreadX;
Cvar *g_balanceQuake2SuperShotgunSpreadY;
Cvar *g_balanceQuake2MachinegunDamage;
Cvar *g_balanceQuake2MachinegunKnockback;
Cvar *g_balanceQuake2MachinegunRefire;
Cvar *g_balanceQuake2MachinegunSpreadX;
Cvar *g_balanceQuake2MachinegunSpreadY;
Cvar *g_balanceQuake2ChaingunDamage;
Cvar *g_balanceQuake2ChaingunKnockback;
Cvar *g_balanceQuake2ChaingunRefire;
Cvar *g_balanceQuake2ChaingunSpreadX;
Cvar *g_balanceQuake2ChaingunSpreadY;
Cvar *g_balanceQuake2HandgrenadeDamage;
Cvar *g_balanceQuake2HandgrenadeKnockback;
Cvar *g_balanceQuake2HandgrenadeRadius;
Cvar *g_balanceQuake2HandgrenadeRefire;
Cvar *g_balanceQuake2GrenadeLauncherDamage;
Cvar *g_balanceQuake2GrenadeLauncherKnockback;
Cvar *g_balanceQuake2GrenadeLauncherRadius;
Cvar *g_balanceQuake2GrenadeLauncherRefire;
Cvar *g_balanceQuake2GrenadeLauncherSpeed;
Cvar *g_balanceQuake2GrenadeLauncherTimer;
Cvar *g_balanceQuake2RocketLauncherDamage;
Cvar *g_balanceQuake2RocketLauncherKnockback;
Cvar *g_balanceQuake2RocketLauncherRadius;
Cvar *g_balanceQuake2RocketLauncherRefire;
Cvar *g_balanceQuake2RocketLauncherSpeed;
Cvar *g_balanceQuake2HyperblasterDamage;
Cvar *g_balanceQuake2HyperblasterKnockback;
Cvar *g_balanceQuake2HyperblasterRefire;
Cvar *g_balanceQuake2HyperblasterSpeed;
Cvar *g_balanceQuake2RailgunDamage;
Cvar *g_balanceQuake2RailgunKnockback;
Cvar *g_balanceQuake2RailgunRefire;
#endif
#if G_PICKUPS
Cvar *g_balanceInvisibilityRespawnTime;
Cvar *g_balanceInvisibilityTime;
Cvar *g_balanceInvulnerabilityRespawnTime;
Cvar *g_balanceInvulnerabilityTime;
#endif
#if G_WEAPONS
Cvar *g_balanceRailgunDamage;
Cvar *g_balanceRailgunKnockback;
Cvar *g_balanceRailgunRefire;
Cvar *g_balanceRocketLauncherDamage;
Cvar *g_balanceRocketLauncherKnockback;
Cvar *g_balanceRocketLauncherRadius;
Cvar *g_balanceRocketLauncherRefire;
Cvar *g_balanceRocketLauncherSpeed;
Cvar *g_balanceShotgunDamage;
Cvar *g_balanceShotgunKnockback;
Cvar *g_balanceShotgunPellets;
Cvar *g_balanceShotgunRefire;
Cvar *g_balanceShotgunSpreadX;
Cvar *g_balanceShotgunSpreadY;
Cvar *g_balanceSuperShotgunDamage;
Cvar *g_balanceSuperShotgunKnockback;
Cvar *g_balanceSuperShotgunPellets;
Cvar *g_balanceSuperShotgunRefire;
Cvar *g_balanceSuperShotgunSpreadX;
Cvar *g_balanceSuperShotgunSpreadY;
#endif
Cvar *g_cheats;
#if G_GAMEPLAY
Cvar *g_fragLimit;
#endif
Cvar *g_friendlyFire;
#if G_GAMEPLAY
Cvar *g_gameplay;
#endif
#if G_WALKING
Cvar *g_movement;
#endif
#if G_PICKUPS
Cvar *g_items;
#endif

// player movement parameters (hydrated into PMoveParams by G_MovementParams)
#if G_WALKING
Cvar *g_airAcceleration;
Cvar *g_airFriction;
Cvar *g_airSpeed;
Cvar *g_duckSpeed;
Cvar *g_duckStandSpeed;
Cvar *g_gravity;
Cvar *g_groundAcceleration;
Cvar *g_groundAccelerationSlick;
Cvar *g_groundFriction;
Cvar *g_groundFrictionSlick;
Cvar *g_groundSpeed;
Cvar *g_jumpSpeed;
Cvar *g_ladderAcceleration;
Cvar *g_ladderFriction;
Cvar *g_ladderSpeed;
#endif
Cvar *g_spectatorAcceleration;
Cvar *g_spectatorFriction;
#if G_WALKING
Cvar *g_spectatorSpeed;
Cvar *g_stopSpeed;
Cvar *g_waterAcceleration;
Cvar *g_waterFriction;
Cvar *g_waterJumpSpeed;
Cvar *g_waterSpeed;
#endif
#if G_GAMEPLAY
Cvar *g_deathCam;
Cvar *g_deathCamDistance;
Cvar *g_deathCamHeight;
Cvar *g_deathCamRise;
Cvar *g_deathCamTime;
Cvar *g_deathCamVelocity;
#endif
#if G_PICKUPS
Cvar *g_dropBackpacks;
Cvar *g_itemTimers;
#endif
Cvar *g_motd;
Cvar *g_numTeams;
Cvar *g_password;
#if G_WEAPONS
Cvar *g_playerProjectile;
#endif
#if G_GAMEPLAY
Cvar *g_spawnProtection;
#endif
Cvar *g_respawnDelay;
Cvar *g_forceRespawn;
#if G_WALKING
Cvar *g_fallDamage;
#endif
Cvar *g_selfDamage;
#if G_GAMEPLAY
Cvar *g_selfKnockback;
#endif
Cvar *g_showAttackerStats;
#if G_GAMEPLAY
Cvar *g_spawnFarthest;
#endif
Cvar *g_spectatorChat;
Cvar *g_timeLimit;
#if G_WEAPONS
Cvar *g_weaponRespawnTime;
Cvar *g_weaponStay;
#endif

Cvar *sv_minClients;
Cvar *sv_maxClients;
Cvar *sv_maxEntities;
Cvar *sv_hostname;
Cvar *sv_practice;
Cvar *dedicated;
Cvar *editor;

GameTeam gameTeamList[MAX_TEAMS] = {
  [TEAM_RED] = {
    .id = TEAM_RED,
    .name = "Red",
#if defined(G_CTF)
    .flag = "item_flag_team1",
#endif
    .spawn = "info_player_team1",
    .shirt = { .r = 1.f, .g = 0.f, .b = 0.f, .a = 1.f },
    .pants = { .r = 1.f, .g = 0.f, .b = 0.f, .a = 1.f },
    .helmet = { .r = 1.f, .g = 0.f, .b = 0.f, .a = 1.f },
    .color = TEAM_COLOR_RED,
#if defined(G_CTF)
    .effect = EF_CTF_RED,
#endif
  },
  [TEAM_BLUE] = {
    .id = TEAM_BLUE,
    .name = "Blue",
#if defined(G_CTF)
    .flag = "item_flag_team2",
#endif
    .spawn = "info_player_team2",
    .shirt = { .r = 0.f, .g = 0.f, .b = 1.f, .a = 1.f },
    .pants = { .r = 0.f, .g = 0.f, .b = 1.f, .a = 1.f },
    .helmet = { .r = 0.f, .g = 0.f, .b = 1.f, .a = 1.f },
    .color = TEAM_COLOR_BLUE,
#if defined(G_CTF)
    .effect = EF_CTF_BLUE,
#endif
  },
  [TEAM_YELLOW] = {
    .id = TEAM_YELLOW,
    .name = "Yellow",
#if defined(G_CTF)
    .flag = "item_flag_team3",
#endif
    .spawn = "info_player_team3",
    .shirt = { .r = 1.f, .g = 1.f, .b = 0.f, .a = 1.f },
    .pants = { .r = 1.f, .g = 1.f, .b = 0.f, .a = 1.f },
    .helmet = { .r = 1.f, .g = 1.f, .b = 0.f, .a = 1.f },
    .color = TEAM_COLOR_YELLOW,
#if defined(G_CTF)
    .effect = EF_CTF_YELLOW,
#endif
  },
  [TEAM_GREEN] = {
    .id = TEAM_GREEN,
    .name = "Green",
#if defined(G_CTF)
    .flag = "item_flag_team4",
#endif
    .spawn = "info_player_team4",
    .shirt = { .r = 0.f, .g = 1.f, .b = 0.f, .a = 1.f },
    .pants = { .r = 0.f, .g = 1.f, .b = 0.f, .a = 1.f },
    .helmet = { .r = 0.f, .g = 1.f, .b = 0.f, .a = 1.f },
    .color = TEAM_COLOR_GREEN,
#if defined(G_CTF)
    .effect = EF_CTF_GREEN,
#endif
  },
};

/**
 * @brief Resets team runtime state and updates the configstring.
 */
void G_ResetTeams(void) {

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    GameTeam *team = &gameTeamList[i];
    team->frags = 0;
    team->spawnPoints = (GameSpawnPoints) { 0 };
#if defined(G_CTF)
    team->captures = 0;
    team->flagEntity = NULL;
#endif
  }

  G_SetTeamNames();
}

/**
 * @brief Send the names of the teams to the clients.
 */
void G_SetTeamNames(void) {
  char teamInfo[MAX_STRING_CHARS] = { '\0' };

  for (int32_t i = 0; i < MAX_TEAMS; i++) {

    if (i != TEAM_RED) {
      Str_Append(teamInfo, "\\", sizeof(teamInfo));
    }

    Str_Append(teamInfo, va("%d", gameTeamList[i].id), sizeof(teamInfo));
    Str_Append(teamInfo, "\\", sizeof(teamInfo));
    Str_Append(teamInfo, gameTeamList[i].name, sizeof(teamInfo));
    Str_Append(teamInfo, "\\", sizeof(teamInfo));
    Str_Append(teamInfo, va("%d", gameTeamList[i].color), sizeof(teamInfo));
    Str_Append(teamInfo, "\\", sizeof(teamInfo));
    Str_Append(teamInfo, Color_Unparse(gameTeamList[i].shirt), sizeof(teamInfo));
  }

  gi.SetConfigString(CS_TEAM_INFO, teamInfo);
}

/**
 * @brief Tells every client each team's score. The server sends the string only when it
 * changes, so this costs nothing while the scores stay the same.
 */
void G_SetTeamState(void) {
  char teamState[MAX_STRING_CHARS] = { '\0' };

  if (gameLevel.teams) {
    for (int32_t i = 0; i < gameLevel.numTeams; i++) {
      char state[64] = { '\0' };
      G_FormatTeamState(&gameTeamList[i], state, sizeof(state));

      if (i) {
        Str_Append(teamState, "\\", sizeof(teamState));
      }

      Str_Append(teamState, state, sizeof(teamState));
    }
  }

  gi.SetConfigString(CS_TEAM_STATE, teamState);
}

/**
 * @brief Reset all items in the level based on gameplay, CTF, etc.
 */
void G_ResetItems(void) {

  G_ForEachEntity(ent, {

    if (!ent->item) {
      continue;
    }

    if (ent->spawnFlags & SF_ITEM_DROPPED) {
      G_FreeEntity(ent);
      continue;
    }

#if defined(G_TECH)
    if (ent->item->def.type == ITEM_TYPE_TECH) {
      G_FreeEntity(ent);
      continue;
    }
#endif

    G_ResetItem(ent);
  });

#if defined(G_TECH)
  G_Tech_SpawnAll();
#endif
}

/**
 * @brief Setup the effects for spawn points.
 */
static void G_ResetTeamSpawnPoints(GameSpawnPoints *points, const GameEntityTrail trail, const GameTeamId teamId) {

  for (size_t i = 0; i < points->count; i++) {
    GameEntity *ent = points->spots[i];

    if (trail && gameLevel.teams) {

      if (ent->s.trail) {
        // Shared spawn point (already claimed by another team): use yellow
        ent->s.color = Color_Color32(ColorHSV(COLOR_HUE_YELLOW, 1.f, 1.f));
      } else {
        ent->s.color = Color_Color32(ColorHSV(gameTeamList[teamId].color, 1.f, 1.f));
      }

      ent->s.trail = trail;
      ent->serverFlags = 0;

      gi.LinkEntity(ent);
    } else {

      ent->s.trail = 0;
      ent->s.color = (Color32) { .rgba = 0 };
      ent->serverFlags = SVF_NO_CLIENT;

      gi.UnlinkEntity(ent);
    }
  }
}

/**
 * @brief Setup the effects for spawn points.
 */
void G_ResetSpawnPoints(void) {

  // reset trails to 0 first
  for (int32_t t = 0; t < MAX_TEAMS; t++) {
    G_ResetTeamSpawnPoints(&gameTeamList[t].spawnPoints, 0, 0);
  }

  // then apply team-based trails, this is done twice so neutrality gets applied properly
  for (int32_t t = 0; t < MAX_TEAMS; t++) {
    G_ResetTeamSpawnPoints(&gameTeamList[t].spawnPoints, TRAIL_PLAYER_SPAWN, t);
  }
}

/**
 * @brief Reset scores and respawn. Teams are only reset when teamz is true.
 */
static void G_RestartGame(bool teamz) {

  G_ForEachClient(cl, {

    cl->persistent.frags = 0;
    cl->persistent.score = 0;
#if defined(G_CTF)
    cl->persistent.captures = 0;
    cl->persistent.assists = 0;
    memset(&cl->persistent.ctf, 0, sizeof(cl->persistent.ctf));
#endif
    cl->persistent.deaths = 0;

    G_ClientResetStats(cl);

    if (teamz) { // reset teams
      cl->persistent.team = NULL;
    }

    // determine spectator or team affiliations

    if (gameLevel.teams) {

      if (!cl->persistent.team) {
        if (G_AutoJoin(cl)) {
          G_AddClientToTeam(cl, (G_RequestedTeam(cl) ?: G_SmallestTeam())->name);
        } else {
          cl->persistent.spectator = true;
        }
      }
    }

    G_ClientUserInfoChanged(cl, cl->persistent.userInfo);
    G_ClientRespawn(cl, false);
  });

  G_ConfigureLevel();

  G_ResetItems();

  G_ResetSpawnPoints();

  G_InitNumTeams();

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    gameTeamList[i].frags = 0;
#if defined(G_CTF)
    gameTeamList[i].captures = 0;
#endif
  }

  gi.BroadcastPrint(PRINT_HIGH, "Game restarted\n");

  G_MulticastSound(&(const GamePlaySound) {
    .index = gameMedia.sounds.teleport
  }, MULTICAST_PHS_R);
}

/**
 * @brief Sets or clears the muted flag on a client, in chat and in voice.
 */
void G_SetClientMuted(GameClient *cl, bool mute) {

  cl->persistent.muted = mute;

  G_ForEachClient(other, {
    gi.MuteVoice(other, cl, mute);
  });
}

/**
 * @brief Sets or clears the muted flag on the named client.
 */
void G_MuteClient(char *name, bool mute) {
  GameClient *cl;

  if (!(cl = G_ClientByName(name))) {
    return;
  }

  G_SetClientMuted(cl, mute);
}

/**
 * @brief Submits accumulated frags, and captures where the module has them, to
 * the server for stats processing.
 * @details The capture arguments are part of the game import ABI, which the
 * engine and every module share, whether or not the module scores captures.
 */
static void G_PostStats(void) {

  GameCapture *captures = NULL;
  int32_t numCaptures = 0;

#if defined(G_CTF)
  captures = (GameCapture *) gameLevel.captures->elements;
  numCaptures = (int32_t) gameLevel.captures->count;
#endif

  gi.PostStats((GameFrag *) gameLevel.frags->elements, (int32_t) gameLevel.frags->count,
               captures, numCaptures);

  gameLevel.frags = release(gameLevel.frags);

#if defined(G_CTF)
  gameLevel.captures = release(gameLevel.captures);
#endif
}

/**
 * @return The level's intermission point, else its first player spawn point, else the world.
 */
static const GameEntity *G_IntermissionPoint(void) {

  static const char *classnames[] = {
    "info_player_intermission", "info_player_start", "info_player_deathmatch"
  };

  for (size_t i = 0; i < lengthof(classnames); i++) {
    const GameEntity *ent = G_Find(NULL, EOFS(classname), classnames[i]);
    if (ent) {
      return ent;
    }
  }

  if (gameLevel.spawnPoints.count) {
    return gameLevel.spawnPoints.spots[0];
  }

  for (int32_t t = 0; t < MAX_TEAMS; t++) {
    if (gameTeamList[t].spawnPoints.count) {
      return gameTeamList[t].spawnPoints.spots[0];
    }
  }

  return ge.entities[0];
}

/**
 * @brief Starts an intermission sequence, moving all clients to the intermission viewpoint
 * and selecting the next map.
 */
static void G_BeginIntermission(void) {

  GameIntermission *intermission = &gameLevel.intermission;

  if (intermission->time) {
    return; // already activated
  }

  intermission->time = gameLevel.time;

  G_PostStats();

  // respawn any dead clients
  G_ForEachClient(cl, {
    if (cl->entity && cl->entity->dead) {
      G_ClientRespawn(cl, false);
    }
  });

  const GameEntity *ent = G_IntermissionPoint();

  intermission->origin = ent->s.origin;
  intermission->angles = ent->s.angles;

  if (ent->target) {
    const GameEntity *target = G_PickTarget(ent->target);
    if (target) {
      const Vec3 dir = Vec3_Subtract(target->s.origin, ent->s.origin);
      intermission->angles = Vec3_Euler(dir);
    } else {
      G_Debug("%s has invalid target %s\n", etos(ent), ent->target);
    }
  }

  // move all clients to the intermission point
  G_ForEachClient(cl, {
    G_ClientToIntermission(cl);
  });

  // play a dramatic sound effect
  G_MulticastSound(&(const GamePlaySound) {
    .index = gameMedia.sounds.roar
  }, MULTICAST_PHS_R);

}

/**
 * @brief The time limit, frag limit, etc.. has been exceeded.
 */
static void G_EndLevel(void) {
  G_BeginIntermission();
}

/**
 * @brief Formats a millisecond time value as a "MM:SS" string, highlighting countdowns.
 * @return A static formatted time string.
 */
char *G_FormatTime(uint32_t time) {
  static char formattedTime[MAX_QPATH];
  static uint32_t lastTime = 0xffffffff;
  const uint32_t m = (time / 1000) / 60;
  const uint32_t s = (time / 1000) % 60;
  char *c;

  // highlight for countdowns
  if (time < (30 * 1000) && time < lastTime && (s & 1)) {
    c = "^2";
  } else {
    c = "^7";
  }

  Str_Format(formattedTime, sizeof(formattedTime), "%s%2u:%02u", c, m, s);

  lastTime = time;

  return formattedTime;
}

/**
 * @brief Factory for `PMoveParams`, hydrated fresh from the g_* movement cvars at
 * each `Pm_Move` call site. Values are passed through verbatim; `Pm_Move`
 * performs all sanitization (clamping, divide-by-zero guards).
 *
 * Every movement but Quetoo's is defined by its own parameters rather than by
 * this server's cvars: one that drifted with a cvar would not be a movement
 * anyone could set a comparable record under. Gravity is the exception, as the
 * level's when the level sets one; see `G_LevelGravity`.
 */
PMoveParams G_MovementParams(void) {

  const PMovementInfo *movement = Pm_Movement(gameLevel.movement);
  PMoveParams params;

  if (movement->params) {
    params = *movement->params;
  } else {
    params = (PMoveParams) {
      .gravity = DEFAULT_GRAVITY,

#if G_WALKING
      .accelGround = g_groundAcceleration->value,
      .accelGroundSlick = g_groundAccelerationSlick->value,
      .accelAir = g_airAcceleration->value,
      .accelWater = g_waterAcceleration->value,
#endif
      .accelSpectator = g_spectatorAcceleration->value,
#if G_WALKING
      .accelLadder = g_ladderAcceleration->value,

      .frictionGround = g_groundFriction->value,
      .frictionGroundSlick = g_groundFrictionSlick->value,
      .frictionAir = g_airFriction->value,
      .frictionWater = g_waterFriction->value,
#endif
      .frictionSpectator = g_spectatorFriction->value,
#if G_WALKING
      .frictionLadder = g_ladderFriction->value,

      .speedGround = g_groundSpeed->value,
      .speedAir = g_airSpeed->value,
      .speedWater = g_waterSpeed->value,
      .speedLadder = g_ladderSpeed->value,
      .speedSpectator = g_spectatorSpeed->value,
      .speedStop = g_stopSpeed->value,
      .speedJump = g_jumpSpeed->value,
      .speedDucked = g_duckSpeed->value,
      .speedDuckStand = g_duckStandSpeed->value,
      .speedWaterJump = g_waterJumpSpeed->value,
#endif

      .bounds = PM_BOUNDS,
      .boundsDucked = PM_CROUCHED_BOUNDS,
      .boundsDead = PM_DEAD_BOUNDS,
    };
  }

  params.movement = gameLevel.movement;

  if (gameLevel.gravity) {
    params.gravity = gameLevel.gravity;
  }

  return params;
}

/**
 * @brief Resolves a numeric level setting against the cvar that can override it.
 * @details "default", or an empty string, defers to what the level requested. Any
 * other value is the admin's, and wins over the level, unless it is not a number
 * from 0 to `INT16_MAX`, which bounds every level setting's storage.
 * @param source If not NULL, set to the cvar's name when the cvar's value is used.
 */
float G_LevelSetting(const Cvar *cvar, float requested, const char **source) {

  if (!Str_Compare(cvar->string, "default") || *cvar->string == '\0') {
    return requested;
  }

  char *end;
  const float value = strtof(cvar->string, &end);
  if (end == cvar->string || *end || !isfinite(value) || value < 0.f || value > INT16_MAX) {
    G_Warn("%s \"%s\" is neither \"default\" nor a number from 0 to %d, using %g\n",
           cvar->name, cvar->string, INT16_MAX, requested);
    return requested;
  }

  if (source) {
    *source = cvar->name;
  }

  return value;
}

/**
 * @brief The gravity in effect: the level's, if `g_gravity`, the map's metadata
 * or its worldspawn set one, and otherwise the movement's own.
 */
float G_LevelGravity(void) {

  if (gameLevel.gravity) {
    return gameLevel.gravity;
  }

  const PMovementInfo *movement = Pm_Movement(gameLevel.movement);

  return movement->params ? movement->params->gravity : DEFAULT_GRAVITY;
}

/**
 * @brief Parses `g_movement` over what the level asked for, and coerces the cvar
 * itself to whichever canonical name results.
 * @details A name nothing answers to is warned about and falls back rather than
 * silently running something else, which is the whole reason this coerces: an
 * unknown movement that quietly behaved like Quetoo's would be indistinguishable
 * from a working one.
 */
static PMovement G_CoerceMovement(void) {

  PMovement movement = gameLevel.requested.movement;

#if G_WALKING
  if (Str_Compare(g_movement->string, "default")) { // "default" defers to the level
    if (!Pm_MovementByName(g_movement->string, &movement)) {
      G_Warn("Unknown movement \"%s\", using %s\n",
              g_movement->string, Pm_Movement(movement)->name);
    }

    gi.SetCvarString(g_movement->name, Pm_Movement(movement)->name);
  }
#endif

  gi.ForceSetCvarString("g_movementMode", Pm_Movement(movement)->name);

  return movement;
}

/**
 * @brief Resolves latched server item conversion over the level's request.
 */
GameItems G_ResolveItems(const char *name) {
  GameItems items = ITEMS_DEFAULT;
  if (name && *name && !GameItems_ByName(name, &items)) {
    G_Warn("Unknown items \"%s\" in this level, using default\n", name);
  }
#if G_PICKUPS
  if (Str_CaseCompare(g_items->string, "default")) {
    if (!GameItems_ByName(g_items->string, &items)) {
      G_Warn("Unknown items \"%s\", using %s\n", g_items->string, GameItems_Name(items));
    }
    gi.ForceSetCvarString(g_items->name, GameItems_Name(items));
  }
  g_items->modified = false;
  gi.ForceSetCvarString("g_itemsMode", GameItems_Name(items));
#endif
  return items;
}

/**
 * @brief Resolves the movement for a level that asks for `name`, which may be
 * empty. `g_movement` still wins if the admin named one.
 */
PMovement G_ResolveMovement(const char *name) {

  gameLevel.requested.movement = G_MOVEMENT_DEFAULT;

  if (name && *name) {
    if (!Pm_MovementByName(name, &gameLevel.requested.movement)) {
      G_Warn("Unknown movement \"%s\" in this level, using %s\n",
              name, Pm_Movement(gameLevel.requested.movement)->name);
    }
  }

  return G_CoerceMovement();
}

/**
 * @brief Parses `g_gameplay` over what the level asked for, clamps it to a
 * mode that the game's `game.lst` lists, and coerces the cvar itself to whichever
 * canonical name results. "default" defers to the level, and is left alone.
 */
static GamePlayId G_CoerceGamePlay(void) {

  GamePlayId gameplay = gameLevel.requested.gameplay;

#if G_GAMEPLAY
  if (Str_Compare(g_gameplay->string, "default")) { // "default" defers to the level
    gameplay = GameInfo_ClampGamePlay(&gameInfo, G_GamePlayByName(g_gameplay->string)->id);

    gi.SetCvarString(g_gameplay->name, G_GamePlayById(gameplay)->name); // reject garbage values
  } else {
#endif
    gameplay = GameInfo_ClampGamePlay(&gameInfo, gameplay);
#if G_GAMEPLAY
  }
#endif

  // g_gameplay holds what the admin asked for, which may be an alias, or "default";
  // publish what it resolved to as well, since that is what a server browser shows
  gi.ForceSetCvarString("g_gameplayMode", G_GamePlayById(gameplay)->name);

  return gameplay;
}

/**
 * @brief Resolves the gameplay for a level that asks for `name`, which may be
 * empty. `g_gameplay` still wins if the admin named one.
 */
GamePlayId G_ResolveGamePlay(const char *name) {

  gameLevel.requested.gameplay = name && *name ? G_GamePlayByName(name)->id : GAMEPLAY_DEATHMATCH;

  return G_CoerceGamePlay();
}

/**
 * @brief Inspects and enforces gameplay rules each server frame, including the win
 * condition, time limits and live cvar-driven gameplay changes.
 */
static void G_CheckRules(void) {
  bool restart = false;

  if (gameLevel.intermission.time) {
    return;
  }

  if (editor->value) {
    return;
  }

  G_RunTimers();

  if (G_CheckWinner()) {
    G_EndLevel();
    return;
  }

#if G_GAMEPLAY
  if (g_gameplay->modified) { // change gameplay and teams, fix items, respawn clients

    const GamePlayId gameplay = G_CoerceGamePlay();

    // SetCvarString above re-marks modified whenever the string actually changed
    // (i.e. whenever we just coerced garbage, or the module clamped it to something
    // else); clear it last so that settles here instead of re-running this whole
    // block again next frame
    g_gameplay->modified = false;

    gameLevel.gameplay = gameplay;
    gameLevel.teams = (gameLevel.gameplay & GAMEPLAY_TEAMS) != 0;

    gi.SetConfigString(CS_GAMEPLAY, va("%d", gameLevel.gameplay));

    G_InitNumTeams();

    restart = true;

    gi.BroadcastPrint(PRINT_HIGH, "Gameplay has changed to %s\n", G_GamePlayById(gameLevel.gameplay)->label);
  }
#endif

#if G_WALKING
  if (g_movement->modified) { // change how players move, with no restart

    const PMovement movement = G_CoerceMovement();

    // as above, the coercion re-marks modified whenever it changed the string
    g_movement->modified = false;

    if (movement != gameLevel.movement) {
      gameLevel.movement = movement;

      // the parameters are hydrated per client per frame and travel inside the
      // player state, so the change reaches everyone without a restart; the one
      // cost is a frame of misprediction, and a taller box has to fit where the
      // player is standing
      gi.BroadcastPrint(PRINT_HIGH, "Movement has changed to %s\n", Pm_Movement(movement)->label);
    }
  }
#endif

  if (g_friendlyFire->modified) {
    g_friendlyFire->modified = false;

    gi.SetCvarValue(g_friendlyFire->name, Clampf(g_friendlyFire->value, 0.0, 4.0));

    gi.BroadcastPrint(PRINT_HIGH, "Friendly fire has been changed to %g\n", g_friendlyFire->value);
  }

  if (g_selfDamage->modified) {
    g_selfDamage->modified = false;

    gi.SetCvarValue(g_selfDamage->name, Clampf(g_selfDamage->value, 0.0, 4.0));

    gi.BroadcastPrint(PRINT_HIGH, "Self damage has been changed to %g\n", g_selfDamage->value);
  }

#if G_GAMEPLAY
  if (g_selfKnockback->modified) {
    g_selfKnockback->modified = false;

    gi.SetCvarValue(g_selfKnockback->name, Clampf(g_selfKnockback->value, 0.0, 4.0));

    gi.BroadcastPrint(PRINT_HIGH, "Self knockback has been changed to %g\n", g_selfKnockback->value);
  }
#endif

#if G_WALKING
  if (g_gravity->modified) { // G_MovementParams() reads gameLevel.gravity each move
    g_gravity->modified = false;

    gameLevel.gravity = G_LevelSetting(g_gravity, gameLevel.requested.gravity, NULL);
  }
#endif

  if (sv_minClients->modified) {
    sv_minClients->modified = false;

    gameLevel.minClients = G_LevelSetting(sv_minClients, gameLevel.requested.minClients, NULL);
  }

  if (g_numTeams->modified) { // reset teams, scores, etc
    g_numTeams->modified = false;

    const int32_t numTeams = gameLevel.numTeams;

    gameLevel.numTeams = G_LevelSetting(g_numTeams, gameLevel.requested.numTeams, NULL);
    G_InitNumTeams();

    if (gameLevel.numTeams != numTeams) {

      if (gameLevel.teams) {

        gi.BroadcastPrint(PRINT_HIGH, "Number of teams set to %i\n",
                  gameLevel.numTeams);

        restart = true;
      }
    }
  }

  if (g_cheats->modified) { // notify when cheats changes
    g_cheats->modified = false;

    gi.BroadcastPrint(PRINT_HIGH, "Cheats have been %s\n", g_cheats->integer ? "enabled" : "disabled");
  }

#if G_GAMEPLAY
  if (g_fragLimit->modified) {
    g_fragLimit->modified = false;
    gameLevel.fragLimit = G_LevelSetting(g_fragLimit, gameLevel.requested.fragLimit, NULL);

    gi.BroadcastPrint(PRINT_HIGH, "Frag limit has been changed to %d\n", gameLevel.fragLimit);
  }
#endif

  if (g_timeLimit->modified) {
    g_timeLimit->modified = false;
    gameLevel.timeLimit = G_LevelSetting(g_timeLimit, gameLevel.requested.timeLimit, NULL) * 60 * 1000;

    gi.BroadcastPrint(PRINT_HIGH, "Time limit has been changed to %3.1f\n", gameLevel.timeLimit / 60000.f);
  }

#if G_WEAPONS
  if (g_weaponStay->modified) {
    g_weaponStay->modified = false;

    gi.BroadcastPrint(PRINT_HIGH, "Weapon's Stay has been %s\n", g_weaponStay->integer ? "enabled" : "disabled");

    // respawn all the weapons sitting around
    if (g_weaponStay->integer) {
      G_ForEachEntity(ent, {

        if (!ent->item) {
          continue;
        }

        if (ent->spawnFlags & SF_ITEM_DROPPED) {
          continue;
        }

        if (ent->item->def.type != ITEM_TYPE_WEAPON) {
          continue;
        }

        if (!(ent->serverFlags & SVF_NO_CLIENT)) {
          continue;
        }

        if (!ent->Think) {
          continue;
        }

        ent->nextThink = 0;
        ent->Think(ent); // force a respawn
      });
    }
  }
#endif

  restart |= G_CheckCvars();

  if (restart) {
    G_RestartGame(true); // reset all clients
  }
}

/**
 * @brief The tail of the `G_FrameWillBegin` chain: a notification, so it does nothing.
 */
static void G_FrameWillBegin_Common(void) {
}

GameFrameWillBeginHook G_FrameWillBegin = G_FrameWillBegin_Common;

/**
 * @brief Runs one server frame: the timers, every entity, the rules, and the
 * client frames that close it.
 */
static void G_Frame(void) {

  gameLevel.frameNum++;
  gameLevel.time = gameLevel.frameNum * QUETOO_TICK_MILLIS;

  G_FrameWillBegin();

  GameIntermission *intermission = &gameLevel.intermission;

  // check for level change after running intermission
  if (intermission->time) {
    if (intermission->didExit) {
      G_EndClientFrames();
      return;
    }

    if (gameLevel.time > intermission->time + INTERMISSION && G_AllowNextMap()) {
      intermission->didExit = true;

      gi.Cbuf("nextMap\n");

      G_EndClientFrames();
      return;
    }
  }

  // treat each object in turn, even the world gets a chance to think
  G_ForEachEntity(ent, {
    gameLevel.currentEntity = ent;

    if (ent->client) {
      G_ClientBeginFrame(ent->client);
    } else {
      G_RunEntity(ent);
    }

    gameLevel.currentEntity = NULL;
  });

  // let the AI think
  G_Ai_Frame();

  // inspect and enforce gameplay rules
  G_CheckRules();

  // tell the clients each team's score
  G_SetTeamState();

  // build the PlayerState structures for all players
  G_EndClientFrames();
}

/**
 * @brief Returns the game name advertised by the server in info strings.
 */
static const char *G_GameName(void) {
  static char name[64];
  const size_t size = sizeof(name);

  Str_Copy(name, G_GamePlayById(gameLevel.gameplay)->label, size);

  G_FormatGameName(name, size);

  return name;
}

/**
 * @brief Restart the game.
 */
static void G_Restart_f(void) {
  G_RestartGame(false);
}

/**
 * @brief Set up the `CS_NUM_TEAMS` configstring to the number of valid teams we have
 * @details A team counts if the map gives it its own spawn points, or in CTF, its own flag, since a
 * team without a flag can not score. An `info_player_team_any` spawn belongs to every team's spawn
 * points, so those can not tell how many teams the map was made for. A requested count is kept within 2 and `MAX_TEAMS`, and in
 * CTF within the teams that have a flag, since a team without one can not score.
 */
void G_InitNumTeams(void) {

  if (gameLevel.numTeams != -1) {
    gameLevel.numTeams = Clampf(gameLevel.numTeams, 2, MAX_TEAMS);

#if defined(G_CTF)
    int32_t flags = 0;
    while (flags < MAX_TEAMS && gameTeamList[flags].flagEntity) {
      flags++;
    }

    if (flags >= 2 && gameLevel.numTeams > flags) {
      G_Warn("%s has flags for %d teams, not %d\n", gameLevel.name, flags, gameLevel.numTeams);
      gameLevel.numTeams = flags;
    }
#endif
  } else {
    gameLevel.numTeams = 0;

    for (int32_t t = 0; t < MAX_TEAMS; t++) {

#if defined(G_CTF)
      const bool valid = gameTeamList[t].flagEntity != NULL;
#else
      const bool valid = G_Find(NULL, EOFS(classname), gameTeamList[t].spawn) != NULL;
#endif

      if (!valid) {
        break;
      }

      gameLevel.numTeams++;
    }

    gameLevel.numTeams = Clampf(gameLevel.numTeams, 2, MAX_TEAMS);
  }

  gi.SetConfigString(CS_NUM_TEAMS, va("%d", gameLevel.teams ? gameLevel.numTeams : 0));
}

/**
 * @brief Loads `gameInfo` from the current game's `game.lst`, which the search path resolves to
 * `default`'s if the game has none.
 */
static void G_InitGameInfo(void) {

  const Entity *entity = NULL;
  List *entities = NULL;

  void *buffer = NULL;
  if (gi.LoadFile("game.lst", &buffer) > 0) {
    entities = gi.LoadEntities(buffer);
    if (entities->head) {
      entity = entities->head->element;
    }
  }

  if (buffer) {
    gi.FreeFile(buffer);
  }

  GameInfo_Load(&gameInfo, gi.Game(), entity, gi.EntityValue);

  char token[MAX_QPATH];
  if (GameInfo_UnknownGamePlay(&gameInfo, token, sizeof(token))) {
    G_Error("game.lst: \"%s\" is not a gameplay mode\n", token);
  }

  if (entities) {
    for (ListNode *node = entities->head; node; node = node->next) {
      gi.FreeEntity(node->element);
    }
    release(entities);
  }
}

/**
 * @brief This will be called when the game module is first loaded.
 */
void G_Init(void) {

  G_InitGameInfo();

#if defined(G_HOOK)
  G_Hook_Init();
#endif

#if defined(G_TECH)
  G_Tech_Init();
#endif

#if defined(G_CTF)
  G_Ctf_Init();
  G_Ai_Ctf_Init();
#endif

  G_Vote_Init();
  G_Intermission_Init();
  G_Weather_Init();

  G_Module_Init();

  ge.ClipEntity = G_ClipEntity;

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    ge.clients[i] = gi.Malloc(sizeof(GameClient), MEM_TAG_GAME);
    ge.clients[i]->ps.client = i;
  }

  for (int32_t i = 0; i < sv_maxEntities->integer; i++) {
    ge.entities[i] = gi.Malloc(sizeof(GameEntity), MEM_TAG_GAME);
    ge.entities[i]->s.number = i;
  }

  gi.Print("Game module initialization...\n");

  const char *s = va("%s %s", VERSION, BUILD);
  Cvar *gameVersion = gi.AddCvar("gameVersion", s, CVAR_SERVER_INFO | CVAR_NO_SET, NULL);

  gi.Print("  Version:    ^2%s^7\n", gameVersion->string);

  gi.AddCvar("gameName", GAME_NAME, CVAR_SERVER_INFO | CVAR_NO_SET, NULL);
  gi.AddCvar("gameDate", __DATE__, CVAR_SERVER_INFO | CVAR_NO_SET, NULL);

  g_adminPassword = gi.AddCvar("g_adminPassword", "", CVAR_LATCH, "Password to authenticate as an admin.");
#if G_PICKUPS
  g_ammoRespawnTime = gi.AddCvar("g_ammoRespawnTime", "20.0", CVAR_SERVER_INFO, "Ammo respawn interval in seconds.");
#endif
#if G_GAMEPLAY
  g_autoJoin = gi.AddCvar("g_autoJoin", "1", CVAR_SERVER_INFO, "Automatically assigns players to teams.");
#endif
#if G_PICKUPS
  g_balanceAdrenalineBoost = gi.AddCvar("g_balanceAdrenalineBoost", "1.2", 0, "The health, as a multiple of max health, that adrenaline boosts the player to.");
  g_balanceAdrenalineRespawnTime = gi.AddCvar("g_balanceAdrenalineRespawnTime", "45", 0, NULL);
  g_balanceArmorShardRespawn = gi.AddCvar("g_balanceArmorShardRespawn", "15", 0, NULL);
  g_balanceArmorJacketRespawn = gi.AddCvar("g_balanceArmorJacketRespawn", "25", 0, NULL);
  g_balanceArmorCombatRespawn = gi.AddCvar("g_balanceArmorCombatRespawn", "25", 0, NULL);
  g_balanceArmorBodyRespawn = gi.AddCvar("g_balanceArmorBodyRespawn", "30", 0, NULL);
#endif
#if G_WEAPONS
  g_balanceBfgDamage = gi.AddCvar("g_balanceBfgDamage", "220", 0, NULL);
  g_balanceBfgKnockback = gi.AddCvar("g_balanceBfgKnockback", "140", 0, NULL);
  g_balanceBfgPrefire = gi.AddCvar("g_balanceBfgPrefire", "1", 0, "The prefire warmup delay for the BFG10K in seconds.");
  g_balanceBfgRadius = gi.AddCvar("g_balanceBfgRadius", "512", 0, NULL);
  g_balanceBfgRefire = gi.AddCvar("g_balanceBfgRefire", "2", 0, NULL);
  g_balanceBfgSpeed = gi.AddCvar("g_balanceBfgSpeed", "720", 0, NULL);
  g_balanceBlasterDamage = gi.AddCvar("g_balanceBlasterDamage", "15", 0, NULL);
  g_balanceBlasterKnockback = gi.AddCvar("g_balanceBlasterKnockback", "2", 0, NULL);
  g_balanceBlasterRefire = gi.AddCvar("g_balanceBlasterRefire", "0.45", 0, NULL);
  g_balanceBlasterSpeed = gi.AddCvar("g_balanceBlasterSpeed", "2000", 0, NULL);
  g_balanceHandgrenadeRefire = gi.AddCvar("g_balanceHandgrenadeRefire", "2", 0, NULL);
#endif
#if G_PICKUPS
  g_balanceHealthSmallRespawn = gi.AddCvar("g_balanceHealthSmallRespawn", "15", 0, NULL);
  g_balanceHealthMediumRespawn = gi.AddCvar("g_balanceHealthMediumRespawn", "20", 0, NULL);
  g_balanceHealthLargeRespawn = gi.AddCvar("g_balanceHealthLargeRespawn", "30", 0, NULL);
  g_balanceHealthMegaRespawn = gi.AddCvar("g_balanceHealthMegaRespawn", "60", 0, NULL);
#endif
#if G_WEAPONS
  g_balanceHyperblasterClimbDamage = gi.AddCvar("g_balanceHyperblasterClimbDamage", "3", 0, NULL);
  g_balanceHyperblasterClimbKnockback = gi.AddCvar("g_balanceHyperblasterClimbKnockback", "68", 0, NULL);
  g_balanceHyperblasterDamage = gi.AddCvar("g_balanceHyperblasterDamage", "16", 0, NULL);
  g_balanceHyperblasterKnockback = gi.AddCvar("g_balanceHyperblasterKnockback", "4", 0, NULL);
  g_balanceHyperblasterRefire = gi.AddCvar("g_balanceHyperblasterRefire", "0.1", 0, NULL);
  g_balanceHyperblasterSpeed = gi.AddCvar("g_balanceHyperblasterSpeed", "1800", 0, NULL);
  g_balanceLightningDamage = gi.AddCvar("g_balanceLightningDamage", "12", 0, NULL);
  g_balanceLightningKnockback = gi.AddCvar("g_balanceLightningKnockback", "6", 0, NULL);
  g_balanceLightningLength = gi.AddCvar("g_balanceLightningLength", "600", 0, NULL);
  g_balanceLightningRefire = gi.AddCvar("g_balanceLightningRefire", "0.1", 0, NULL);
  g_balanceMachinegunDamage = gi.AddCvar("g_balanceMachinegunDamage", "8", 0, NULL);
  g_balanceMachinegunKnockback = gi.AddCvar("g_balanceMachinegunKnockback", "2", 0, NULL);
  g_balanceMachinegunRefire = gi.AddCvar("g_balanceMachinegunRefire", "0.1", 0, NULL);
  g_balanceMachinegunSpreadX = gi.AddCvar("g_balanceMachinegunSpreadX", "20", 0, NULL);
  g_balanceMachinegunSpreadY = gi.AddCvar("g_balanceMachinegunSpreadY", "200", 0, NULL);
  g_balanceGrenadeLauncherDamage = gi.AddCvar("g_balanceGrenadeLauncherDamage", "120", 0, NULL);
  g_balanceGrenadeLauncherKnockback = gi.AddCvar("g_balanceGrenadeLauncherKnockback", "120", 0, NULL);
  g_balanceGrenadeLauncherRadius = gi.AddCvar("g_balanceGrenadeLauncherRadius", "240", 0, NULL);
  g_balanceGrenadeLauncherRefire = gi.AddCvar("g_balanceGrenadeLauncherRefire", "1", 0, NULL);
  g_balanceGrenadeLauncherSpeed = gi.AddCvar("g_balanceGrenadeLauncherSpeed", "800", 0, NULL);
  g_balanceGrenadeLauncherTimer = gi.AddCvar("g_balanceGrenadeLauncherTimer", "2.5", 0, NULL);
#endif
#if G_PICKUPS
  g_balanceQuadDamageRespawnTime = gi.AddCvar("g_balanceQuadDamageRespawnTime", "60", 0, NULL);
  g_balanceQuadDamageTime = gi.AddCvar("g_balanceQuadDamageTime", "30", 0, NULL);
#endif
#if G_WEAPONS
  g_balanceQuakeShotgunDamage = gi.AddCvar("g_balanceQuakeShotgunDamage", "4", 0, NULL);
  g_balanceQuakeShotgunKnockback = gi.AddCvar("g_balanceQuakeShotgunKnockback", "2", 0, NULL);
  g_balanceQuakeShotgunPellets = gi.AddCvar("g_balanceQuakeShotgunPellets", "6", 0, NULL);
  g_balanceQuakeShotgunRefire = gi.AddCvar("g_balanceQuakeShotgunRefire", "0.5", 0, NULL);
  g_balanceQuakeShotgunSpreadX = gi.AddCvar("g_balanceQuakeShotgunSpreadX", "500", 0, NULL);
  g_balanceQuakeShotgunSpreadY = gi.AddCvar("g_balanceQuakeShotgunSpreadY", "400", 0, NULL);
  g_balanceQuakeSuperShotgunDamage = gi.AddCvar("g_balanceQuakeSuperShotgunDamage", "4", 0, NULL);
  g_balanceQuakeSuperShotgunKnockback = gi.AddCvar("g_balanceQuakeSuperShotgunKnockback", "2", 0, NULL);
  g_balanceQuakeSuperShotgunPellets = gi.AddCvar("g_balanceQuakeSuperShotgunPellets", "14", 0, NULL);
  g_balanceQuakeSuperShotgunRefire = gi.AddCvar("g_balanceQuakeSuperShotgunRefire", "0.7", 0, NULL);
  g_balanceQuakeSuperShotgunSpreadX = gi.AddCvar("g_balanceQuakeSuperShotgunSpreadX", "1000", 0, NULL);
  g_balanceQuakeSuperShotgunSpreadY = gi.AddCvar("g_balanceQuakeSuperShotgunSpreadY", "800", 0, NULL);
  g_balanceQuakeNailgunDamage = gi.AddCvar("g_balanceQuakeNailgunDamage", "9", 0, NULL);
  g_balanceQuakeNailgunKnockback = gi.AddCvar("g_balanceQuakeNailgunKnockback", "4", 0, NULL);
  g_balanceQuakeNailgunRefire = gi.AddCvar("g_balanceQuakeNailgunRefire", "0.1", 0, NULL);
  g_balanceQuakeNailgunSpeed = gi.AddCvar("g_balanceQuakeNailgunSpeed", "1400", 0, NULL);
  g_balanceQuakeSuperNailgunDamage = gi.AddCvar("g_balanceQuakeSuperNailgunDamage", "18", 0, NULL);
  g_balanceQuakeSuperNailgunKnockback = gi.AddCvar("g_balanceQuakeSuperNailgunKnockback", "8", 0, NULL);
  g_balanceQuakeSuperNailgunRefire = gi.AddCvar("g_balanceQuakeSuperNailgunRefire", "0.1", 0, NULL);
  g_balanceQuakeSuperNailgunSpeed = gi.AddCvar("g_balanceQuakeSuperNailgunSpeed", "2000", 0, NULL);
  g_balanceQuakeGrenadeLauncherDamage = gi.AddCvar("g_balanceQuakeGrenadeLauncherDamage", "120", 0, NULL);
  g_balanceQuakeGrenadeLauncherKnockback = gi.AddCvar("g_balanceQuakeGrenadeLauncherKnockback", "120", 0, NULL);
  g_balanceQuakeGrenadeLauncherRadius = gi.AddCvar("g_balanceQuakeGrenadeLauncherRadius", "240", 0, NULL);
  g_balanceQuakeGrenadeLauncherRefire = gi.AddCvar("g_balanceQuakeGrenadeLauncherRefire", "0.8", 0, NULL);
  g_balanceQuakeGrenadeLauncherSpeed = gi.AddCvar("g_balanceQuakeGrenadeLauncherSpeed", "700", 0, NULL);
  g_balanceQuakeGrenadeLauncherTimer = gi.AddCvar("g_balanceQuakeGrenadeLauncherTimer", "2.5", 0, NULL);
  g_balanceQuakeRocketLauncherDamage = gi.AddCvar("g_balanceQuakeRocketLauncherDamage", "100", 0, NULL);
  g_balanceQuakeRocketLauncherKnockback = gi.AddCvar("g_balanceQuakeRocketLauncherKnockback", "75", 0, NULL);
  g_balanceQuakeRocketLauncherRadius = gi.AddCvar("g_balanceQuakeRocketLauncherRadius", "200", 0, NULL);
  g_balanceQuakeRocketLauncherRefire = gi.AddCvar("g_balanceQuakeRocketLauncherRefire", "0.8", 0, NULL);
  g_balanceQuakeRocketLauncherSpeed = gi.AddCvar("g_balanceQuakeRocketLauncherSpeed", "1000", 0, NULL);
  g_balanceQuakeThunderboltDamage = gi.AddCvar("g_balanceQuakeThunderboltDamage", "14", 0, NULL);
  g_balanceQuakeThunderboltKnockback = gi.AddCvar("g_balanceQuakeThunderboltKnockback", "8", 0, NULL);
  g_balanceQuakeThunderboltLength = gi.AddCvar("g_balanceQuakeThunderboltLength", "768", 0, NULL);
  g_balanceQuakeThunderboltRefire = gi.AddCvar("g_balanceQuakeThunderboltRefire", "0.05", 0, NULL);
  g_balanceQuake2BlasterDamage = gi.AddCvar("g_balanceQuake2BlasterDamage", "15", 0, NULL);
  g_balanceQuake2BlasterKnockback = gi.AddCvar("g_balanceQuake2BlasterKnockback", "1", 0, NULL);
  g_balanceQuake2BlasterRefire = gi.AddCvar("g_balanceQuake2BlasterRefire", "0.5", 0, NULL);
  g_balanceQuake2BlasterSpeed = gi.AddCvar("g_balanceQuake2BlasterSpeed", "1000", 0, NULL);
  g_balanceQuake2ShotgunDamage = gi.AddCvar("g_balanceQuake2ShotgunDamage", "4", 0, NULL);
  g_balanceQuake2ShotgunKnockback = gi.AddCvar("g_balanceQuake2ShotgunKnockback", "3", 0, NULL);
  g_balanceQuake2ShotgunPellets = gi.AddCvar("g_balanceQuake2ShotgunPellets", "12", 0, NULL);
  g_balanceQuake2ShotgunRefire = gi.AddCvar("g_balanceQuake2ShotgunRefire", "1", 0, NULL);
  g_balanceQuake2ShotgunSpreadX = gi.AddCvar("g_balanceQuake2ShotgunSpreadX", "707", 0, NULL);
  g_balanceQuake2ShotgunSpreadY = gi.AddCvar("g_balanceQuake2ShotgunSpreadY", "707", 0, NULL);
  g_balanceQuake2SuperShotgunDamage = gi.AddCvar("g_balanceQuake2SuperShotgunDamage", "6", 0, NULL);
  g_balanceQuake2SuperShotgunKnockback = gi.AddCvar("g_balanceQuake2SuperShotgunKnockback", "4", 0, NULL);
  g_balanceQuake2SuperShotgunPellets = gi.AddCvar("g_balanceQuake2SuperShotgunPellets", "10", 0, "The pellets per barrel.");
  g_balanceQuake2SuperShotgunRefire = gi.AddCvar("g_balanceQuake2SuperShotgunRefire", "1.1", 0, NULL);
  g_balanceQuake2SuperShotgunSpreadX = gi.AddCvar("g_balanceQuake2SuperShotgunSpreadX", "1414", 0, NULL);
  g_balanceQuake2SuperShotgunSpreadY = gi.AddCvar("g_balanceQuake2SuperShotgunSpreadY", "707", 0, NULL);
  g_balanceQuake2MachinegunDamage = gi.AddCvar("g_balanceQuake2MachinegunDamage", "8", 0, NULL);
  g_balanceQuake2MachinegunKnockback = gi.AddCvar("g_balanceQuake2MachinegunKnockback", "1", 0, NULL);
  g_balanceQuake2MachinegunRefire = gi.AddCvar("g_balanceQuake2MachinegunRefire", "0.1", 0, NULL);
  g_balanceQuake2MachinegunSpreadX = gi.AddCvar("g_balanceQuake2MachinegunSpreadX", "424", 0, NULL);
  g_balanceQuake2MachinegunSpreadY = gi.AddCvar("g_balanceQuake2MachinegunSpreadY", "707", 0, NULL);
  g_balanceQuake2ChaingunDamage = gi.AddCvar("g_balanceQuake2ChaingunDamage", "6", 0, NULL);
  g_balanceQuake2ChaingunKnockback = gi.AddCvar("g_balanceQuake2ChaingunKnockback", "1", 0, NULL);
  g_balanceQuake2ChaingunRefire = gi.AddCvar("g_balanceQuake2ChaingunRefire", "0.1", 0, NULL);
  g_balanceQuake2ChaingunSpreadX = gi.AddCvar("g_balanceQuake2ChaingunSpreadX", "424", 0, NULL);
  g_balanceQuake2ChaingunSpreadY = gi.AddCvar("g_balanceQuake2ChaingunSpreadY", "707", 0, NULL);
  g_balanceQuake2HandgrenadeDamage = gi.AddCvar("g_balanceQuake2HandgrenadeDamage", "125", 0, NULL);
  g_balanceQuake2HandgrenadeKnockback = gi.AddCvar("g_balanceQuake2HandgrenadeKnockback", "44", 0, NULL);
  g_balanceQuake2HandgrenadeRadius = gi.AddCvar("g_balanceQuake2HandgrenadeRadius", "165", 0, NULL);
  g_balanceQuake2HandgrenadeRefire = gi.AddCvar("g_balanceQuake2HandgrenadeRefire", "1", 0, NULL);
  g_balanceQuake2GrenadeLauncherDamage = gi.AddCvar("g_balanceQuake2GrenadeLauncherDamage", "120", 0, NULL);
  g_balanceQuake2GrenadeLauncherKnockback = gi.AddCvar("g_balanceQuake2GrenadeLauncherKnockback", "42", 0, NULL);
  g_balanceQuake2GrenadeLauncherRadius = gi.AddCvar("g_balanceQuake2GrenadeLauncherRadius", "160", 0, NULL);
  g_balanceQuake2GrenadeLauncherRefire = gi.AddCvar("g_balanceQuake2GrenadeLauncherRefire", "0.8", 0, NULL);
  g_balanceQuake2GrenadeLauncherSpeed = gi.AddCvar("g_balanceQuake2GrenadeLauncherSpeed", "600", 0, NULL);
  g_balanceQuake2GrenadeLauncherTimer = gi.AddCvar("g_balanceQuake2GrenadeLauncherTimer", "2.5", 0, NULL);
  g_balanceQuake2RocketLauncherDamage = gi.AddCvar("g_balanceQuake2RocketLauncherDamage", "100", 0, NULL);
  g_balanceQuake2RocketLauncherKnockback = gi.AddCvar("g_balanceQuake2RocketLauncherKnockback", "42", 0, NULL);
  g_balanceQuake2RocketLauncherRadius = gi.AddCvar("g_balanceQuake2RocketLauncherRadius", "120", 0, NULL);
  g_balanceQuake2RocketLauncherRefire = gi.AddCvar("g_balanceQuake2RocketLauncherRefire", "0.8", 0, NULL);
  g_balanceQuake2RocketLauncherSpeed = gi.AddCvar("g_balanceQuake2RocketLauncherSpeed", "650", 0, NULL);
  g_balanceQuake2HyperblasterDamage = gi.AddCvar("g_balanceQuake2HyperblasterDamage", "15", 0, NULL);
  g_balanceQuake2HyperblasterKnockback = gi.AddCvar("g_balanceQuake2HyperblasterKnockback", "1", 0, NULL);
  g_balanceQuake2HyperblasterRefire = gi.AddCvar("g_balanceQuake2HyperblasterRefire", "0.1", 0, NULL);
  g_balanceQuake2HyperblasterSpeed = gi.AddCvar("g_balanceQuake2HyperblasterSpeed", "1800", 0, NULL);
  g_balanceQuake2RailgunDamage = gi.AddCvar("g_balanceQuake2RailgunDamage", "100", 0, NULL);
  g_balanceQuake2RailgunKnockback = gi.AddCvar("g_balanceQuake2RailgunKnockback", "71", 0, NULL);
  g_balanceQuake2RailgunRefire = gi.AddCvar("g_balanceQuake2RailgunRefire", "1.5", 0, NULL);
#endif
#if G_PICKUPS
  g_balanceInvisibilityRespawnTime = gi.AddCvar("g_balanceInvisibilityRespawnTime", "60", 0, NULL);
  g_balanceInvisibilityTime = gi.AddCvar("g_balanceInvisibilityTime", "30", 0, NULL);
  g_balanceInvulnerabilityRespawnTime = gi.AddCvar("g_balanceInvulnerabilityRespawnTime", "60", 0, NULL);
  g_balanceInvulnerabilityTime = gi.AddCvar("g_balanceInvulnerabilityTime", "30", 0, NULL);
#endif
#if G_WEAPONS
  g_balanceRailgunDamage = gi.AddCvar("g_balanceRailgunDamage", "100", 0, NULL);
  g_balanceRailgunKnockback = gi.AddCvar("g_balanceRailgunKnockback", "80", 0, NULL);
  g_balanceRailgunRefire = gi.AddCvar("g_balanceRailgunRefire", "1.4", 0, NULL);
  g_balanceRocketLauncherDamage = gi.AddCvar("g_balanceRocketLauncherDamage", "100", 0, NULL);
  g_balanceRocketLauncherKnockback = gi.AddCvar("g_balanceRocketLauncherKnockback", "75", 0, NULL);
  g_balanceRocketLauncherRadius = gi.AddCvar("g_balanceRocketLauncherRadius", "200", 0, NULL);
  g_balanceRocketLauncherRefire = gi.AddCvar("g_balanceRocketLauncherRefire", "1", 0, NULL);
  g_balanceRocketLauncherSpeed = gi.AddCvar("g_balanceRocketLauncherSpeed", "1000", 0, NULL);
  g_balanceShotgunDamage = gi.AddCvar("g_balanceShotgunDamage", "4", 0, NULL);
  g_balanceShotgunKnockback = gi.AddCvar("g_balanceShotgunKnockback", "2", 0, NULL);
  g_balanceShotgunPellets = gi.AddCvar("g_balanceShotgunPellets", "12", 0, NULL);
  g_balanceShotgunRefire = gi.AddCvar("g_balanceShotgunRefire", "0.6", 0, NULL);
  g_balanceShotgunSpreadX = gi.AddCvar("g_balanceShotgunSpreadX", "700", 0, NULL);
  g_balanceShotgunSpreadY = gi.AddCvar("g_balanceShotgunSpreadY", "300", 0, NULL);
  g_balanceSuperShotgunDamage = gi.AddCvar("g_balanceSuperShotgunDamage", "4", 0, NULL);
  g_balanceSuperShotgunKnockback = gi.AddCvar("g_balanceSuperShotgunKnockback", "2", 0, NULL);
  g_balanceSuperShotgunPellets = gi.AddCvar("g_balanceSuperShotgunPellets", "24", 0, NULL);
  g_balanceSuperShotgunRefire = gi.AddCvar("g_balanceSuperShotgunRefire", "0.8", 0, NULL);
  g_balanceSuperShotgunSpreadX = gi.AddCvar("g_balanceSuperShotgunSpreadX", "1600", 0, NULL);
  g_balanceSuperShotgunSpreadY = gi.AddCvar("g_balanceSuperShotgunSpreadY", "500", 0, NULL);
#endif
  g_cheats = gi.AddCvar("g_cheats",
#if _DEBUG
    "1"
#else
    "0"
#endif
    , CVAR_SERVER_INFO, NULL);
#if G_GAMEPLAY
  g_fragLimit = gi.AddCvar("g_fragLimit", "default", CVAR_SERVER_INFO, "The frag limit per level: \"default\" defers to the level, else 30.");
#endif
  g_friendlyFire = gi.AddCvar("g_friendlyFire", "1", CVAR_SERVER_INFO, "Factor of how much damage can be dealt to teammates.");
#if G_GAMEPLAY
  g_gameplay = gi.AddCvar("g_gameplay", "default", CVAR_SERVER_INFO,
    "Selects deathmatch, instagib or arena combat. Prefix with team_ for team play, "
    "e.g. team_deathmatch, team_instagib or team_arena.");
#endif
  gi.AddCvar("g_gameplayMode", "", CVAR_SERVER_INFO | CVAR_NO_SET,
    "The gameplay mode this level actually resolved to, published for the server browser. "
    "Read g_gameplay for what was requested.");
  gi.AddCvar("g_movementMode", "", CVAR_SERVER_INFO | CVAR_NO_SET,
    "The player movement this level actually resolved to, published for the server browser. "
    "Read g_movement for what was requested.");

  // player movement parameters (hydrated into PMoveParams by G_MovementParams)
#if G_WALKING
  g_airAcceleration = gi.AddCvar("g_airAcceleration", "2.0", 0, "Acceleration applied while airborne. Default 2.0; set 0 for classic-Quake2 movement.");
  g_airFriction = gi.AddCvar("g_airFriction", "0.125", 0, "Friction applied while airborne. Default 0.125; set 0 to remove air drag.");
  g_airSpeed = gi.AddCvar("g_airSpeed", "350", 0, "Wish-speed cap while airborne. Default 350.");
  g_duckSpeed = gi.AddCvar("g_duckSpeed", "140.0", 0, "Maximum ground speed while ducked. Default 140.0.");
  g_duckStandSpeed = gi.AddCvar("g_duckStandSpeed", "200.0", 0, "Rate the view rises/falls when standing/ducking. Default 200.0.");
  g_gravity = gi.AddCvar("g_gravity", "default", CVAR_SERVER_INFO, "The world gravity: \"default\" defers to the level, else the movement's.");
  g_movement = gi.AddCvar("g_movement", "default", CVAR_SERVER_INFO, "The player movement to run: \"default\" defers to the level, otherwise a movement name such as \"quetoo\" or \"quake\".");
#endif
#if G_PICKUPS
  g_items = gi.AddCvar("g_items", "default", CVAR_SERVER_INFO | CVAR_LATCH,
    "Item conversion: default defers to the level; quetoo, quake or quake2 converts authored items. Applied on full map reload.");
  gi.AddCvar("g_itemsMode", "", CVAR_SERVER_INFO | CVAR_NO_SET,
    "The effective item conversion mode. default leaves authored items unchanged.");
#endif
#if G_WALKING
  g_groundAcceleration = gi.AddCvar("g_groundAcceleration", "10.0", 0, "Ground acceleration. Default 10.0.");
  g_groundAccelerationSlick = gi.AddCvar("g_groundAccelerationSlick", "4.375", 0, "Ground acceleration on slick surfaces. Default 4.375.");
  g_groundFriction = gi.AddCvar("g_groundFriction", "6.0", 0, "Ground friction. Default 6.0.");
  g_groundFrictionSlick = gi.AddCvar("g_groundFrictionSlick", "2.0", 0, "Ground friction on slick surfaces. Default 2.0.");
  g_groundSpeed = gi.AddCvar("g_groundSpeed", "300.0", 0, "Maximum ground running speed. Default 300.0.");
  g_jumpSpeed = gi.AddCvar("g_jumpSpeed", "270.0", 0, "Upward velocity imparted by a jump. Default 270.0.");
  g_ladderAcceleration = gi.AddCvar("g_ladderAcceleration", "16.0", 0, "Acceleration while on ladders. Default 16.0.");
  g_ladderFriction = gi.AddCvar("g_ladderFriction", "5.0", 0, "Friction while on ladders. Default 5.0.");
  g_ladderSpeed = gi.AddCvar("g_ladderSpeed", "125.0", 0, "Maximum ladder-climbing speed. Default 125.0.");
#endif
  g_spectatorAcceleration = gi.AddCvar("g_spectatorAcceleration", "2.5", 0, "Spectator free-fly acceleration. Default 2.5.");
  g_spectatorFriction = gi.AddCvar("g_spectatorFriction", "2.5", 0, "Spectator free-fly friction. Default 2.5.");
#if G_WALKING
  g_spectatorSpeed = gi.AddCvar("g_spectatorSpeed", "500.0", 0, "Maximum spectator free-fly speed. Default 500.0.");
  g_stopSpeed = gi.AddCvar("g_stopSpeed", "100.0", 0, "Speed below which friction is amplified to stop the player. Default 100.0.");
  g_waterAcceleration = gi.AddCvar("g_waterAcceleration", "3.0", 0, "Acceleration applied underwater. Default 3.0.");
  g_waterFriction = gi.AddCvar("g_waterFriction", "2.0", 0, "Friction applied underwater. Default 2.0.");
  g_waterJumpSpeed = gi.AddCvar("g_waterJumpSpeed", "420.0", 0, "Upward velocity when jumping out of water. Default 420.0.");
  g_waterSpeed = gi.AddCvar("g_waterSpeed", "140.0", 0, "Maximum swimming speed. Default 140.0.");
#endif
#if G_GAMEPLAY

  g_deathCam = gi.AddCvar("g_deathCam", "1", CVAR_SERVER_INFO, "Detach the view and watch your corpse after certain deaths (0 off, 1 selected MODs, 2 always).");
  g_deathCamDistance = gi.AddCvar("g_deathCamDistance", "120", 0, "Distance the death camera settles behind the point of death.");
  g_deathCamHeight = gi.AddCvar("g_deathCamHeight", "80", 0, "Height the death camera settles above the point of death.");
  g_deathCamRise = gi.AddCvar("g_deathCamRise", "90", 0, "Initial upward speed of the death camera, in units per second.");
  g_deathCamTime = gi.AddCvar("g_deathCamTime", "800", 0, "Time in milliseconds for the death camera to settle.");
  g_deathCamVelocity = gi.AddCvar("g_deathCamVelocity", "0.25", 0, "Fraction of the player's velocity inherited by the death camera.");
#endif
#if G_PICKUPS
  g_dropBackpacks = gi.AddCvar("g_dropBackpacks", "default", CVAR_SERVER_INFO, "Fragged players drop a backpack: 0 off, 1 held weapon and ammo, 2 all weapons and ammo; \"default\" is 1 for Quake items, else 0.");
#endif
  g_numTeams = gi.AddCvar("g_numTeams", "default", CVAR_SERVER_INFO, "The number of teams: \"default\" defers to the level, else to the teams that the map has spawn points or flags for.");
#if G_PICKUPS
  g_itemTimers = gi.AddCvar("g_itemTimers", "1", CVAR_SERVER_INFO, "Publishes the time until the mega health and each powerup respawns, for the HUD.");
#endif
  g_motd = gi.AddCvar("g_motd", "", CVAR_SERVER_INFO, "Message of the day, shown to clients on initial connect.");
  g_password = gi.AddCvar("g_password", "", CVAR_USER_INFO, "The server password.");
#if G_WEAPONS
  g_playerProjectile = gi.AddCvar("g_playerProjectile", "1", CVAR_SERVER_INFO, "Scales player velocity to projectiles.");
#endif
#if G_GAMEPLAY
  g_spawnProtection = gi.AddCvar("g_spawnProtection", "0", 0, "Spawn protection in seconds. It ends when the player fires.");
#endif
  g_respawnDelay = gi.AddCvar("g_respawnDelay", "1.8", 0, "The least time in seconds from death to respawn. The HUD counts down a delay of more than 2 seconds.");
  g_forceRespawn = gi.AddCvar("g_forceRespawn", "0", 0, "Respawns a dead player after this many seconds, without a press of attack. 0 disables it.");
#if G_WALKING
  g_fallDamage = gi.AddCvar("g_fallDamage", "1", CVAR_SERVER_INFO, "Scales fall damage. 0 disables fall damage entirely (cf. Quake2 DF_NO_FALLING).");
#endif
  g_selfDamage = gi.AddCvar("g_selfDamage", "1", CVAR_SERVER_INFO, "Scales self-inflicted damage (rocket splash, grenade splash, etc)");
#if G_GAMEPLAY
  g_selfKnockback = gi.AddCvar("g_selfKnockback", "1", CVAR_SERVER_INFO, "Scales self-inflicted knockback (rocket jump, plasma climb, etc)");
#endif
  g_showAttackerStats = gi.AddCvar("g_showAttackerStats", "0", CVAR_SERVER_INFO, "Allows can see their attackers' health and armor when they die.");
#if G_GAMEPLAY
  g_spawnFarthest = gi.AddCvar("g_spawnFarthest", "1", CVAR_SERVER_INFO, NULL);
#endif
  g_spectatorChat = gi.AddCvar("g_spectatorChat", "1", CVAR_SERVER_INFO, "If enabled, spectators can only talk to other spectators.");
  g_timeLimit = gi.AddCvar("g_timeLimit", "default", CVAR_SERVER_INFO, "The time limit per level in minutes: \"default\" defers to the level, else the game's own.");
#if G_WEAPONS
  g_weaponRespawnTime = gi.AddCvar("g_weaponRespawnTime", "5", CVAR_SERVER_INFO, "Weapon respawn interval in seconds.");
  g_weaponStay = gi.AddCvar("g_weaponStay", "0", CVAR_SERVER_INFO, "If enabled, weapons will remain when picked up rather than respawn with delay.");
#endif

  G_Ai_Init();

  // fix the cvar string itself before anything runs, so e.g. a ctf server
  // started with "+set g_gameplay arena" advertises "team_deathmatch" from the
  // first frame rather than whatever garbage/unsupported value it was started
  // with; the level's own gameplay resolution (G_worldspawn) is unaffected
  G_CoerceGamePlay();

  // set these to false to avoid spurious game restarts and alerts on init
      g_cheats->modified =
#if G_GAMEPLAY
      g_fragLimit->modified =
#endif
      g_friendlyFire->modified =
#if G_GAMEPLAY
      g_gameplay->modified =
#endif
#if G_WALKING
      g_gravity->modified =
#endif
      g_numTeams->modified =
      g_selfDamage->modified =
#if G_GAMEPLAY
      g_selfKnockback->modified =
#endif
      g_timeLimit->modified =
#if G_WEAPONS
      g_weaponStay->modified = false;
#else
      false;
#endif

  // add game-specific server console commands
  gi.AddCmd("mute", G_Mute_f, CMD_GAME, "Prevent a client from talking");
  gi.AddCmd("unmute", G_Mute_f, CMD_GAME, "Allow a muted client to talk again");
  gi.AddCmd("restart", G_Restart_f, CMD_GAME, "Force the game to restart");
#if G_PICKUPS
  gi.AddCmd("giveAi", G_GiveAiServer_f, CMD_GAME, "Give items to every bot, as give does");
#endif

  gi.Print("Game module initialized\n");
}

/**
 * @brief Shuts down the game module. This is called when the game is unloaded
 * (complements `G_Init`).
 */
void G_Shutdown(void) {

  gi.Print("Game module shutdown...\n");

  G_Module_Shutdown();

  G_Ai_Shutdown();

  gameLevel.frags = release(gameLevel.frags);

#if defined(G_CTF)
  gameLevel.captures = release(gameLevel.captures);
#endif

  gi.FreeTag(MEM_TAG_GAME_LEVEL);
  gi.FreeTag(MEM_TAG_GAME);
}

/**
 * @brief Handles clock and countdown timers for the current level.
 */
void G_RunTimers(void) {
  uint32_t time = gameLevel.time;

  if (gameLevel.timeLimit) { // check timeLimit
    if (time >= (uint32_t) gameLevel.timeLimit) {
      gi.BroadcastPrint(PRINT_HIGH, "Time limit hit\n");
      G_EndLevel();
      return;
    }
    time = gameLevel.timeLimit - gameLevel.time; // count down
  }

  if (gameLevel.frameNum % QUETOO_TICK_RATE == 0) { // send time updates once per second
    gi.SetConfigString(CS_TIME, G_FormatTime(time));

    const uint32_t seconds = gameLevel.time / 1000;
    gi.SetConfigString(CS_TIME_UP, va("%2u:%02u", seconds / 60, seconds % 60));

#if G_PICKUPS
    G_RunItemTimers();
#endif
  }
}

/**
 * @brief This is the entry point responsible for aligning the server and game module.
 * The server resolves this symbol upon successfully loading the game library,
 * and invokes it. We're responsible for copying the import structure so that
 * we can call back into the server, and returning a populated game export
 * structure.
 */
GameExport *G_LoadGame(GameImport *import) {

  gi = *import;

  sv_minClients = gi.GetCvar("sv_minClients");
  sv_maxClients = gi.GetCvar("sv_maxClients");
  sv_maxEntities = gi.GetCvar("sv_maxEntities");
  sv_hostname = gi.GetCvar("sv_hostname");
  sv_practice = gi.GetCvar("sv_practice");

  dedicated = gi.GetCvar("dedicated");
  editor = gi.GetCvar("editor");

  memset(&ge, 0, sizeof(ge));

  ge.apiVersion = GAME_API_VERSION;
  ge.protocol = PROTOCOL_MINOR;
  ge.cgame = GAME_NAME;

  ge.Init = G_Init;
  ge.Shutdown = G_Shutdown;
  ge.SpawnEntities = G_SpawnEntities;
  ge.SpawnEditorEntity = G_SpawnEditorEntity;
  ge.FreeEditorEntity = G_FreeEditorEntity;
  ge.ClientThink = G_ClientThink;
  ge.ClientConnect = G_ClientConnect;
  ge.ClientUserInfoChanged = G_ClientUserInfoChanged;
  ge.ClientDisconnect = G_ClientDisconnect;
  ge.ClientBegin = G_ClientBegin;
  ge.ClientCanHearVoice = G_ClientCanHearVoice;
  ge.ClientCommand = G_ClientCommand;

  ge.Frame = G_Frame;

  ge.GameName = G_GameName;

  return &ge;
}
