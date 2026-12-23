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

#if defined(__CG_LOCAL_H__)
/**
 * @brief Reads again the configuration strings that the client game keeps its own state for.
 * @details The server sends a configuration string only when it changes, and a reload of the
 * module, as `r_restart` does, starts that state over, so the team colors went black.
 */
void Cg_LoadConfigStrings(void);
const GamePlay *Cg_ListGamePlays(size_t *count);
void Cg_LoadGameInfo(GameInfo *info, const char *game, const char *dir);

#if defined(G_HOOK)
float Cg_GetHookPullSpeed(void);
#endif

/**
 * @brief The world units in a metre by default, a unit being about an inch.
 */
#define CG_UNITS_PER_METRE UNITS_PER_METRE

/**
 * @brief The world units in a metre, CG_UNITS_PER_METRE unless the module's world is built to
 * another scale, as aces's is, a unit to a metre, which it sets in Cg_Module_Init.
 */
extern float cgameUnitsPerMetre;

/**
 * @brief The distances, in world units, within which a sound is at full volume and beyond which it
 * is silent, or 0 for the default's at the module's scale. A module sets them in Cg_Module_Init.
 */
extern float cgameSoundReference, cgameSoundMax;

/**
 * @brief The nearest and the furthest, in world units, that the follow camera stands from its
 * subject, or 0 for the defaults, which suit a person. A module whose players are larger, or
 * faster, sets them in Cg_Module_Init.
 */
extern float cgameFollowNear, cgameFollowFar;

extern Cvar *cg_addAtmospheric;
extern Cvar *cg_addDecals;
extern Cvar *cg_addEntities;
extern Cvar *cg_addFlares;
extern Cvar *cg_addLights;
extern Cvar *cg_addSprites;
extern Cvar *cg_addWeather;
#if !defined(G_ACES)
extern Cvar *cg_bob;
#endif
extern Cvar *cg_drawBlend;
extern Cvar *cg_drawBlendDamage;
extern Cvar *cg_drawBlendLiquid;
#if !defined(G_ACES)
extern Cvar *cg_drawBlendPickup;
extern Cvar *cg_drawBlendPowerup;
extern Cvar *cg_drawCrosshair;
extern Cvar *cg_drawCrosshairAlpha;
extern Cvar *cg_drawCrosshairColor;
extern Cvar *cg_drawCrosshairHealth;
extern Cvar *cg_drawCrosshairPulse;
extern Cvar *cg_drawCrosshairScale;
#endif
extern Cvar *cg_drawDiagnostics;
extern Cvar *cg_drawFps;
extern Cvar *cg_drawHud;
#if !defined(G_ACES)
extern Cvar *cg_drawItemTimers;
extern Cvar *cg_drawNav;
#endif
extern Cvar *cg_drawPing;
extern Cvar *cg_drawPingWarn;
#if !defined(G_ACES)
extern Cvar *cg_hud;
#endif
extern Cvar *cg_drawTargetName;
extern Cvar *cg_drawTime;
#if !defined(G_ACES)
extern Cvar *cg_drawWeapon;
extern Cvar *cg_drawWeaponAlpha;
extern Cvar *cg_drawWeaponBob;
extern Cvar *cg_drawWeaponX;
extern Cvar *cg_drawWeaponY;
extern Cvar *cg_drawWeaponZ;
extern Cvar *cg_drawVitalsPulse;
extern Cvar *cg_entityBob;
extern Cvar *cg_entityRotate;
#endif
extern Cvar *cg_forceSkin;
extern Cvar *cg_fov;
extern Cvar *cg_fovZoomMin;
extern Cvar *cg_fovZoomMax;
extern Cvar *cg_fovInterpolate;
extern Cvar *cg_zoomSpeed;
extern Cvar *cg_hitSound;
extern Cvar *cg_predict;
extern Cvar *cg_quickJoinMaxPing;
extern Cvar *cg_quickJoinMinClients;
extern Cvar *cg_spritePhysics;
extern Cvar *cg_cameraMode;
extern Cvar *cg_thirdPerson;
extern Cvar *cg_thirdPersonX;
extern Cvar *cg_thirdPersonY;
extern Cvar *cg_thirdPersonZ;
extern Cvar *cg_thirdPersonPitch;
extern Cvar *cg_thirdPersonYaw;

#if !defined(G_ACES)
extern Cvar *cg_autoSwitch;
#endif
extern Cvar *cg_color;
#if !defined(G_ACES)
extern Cvar *cg_hand;
#endif
extern Cvar *cg_helmet;
#if defined(G_HOOK)
extern Cvar *cg_hookStyle;
#endif
extern Cvar *cg_pants;
extern Cvar *cg_shirt;
extern Cvar *cg_skin;

extern CGameImport cgi;

CGAME_EXPORT CGameExport *Cg_LoadCgame(CGameImport *import);
CGAME_EXPORT const char *Cg_Product(void);
CGAME_EXPORT const char *Cg_MenuMusic(void);

#endif
