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

#include "cg_local.h"

Cvar *cg_chatLines;
Cvar *cg_chatTime;
Cvar *cg_notifyLines;
Cvar *cg_notifyTime;

CGameHudState cgameHudState;

/**
 * @brief Parses a center print message from the server into the center print state.
 */
void Cg_ParseCenterPrint(void) {
  char *c, *out, *line;

  memset(&cgameState.centerPrint, 0, sizeof(cgameState.centerPrint));

  c = cgi.ReadString();

  line = cgameState.centerPrint.lines[0];
  out = line;

  while (*c && cgameState.centerPrint.numLines < CG_CENTER_PRINT_LINES - 1) {

    if (*c == '\n') {
      line += MAX_STRING_CHARS;
      out = line;
      cgameState.centerPrint.numLines++;
      c++;
      continue;
    }

    *out++ = *c++;
  }

  cgameState.centerPrint.numLines++;
  cgameState.centerPrint.time = cgi.client->unclampedTime + 3000;
}

/**
 * @brief Issues a use command for the pending selected weapon if the selection timer has expired.
 */
bool Cg_AttemptSelectWeapon(const PlayerState *ps) {

  cgameHudState.weapon.time = 0;

  if (!ps->stats[STAT_SPECTATOR] &&
    cgameHudState.weapon.bit != -1) {

    if (cgameHudState.weapon.bit != Cg_ActiveWeapon(ps)) {
      const char *classname = gameItemDefs[cgameWeapons[cgameHudState.weapon.bit].tag].classname;
      cgi.Cbuf(va("use %s\n", classname));

#if G_WEAPONS
      cgameHudState.weapon.time = cgi.client->unclampedTime + cg_selectWeaponInterval->integer;
      cgameHudState.weapon.barTime = cgi.client->unclampedTime + cg_selectWeaponInterval->integer;
#endif

      return true;
    }

    cgameHudState.weapon.bit = -1;
    return true;
  }

  return false;
}

/**
 * @brief Remembers the weapon held before the active one, for `cg_weaponLast`.
 * @remarks A spectator's and a demo's `STAT_WEAPON` belong to the player in view, not to us.
 */
void Cg_TrackWeapon(const PlayerState *ps) {

  if (cgi.client->demoServer || ps->stats[STAT_SPECTATOR] || ps->stats[STAT_CHASE]) {
    return;
  }

  const int16_t active = Cg_ActiveWeapon(ps);
  if (active == WEAPON_SELECT_OFF || active == cgameHudState.weapon.current) {
    return;
  }

  cgameHudState.weapon.last = cgameHudState.weapon.current;
  cgameHudState.weapon.current = active;
}

/**
 * @brief Opens the chat input, for the team when asked; the ChatView takes it from there.
 */
static void Cg_MessageMode(bool team) {

  cgameHudState.chat.team = team;

  cgi.SetKeyDest(KEY_CHAT);
}

/**
 * @brief Console command handler to open the chat input.
 */
static void Cg_MessageMode_f(void) {
  Cg_MessageMode(false);
}

/**
 * @brief Console command handler to open the team chat input.
 */
static void Cg_MessageMode2_f(void) {
  Cg_MessageMode(true);
}

/**
 * @brief Registers HUD console commands and initializes HUD-related console variables.
 */
void Cg_InitHud(void) {
#if G_WEAPONS
  Cg_InitWeapon();
#endif
  cgi.AddCmd("cg_messageMode", Cg_MessageMode_f, CMD_CGAME, "Open the chat input");
  cgi.AddCmd("cg_messageMode2", Cg_MessageMode2_f, CMD_CGAME, "Open the team chat input");

  cg_chatLines = cgi.AddCvar("cg_chatLines", "4", CVAR_ARCHIVE, "How many chat lines to show on the HUD, 0 disables");
  cg_chatTime = cgi.AddCvar("cg_chatTime", "10.0", CVAR_ARCHIVE, "How long, in seconds, chat lines stay on the HUD");
  cg_notifyLines = cgi.AddCvar("cg_notifyLines", "3", CVAR_ARCHIVE, "How many console lines to show on the HUD, 0 disables");
  cg_notifyTime = cgi.AddCvar("cg_notifyTime", "3.0", CVAR_ARCHIVE, "How long, in seconds, console lines stay on the HUD");
}

/**
 * @brief Loads the HUD's per-level media: today, the inventory cache.
 */
void Cg_LoadHudMedia(void) {
  Cg_InitInventory();
}

/**
 * @brief Clear HUD-related state.
 */
void Cg_ClearHud(void) {
  memset(&cgameHudState, 0, sizeof(cgameHudState));

  cgameHudState.weapon.bit = WEAPON_SELECT_OFF;
  cgameHudState.weapon.current = WEAPON_SELECT_OFF;
  cgameHudState.weapon.last = WEAPON_SELECT_OFF;
  cgameHudState.clearTime = (uint32_t) SDL_GetTicks();
}
