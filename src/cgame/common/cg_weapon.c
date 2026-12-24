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

Cvar *cg_selectWeaponAlpha;
Cvar *cg_selectWeaponDelay;
Cvar *cg_selectWeaponFade;
Cvar *cg_selectWeaponInterval;
static Cvar *cg_drawWeapon;
static Cvar *cg_drawWeaponAlpha;
static Cvar *cg_drawWeaponBob;
static Cvar *cg_drawWeaponX;
static Cvar *cg_drawWeaponY;
static Cvar *cg_drawWeaponZ;
static Cvar *cg_hand;

/**
 * @brief Adds weapon bob due to running, walking, crouching, etc.
 */
static void Cg_WeaponBob(const PlayerState *ps, Vec3 *offset, Vec3 *angles) {
  const Vec3 bob = MakeVec3(0.2f, 0.4f, 0.2f);

  *offset = Vec3_Fmaf(*offset, cgameView.bob, bob);
  *angles = Vec3_Add(*angles, MakeVec3(0.f, 1.5f * cgameView.bob, 0.f));
}

/**
 * @brief Calculates a kick offset and angles based on our player's animation state.
 */
static void Cg_WeaponOffset(ClientEntity *ent, Vec3 *offset, Vec3 *angles) {

  const Vec3 dropRaiseOffset = MakeVec3(-4.f, -4.f, -4.f);
  const Vec3 dropRaiseAngles = MakeVec3(25.f, -35.f, 2.f);

  const Vec3 kickOffset = MakeVec3(-6.f, 0.f, 0.f);
  const Vec3 kickAngles = MakeVec3(-2.f, 0.f, 0.f);

  *offset = Vec3_Zero();
  *angles = Vec3_Zero();

  if (ent->animation1.animation == ANIM_TORSO_DROP) {
    *offset = Vec3_Fmaf(*offset, ent->animation1.fraction, dropRaiseOffset);
    *angles = Vec3_Scale(dropRaiseAngles, ent->animation1.fraction);
  } else if (ent->animation1.animation == ANIM_TORSO_RAISE) {
    *offset = Vec3_Fmaf(*offset, 1.f - ent->animation1.fraction, dropRaiseOffset);
    *angles = Vec3_Scale(dropRaiseAngles, 1.f - ent->animation1.fraction);
  } else if (ent->animation1.animation == ANIM_TORSO_ATTACK1) {
    *offset = Vec3_Fmaf(*offset, 1.f - ent->animation1.fraction, kickOffset);
    *angles = Vec3_Scale(kickAngles, 1.f - ent->animation1.fraction);
  }

#if G_WALKING
  *offset = Vec3_Scale(*offset, cg_bob->value);
  *angles = Vec3_Scale(*angles, cg_bob->value);
#endif

  *offset = Vec3_Add(*offset, MakeVec3(cg_drawWeaponX->value, cg_drawWeaponY->value, cg_drawWeaponZ->value));
}

/**
 * @brief Periodically calculates the player's velocity, and interpolates it
 * over a small interval to smooth out rapid changes.
 */
static void Cg_SpeedModulus(const PlayerState *ps, Vec3 *offset) {
  static Vec3 oldSpeed, new_speed;
  static uint32_t time;

  if (cgi.client->unclampedTime < time) {
    time = 0;

    oldSpeed = Vec3_Zero();
    new_speed = Vec3_Zero();
  }

  Vec3 speed;

  const uint32_t delta = cgi.client->unclampedTime - time;
  if (delta < 100) {
    const float lerp = delta / 100.f;

    speed.x = oldSpeed.x + lerp * (new_speed.x - oldSpeed.x);
    speed.y = oldSpeed.y + lerp * (new_speed.y - oldSpeed.y);
    speed.z = oldSpeed.z + lerp * (new_speed.z - oldSpeed.z);
  } else {
    oldSpeed = new_speed;

    new_speed.x = -Clampf(ps->pmState.velocity.x / 200.f, -1.f, 1.f);
    new_speed.y = -Clampf(ps->pmState.velocity.y / 200.f, -1.f, 1.f);
    new_speed.z = -Clampf(ps->pmState.velocity.z / 200.f, -.3f, 1.f);

    speed = oldSpeed;

    time = cgi.client->unclampedTime;
  }

  if (cg_drawWeaponBob->modified) {
    cg_drawWeaponBob->value = Clampf(cg_drawWeaponBob->value, 0.0, 2.0);
    cg_drawWeaponBob->modified = false;
  }

  *offset = Vec3_Scale(speed, cg_drawWeaponBob->value);
}

/**
 * @brief Adds the first-person weapon model to the view.
 */
void Cg_AddWeapon(ClientEntity *ent, RenderEntity *self) {
  static RenderEntity w;
  Vec3 offset, angles;
  Vec3 velocity;

  const PlayerState *ps = &cgi.client->frame.ps;

  if (!cg_drawWeapon->value) {
    return;
  }

  if (cgi.client->thirdPerson) {
    return;
  }

  if (ps->stats[STAT_HEALTH] <= 0) {
    return; // dead
  }

  if (ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE]) {
    return; // spectating
  }

  if (cgi.client->demoServer && cgameState.spectate.detached) {
    return; // the camera has left the recorded player behind, and their weapon with it
  }

  const int16_t tag = ps->stats[STAT_WEAPON] & 0xFF;
  if (tag < WEAPON_FIRST || tag >= WEAPON_LAST) {
    return; // no weapon, e.g. level intermission
  }
  const int16_t active = tag - WEAPON_FIRST;

  memset(&w, 0, sizeof(w));

  w.origin = cgi.view->origin;

  Cg_WeaponOffset(ent, &offset, &angles);
  Cg_WeaponBob(ps, &offset, &angles);
  Cg_SpeedModulus(ps, &velocity);

  w.origin = Vec3_Add(w.origin, velocity);

  w.model = cgameWeapons[active].model;

  if (!w.model) {
    return; // a weapon without a model, such as an aircraft's guns, is not held in view
  }

  if (cgameWeapons[active].tag < WEAPON_QUAKE_SHOTGUN ||
      cgameWeapons[active].tag > WEAPON_QUAKE_THUNDERBOLT) {
    switch (cg_hand->integer) {
      case HAND_LEFT:
        offset.y -= 5.f;
        break;
      case HAND_RIGHT:
        offset.y += 5.f;
        break;
      default:
        break;
    }
  }

  w.origin = Vec3_Fmaf(w.origin, offset.z, cgi.view->up);
  w.origin = Vec3_Fmaf(w.origin, offset.y, cgi.view->right);
  w.origin = Vec3_Fmaf(w.origin, offset.x, cgi.view->forward);

  w.angles = Vec3_Add(cgi.view->angles, angles);

  w.effects = EF_WEAPON | EF_NO_SHADOW;

  w.color = MakeVec4(1.0, 1.0, 1.0, 1.0);

  if (cg_drawWeaponAlpha->value < 1.0) {
    w.effects |= EF_BLEND;
    w.color.w = cg_drawWeaponAlpha->value;
  }

  w.effects |= self->effects & EF_SHELL;
  w.shell = self->shell;

  if (self->effects & EF_INVISIBILITY) {
    w.effects |= EF_BLEND | EF_NO_SHADOW;
    w.color = MakeVec4(1.f, 1.f, 1.f, 0.f);
  }

  w.absBounds = Box3_FromCenterSize(cgi.view->origin, MakeVec3(16.f, 16.f, 16.f));

  w.lerp = w.scale = 1.0;

  RenderEntity *weapon = cgi.AddEntity(cgi.view, &w);

  CGameClientInfo *ci = &cgameState.clients[cgi.client->frame.ps.client];

  Vec3 weaponOrigin;
  Mat4_Vectors(weapon->matrix, NULL, NULL, NULL, &weaponOrigin);

  const Vec3 cfgMuzzle = weapon->model->mesh ? weapon->model->mesh->config.view.muzzle : Vec3_Zero();
  if (!Vec3_Equal(cfgMuzzle, Vec3_Zero())) {
    ci->weaponMuzzle = Mat4_Transform(weapon->matrix, cfgMuzzle);
  } else {
    ci->weaponMuzzle = weaponOrigin;
  }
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

      cgameHudState.weapon.time = cgi.client->unclampedTime + cg_selectWeaponInterval->integer;
      cgameHudState.weapon.barTime = cgi.client->unclampedTime + cg_selectWeaponInterval->integer;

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
 * @brief Scrolls the weapon selection bar forward or backward by one weapon slot.
 */
static void Cg_SelectWeapon(const int8_t dir) {
  const PlayerState *ps = &cgi.client->frame.ps;

  if (cgi.client->demoServer) {
    return; // a demo holds one player: there is nobody to scan to, and the weapon they had
            // selected is theirs rather than the viewer's to change
  }

  if (ps->stats[STAT_SPECTATOR] || ps->pmState.type == PM_DEAD) {

    // not gated on STAT_CHASE: stepping to another target while detached acquires one, which is
    // how a free-flying spectator lands back on a player
    if (dir == 1) {
      cgi.Cbuf("chaseNext");
    } else {
      cgi.Cbuf("chasePrevious");
    }

    return;
  }

  bool has[WEAPON_TOTAL] = { false };
  for (int32_t i = 0; i < WEAPON_TOTAL; i++) {
    has[i] = ps->inventory[WEAPON_FIRST + i] > 0;
  }

  int16_t bit = cgameHudState.weapon.bit;
  if (bit < 0 || bit >= WEAPON_TOTAL || !has[bit]) {
    const int16_t currentTag = ps->stats[STAT_WEAPON] & 0xFF;
    if (currentTag >= WEAPON_FIRST && currentTag < WEAPON_LAST) {
      bit = currentTag - WEAPON_FIRST;
    } else {
      bit = WEAPON_SELECT_OFF;
    }
  }

  for (int32_t i = 0; i < WEAPON_TOTAL; i++) {

    bit += dir;

    if (bit < 0) {
      bit = WEAPON_TOTAL - 1;
    } else if (bit >= WEAPON_TOTAL) {
      bit = 0;
    }

    if (has[bit]) {
      cgameHudState.weapon.bit = bit;
      cgameHudState.weapon.time = cgi.client->unclampedTime + cg_selectWeaponDelay->integer;
      cgameHudState.weapon.barTime = cgi.client->unclampedTime + cg_selectWeaponInterval->integer;
      return;
    }
  }

  // should never happen
  cgameHudState.weapon.bit = WEAPON_SELECT_OFF;
}

/**
 * @brief Ensures the currently selected weapon tag refers to a weapon the player actually carries.
 */
static void Cg_ValidateSelectedWeapon(const PlayerState *ps) {

  // if we were off, start from our current weapon.
  if (cgameHudState.weapon.bit == WEAPON_SELECT_OFF) {
    cgameHudState.weapon.bit = Cg_ActiveWeapon(ps);
    return;
  }

  // see if we have this weapon
  if (cgameHudState.weapon.has[cgameHudState.weapon.bit]) {
    return; // got it
  }

  // nope, so pick the closest one we have
  for (int32_t i = 2; i < WEAPON_TOTAL * 2; i++) {
    int32_t offset = (int32_t) (((i & 1) ? -i : i) / 2);
    int32_t id = cgameHudState.weapon.bit + offset;

    if (id < 0 || id >= WEAPON_TOTAL) {
      continue;
    }

    if (cgameHudState.weapon.has[id]) {
      cgameHudState.weapon.bit = id;
      return;
    }
  }

  // should never happen
  cgameHudState.weapon.bit = WEAPON_SELECT_OFF;
}

/**
 * @brief Advances the weapon selection state for the frame.
 * @param ps The player state.
 * @param alpha The weapon bar opacity to return, fading over `cg_selectWeaponFade`.
 * @return Whether the weapon bar is shown.
 */
bool Cg_UpdateSelectWeapon(const PlayerState *ps, float *alpha) {

  *alpha = 0.f;

  // spectator/dead
  if (!Cg_HasWeapon(ps) || ps->pmState.type == PM_DEAD) {
    cgameHudState.weapon.bit = -1;
    cgameHudState.weapon.time = 0;
    cgameHudState.weapon.barTime = 0;
    cgameHudState.weapon.usedBit = 0;
    return false;
  }

  // rebuild weapon availability from inventory every frame
  cgameHudState.weapon.num = 0;

  for (int32_t i = 0; i < WEAPON_TOTAL; i++) {
    cgameHudState.weapon.has[i] = ps->inventory[WEAPON_FIRST + i] > 0;

    if (cgameHudState.weapon.has[i]) {
      cgameHudState.weapon.num++;
    }
  }

  if (!cgameHudState.weapon.num) {
    cgameHudState.weapon.bit = -1;
    cgameHudState.weapon.time = 0;
    cgameHudState.weapon.barTime = 0;
    cgameHudState.weapon.usedBit = 0;
    return false;
  }

  const int16_t switching = ((ps->stats[STAT_WEAPON] >> 8) & 0xFF);

  if (cgameHudState.weapon.usedBit != switching) {
    cgameHudState.weapon.usedBit = switching;

    if (cgameHudState.weapon.usedBit && !ps->stats[STAT_SPECTATOR]) {

      // we changed weapons without using scrolly, show it for a bit
      cgameHudState.weapon.bit = cgameHudState.weapon.usedBit - 1;
      cgameHudState.weapon.time = cgi.client->unclampedTime + cg_selectWeaponInterval->integer;
      cgameHudState.weapon.barTime = cgi.client->unclampedTime + cg_selectWeaponInterval->integer;
    }
  }

  // not changing or ran out of time
  if (cgameHudState.weapon.time <= cgi.client->unclampedTime) {
    Cg_AttemptSelectWeapon(ps);

    if (cgameHudState.weapon.time <= cgi.client->unclampedTime) {
      return false;
    }
  }

  // figure out weapon.bit
  Cg_ValidateSelectedWeapon(ps);

  if (cg_selectWeaponFade->modified || cg_selectWeaponInterval->modified) {
    cg_selectWeaponFade->modified = false;
    cg_selectWeaponInterval->modified = false;

    cg_selectWeaponFade->value = Clampf(cg_selectWeaponFade->value, 0.f, cg_selectWeaponInterval->value);
  }

  const int32_t delta = cgameHudState.weapon.barTime - cgi.client->unclampedTime;
  if (cg_selectWeaponFade->integer > 0) {
    *alpha = Clampf(delta / (float) cg_selectWeaponFade->integer, 0.f, 1.f);
  } else {
    *alpha = 1.f;
  }

  return true;
}

/**
 * @brief Console command handler to select the previous weapon in the weapon bar.
 */
static void Cg_Weapon_Prev_f(void) {
  Cg_SelectWeapon(-1);
}

/**
 * @brief Console command handler to select the next weapon in the weapon bar.
 */
static void Cg_Weapon_Next_f(void) {
  Cg_SelectWeapon(1);
}

/**
 * @brief Console command handler to switch back to the previously held weapon.
 */
static void Cg_Weapon_Last_f(void) {
  const PlayerState *ps = &cgi.client->frame.ps;

  const int16_t last = cgameHudState.weapon.last;
  if (last == WEAPON_SELECT_OFF || ps->stats[STAT_SPECTATOR] || ps->pmState.type == PM_DEAD) {
    return;
  }

  const GameItemTag tag = cgameWeapons[last].tag;
  if (!ps->inventory[tag]) {
    return;
  }

  cgi.Cbuf(va("use %s\n", gameItemDefs[tag].classname));
}

/**
 * @brief Registers the weapon bar's console commands and variables, and the view weapon's.
 */
void Cg_InitWeapon(void) {
  cgi.AddCmd("cg_weaponNext", Cg_Weapon_Next_f, CMD_CGAME,
         "Open the weapon bar to the next weapon. In chasecam, switches to next target.");
  cgi.AddCmd("cg_weaponPrevious", Cg_Weapon_Prev_f, CMD_CGAME,
         "Open the weapon bar to the previous weapon. In chasecam, switches to previous target.");
  cgi.AddCmd("cg_weaponLast", Cg_Weapon_Last_f, CMD_CGAME, "Switch back to the previously held weapon.");

  cg_selectWeaponAlpha = cgi.AddCvar("cg_selectWeaponAlpha", "0.5", CVAR_ARCHIVE,
                     "The opacity of unselected weapons in the weapon bar.");
  cg_selectWeaponDelay = cgi.AddCvar("cg_selectWeaponDelay", "250", CVAR_ARCHIVE,
                     "The amount of time, in milliseconds, to wait between changing weapons in the scroll view.");
  cg_selectWeaponFade = cgi.AddCvar("cg_selectWeaponFade", "200", CVAR_ARCHIVE,
                     "The amount of time, in milliseconds, for the weapon bar to fade in or out.");
  cg_selectWeaponInterval = cgi.AddCvar("cg_selectWeaponInterval", "750", CVAR_ARCHIVE,
                      "The amount of time, in milliseconds, to show the weapon bar after changing weapons.");

  cg_drawWeapon = cgi.AddCvar("cg_drawWeapon", "1", CVAR_ARCHIVE, "Toggle drawing of the weapon model.");
  cg_drawWeaponAlpha = cgi.AddCvar("cg_drawWeaponAlpha", "1", CVAR_ARCHIVE, "The alpha transparency for drawing the weapon model.");
  cg_drawWeaponBob = cgi.AddCvar("cg_drawWeaponBob", "1", CVAR_ARCHIVE, "Scales the weapon model's sway with the player's velocity (0 to 2).");
  cg_drawWeaponX = cgi.AddCvar("cg_drawWeaponX", "0", CVAR_ARCHIVE, "The x offset for drawing the weapon model.");
  cg_drawWeaponY = cgi.AddCvar("cg_drawWeaponY", "0", CVAR_ARCHIVE, "The y offset for drawing the weapon model.");
  cg_drawWeaponZ = cgi.AddCvar("cg_drawWeaponZ", "0", CVAR_ARCHIVE, "The z offset for drawing the weapon model.");
  cg_hand = cgi.AddCvar("hand", "1", CVAR_ARCHIVE | CVAR_USER_INFO, "Controls weapon handedness (center: 0, right: 1, left: 2).");
}
