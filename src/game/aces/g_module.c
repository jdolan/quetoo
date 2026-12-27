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

#include "g_aces.h"

/**
 * @file
 * @brief The aces game module's wiring: the teams that it flies for, and the hooks that it installs
 * over the common game's, each of which calls the one it replaced, through `gamePrevious`. What each
 * hook does is in the `g_aces_<topic>.c` that it belongs to.
 */

/**
 * @see g_aces.h
 */
GameAcesHooks gamePrevious;

static bool installed;

/**
 * @brief Module initialization and hook registration.
 */
void G_Module_Init(void) {

  // the first two teams are the war's, each from its own end of a map: the Entente in blue, and the
  // Central Powers in red, whatever the teams are called elsewhere. A pilot wears no team colours
  // (G_TEAM_COLORS), but the shirt is the team's colour on the scoreboard, sent by G_SetTeamNames
  GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

  Str_Copy(entente->name, "Entente", sizeof(entente->name));
  entente->color = TEAM_COLOR_BLUE;
  entente->shirt = Color4f(0.f, 0.f, 1.f, 1.f);

  Str_Copy(central->name, "Central Powers", sizeof(central->name));
  central->color = TEAM_COLOR_RED;
  central->shirt = Color4f(1.f, 0.f, 0.f, 1.f);

  G_InitLevelSettings();

  // G_Init runs on every server initialization, and the module is not always
  // unloaded in between, so installing twice would point gamePrevious at ourselves.
  if (!installed) {
    installed = true;

    gamePrevious.PrepareMove = G_PrepareMove;
    G_PrepareMove = G_PrepareMove_Aces;

    gamePrevious.PrepareSpawn = G_PrepareSpawn;
    G_PrepareSpawn = G_PrepareSpawn_Aces;

    gamePrevious.FrameDidEnd = G_FrameDidEnd;
    G_FrameDidEnd = G_FrameDidEnd_Aces;

    gamePrevious.ClientDidMove = G_ClientDidMove;
    G_ClientDidMove = G_ClientDidMove_Aces;

    gamePrevious.WriteStats = G_WriteStats;
    G_WriteStats = G_WriteStats_Aces;

    G_WriteItemStats = G_WriteItemStats_Aces;

    gamePrevious.WriteScore = G_WriteScore;
    G_WriteScore = G_WriteScore_Aces;

    gamePrevious.WriteTeamScore = G_WriteTeamScore;
    G_WriteTeamScore = G_WriteTeamScore_Aces;

    gamePrevious.ClientWillResetStats = G_ClientWillResetStats;
    G_ClientWillResetStats = G_ClientWillResetStats_Aces;

    gamePrevious.WeaponName = G_WeaponName;
    G_WeaponName = G_WeaponName_Aces;

    gamePrevious.ClientDidResetStats = G_ClientDidResetStats;
    G_ClientDidResetStats = G_ClientDidResetStats_Aces;

    gamePrevious.LocateDamage = G_LocateDamage;
    G_LocateDamage = G_LocateDamage_Aces;

    gamePrevious.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Aces;

    gamePrevious.LevelWillSpawn = G_LevelWillSpawn;
    G_LevelWillSpawn = G_LevelWillSpawn_Aces;

    gamePrevious.CheckCvars = G_CheckCvars;
    G_CheckCvars = G_CheckCvars_Aces;

    G_DefaultSun = G_DefaultSun_Aces;

    G_CheckWinner = G_CheckWinner_Aces;

    G_FormatTeamState = G_FormatTeamState_Aces;

    G_InitMedia = G_InitMedia_Aces;

    gamePrevious.InitItem = G_InitItem;
    G_InitItem = G_InitItem_Aces;

    gamePrevious.InitEntity = G_InitEntity;
    G_InitEntity = G_InitEntity_Aces;

    gamePrevious.HandleClientCommand = G_HandleClientCommand;
    G_HandleClientCommand = G_HandleClientCommand_Aces;

    gamePrevious.ClientWillThink = G_ClientWillThink;
    G_ClientWillThink = G_ClientWillThink_Aces;

    G_ClientLeaveBody = G_ClientLeaveBody_Aces;

    G_AutoJoin = G_AutoJoin_Aces;

    G_ClientAnnounced = G_ClientAnnounced_Aces;

    G_ClientSpawnEffect = G_ClientSpawnEffect_Aces;

    G_ClientPainEffect = G_ClientPainEffect_Aces;

    G_ClientRequestTeam = G_ClientRequestTeam_Aces;

    G_ClientInfo = G_ClientInfo_Aces;

    gamePrevious.ClientWillChangeUserInfo = G_ClientWillChangeUserInfo;
    G_ClientWillChangeUserInfo = G_ClientWillChangeUserInfo_Aces;

    gamePrevious.ClientDidChangeUserInfo = G_ClientDidChangeUserInfo;
    G_ClientDidChangeUserInfo = G_ClientDidChangeUserInfo_Aces;

    G_ClientKiller = G_ClientKiller_Aces;

    gamePrevious.ClientScoreKill = G_ClientScoreKill;
    G_ClientScoreKill = G_ClientScoreKill_Aces;

    gamePrevious.FormatObituary = G_FormatObituary;
    G_FormatObituary = G_FormatObituary_Aces;

    gamePrevious.ClientWillDisconnect = G_ClientWillDisconnect;
    G_ClientWillDisconnect = G_ClientWillDisconnect_Aces;

    G_Ai_PrepareCommand = G_Ai_PrepareCommand_Aces;
    G_Ai_RosterFlies = G_Ai_RosterFlies_Aces;

    gamePrevious.DrawRoster = G_Ai_DrawRoster;
    G_Ai_DrawRoster = G_Ai_DrawRoster_Aces;
    G_Ai_ReservedClients = G_Flight_ReservedClients;

    G_InitInventory = G_InitInventory_Aces;

    G_ClientWorldAngles = G_ClientWorldAngles_Aces;
    G_ClientAnimation = G_ClientAnimation_Aces;
  }
}

/**
 * @brief Module shutdown.
 */
void G_Module_Shutdown(void) {
}
