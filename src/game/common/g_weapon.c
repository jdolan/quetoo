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
#include "bg_pmove.h"

/**
 * @brief Switches the client to a new weapon, animating the deselect/select sequence.
 */
static void G_ChangeWeapon(GameClient *cl, const GameItem *item) {

  if (cl->weapon == NULL) {
    cl->weapon = item;

    if (item) {
      cl->entity->s.model2 = item->modelIndex;

      if (item->def.ammo) {
        cl->ammoIndex = item->def.ammo;
      } else {
        cl->ammoIndex = 0;
      }
    } else {
      cl->entity->s.model2 = 0;
    }

    cl->weaponChangeTime = 0;
    return;
  }

  if (cl->weaponChangeTime > gameLevel.time) {
    return;
  }

  cl->weaponChangeTime = gameLevel.time + 500;

  cl->nextWeapon = item;
  cl->quake2AttackTime = 0;
  cl->quake2AttackFrame = 0;

  cl->weaponFireTime = gameLevel.time + 100; // enable fire
  cl->grenadeHoldTime = 0; // put the pin back in

  if (cl->heldGrenade) {
    G_FreeEntity(cl->heldGrenade);
    cl->heldGrenade = NULL;
  }

  G_SetAnimation(cl, ANIM_TORSO_DROP, true);

  G_MulticastSound(&(const GamePlaySound) {
    .index = gameMedia.sounds.weaponSwitch,
    .entity = cl->entity,
  }, MULTICAST_PHS);
}

/**
 * @brief Switches to a weapon the client has just picked up, as their `autoSwitch` preference allows.
 * @param hadWeapon True if the client already carried the weapon before this pickup.
 */
void G_AutoSwitchWeapon(GameClient *cl, const GameItem *weapon, bool hadWeapon) {

  const uint16_t autoSwitch = cl->persistent.autoSwitch;
  if (autoSwitch == 1) { // switch from starting weapon

    GameItemTag tag;
    switch (gameLevel.items) {
      case ITEMS_QUAKE:
        tag = WEAPON_QUAKE_SHOTGUN;
        break;
      case ITEMS_QUAKE2:
        tag = WEAPON_QUAKE2_BLASTER;
        break;
      default:
        tag = WEAPON_BLASTER;
        break;
    }

    if (cl->weapon == &gameItems[tag]) {
      G_ChangeWeapon(cl, weapon);
    }
  } else if (autoSwitch == 2) { // switch to all
    G_ChangeWeapon(cl, weapon);
  } else if (autoSwitch == 3) { // switch to new
    if (!hadWeapon) {
      G_ChangeWeapon(cl, weapon);
    }
  }
}

/**
 * @brief Gives the client the weapon item if eligible, staying it in place if `g_weaponStay` is set.
 * @return True if the weapon was successfully picked up, false otherwise.
 */
bool G_PickupWeapon(GameClient *cl, GameEntity *ent) {

#if !defined(G_ACES)
  if (g_weaponStay->integer && ent->team == NULL && cl->inventory[ent->item->def.tag]) {
    return false;
  }
#endif

  const int16_t hadWeapon = cl->inventory[ent->item->def.tag];

  // add the weapon to inventory
  cl->inventory[ent->item->def.tag]++;

  const GameItem *ammo = ent->item->def.ammo ? &gameItems[ent->item->def.ammo] : NULL;
  if (ammo) {
    const int16_t *stock = &cl->inventory[ammo->def.tag];

    if (*stock >= ent->health && ent->item->def.tag < WEAPON_QUAKE2_BLASTER) {
      G_AddAmmo(cl, ammo, ent->health / 2);
    } else {
      G_AddAmmo(cl, ammo, ent->health);
    }
  }

  // if this is an map-placed item, not a dropped one
  if (!(ent->spawnFlags & SF_ITEM_DROPPED)) {

    // if weapons stay is disabled, or this is a team weapon, setup respawn
#if !defined(G_ACES)
    if (!g_weaponStay->integer || ent->team) {
      G_SetItemRespawn(ent, SECONDS_TO_MILLIS(g_weaponRespawnTime->value));
    }
#endif
  }

  // auto-switch the weapon if applicable
  G_AutoSwitchWeapon(cl, ent->item, hadWeapon);

  return true;
}

/**
 * @return True if the client has both weapon and ammo, false otherwise.
 */
static bool G_HasWeapon(const GameClient *cl, const GameItem *weapon) {

  if (!cl->inventory[weapon->def.tag]) {
    return false;
  }

  if (weapon->def.ammo && cl->inventory[weapon->def.ammo] < weapon->def.quantity) {
    return false;
  }

  return true;
}

/**
 * @brief Selects the best available weapon for the client, preferring more powerful options.
 */
void G_UseBestWeapon(GameClient *cl) {

  const GameItem *item = NULL;

  for (GameItemTag t = WEAPON_FIRST; t < WEAPON_LAST; t++) {
    const GameItem *weapon = &gameItems[t];

    if (!weapon) {
      continue;
    }

    if (!G_HasWeapon(cl, weapon)) {
      continue;
    }

    if (!item || weapon->def.priority > item->def.priority) {
      item = weapon;
    }
  }

  if (item) {
    G_ChangeWeapon(cl, item);
  }
}

/**
 * @brief Initiates a weapon change to @p item, or toggles back to the previous weapon if already active.
 */
void G_UseWeapon(GameClient *cl, const GameItem *item) {

  // see if we're already using it
  if (item == cl->weapon) {
    return;
  }

  if (item->def.ammo) { // ensure we have ammo

    if (!cl->inventory[item->def.ammo]) {
      gi.ClientPrint(cl, PRINT_HIGH, "Not enough ammo for %s\n", item->def.name);
      return;
    }
  }

  // change to this weapon when down
  G_ChangeWeapon(cl, item);
}

/**
 * @brief Drop the specified weapon if the client has sufficient ammo. Does not remove quantity,
 * that must be handled by the caller.
 */
GameEntity *G_DropWeapon(GameClient *cl, const GameItem *item) {

  if (!item->def.ammo) {
    return NULL;
  }

  const GameItem *ammo = &gameItems[item->def.ammo];
  const uint16_t ammoIndex = item->def.ammo;

  GameEntity *dropped = G_DropItem(cl, item);

  if (dropped) {
    // now adjust dropped ammo quantity to reflect what we actually had available
    if (cl->inventory[ammoIndex] < ammo->def.quantity) {
      dropped->health = cl->inventory[ammoIndex];
    }

    if (dropped->health) {
      G_AddAmmo(cl, ammo, -dropped->health);
    }
  } else {
    G_Debug("Failed to drop %s\n", item->def.name);
  }

  return dropped;
}

/**
 * @brief Toss the currently held weapon when dead.
 */
GameEntity *G_TossWeapon(GameClient *cl) {

  const GameItem *weapon = cl->weapon;

  if (!weapon || !weapon->Drop || !weapon->def.ammo) { // don't drop if not holding
    return NULL;
  }

  const int16_t ammo = cl->inventory[cl->ammoIndex];

  if (!ammo) { // don't drop when out of ammo
    return NULL;
  }

  GameEntity *dropped = G_DropItem(cl, weapon);

  if (dropped) {
    if (dropped->health > ammo) {
      dropped->health = ammo;
    }
  }

  return dropped;
}

#if !defined(G_ACES)
/**
 * @return The backpack mutator mode: 0 for none, 1 to drop the held weapon and all ammo, or 2 to
 * drop every weapon and all ammo. "default" drops the held weapon only for Quake items.
 */
int32_t G_DropBackpackMode(void) {

  if (!Str_CaseCompare(g_dropBackpacks->string, "default")) {
    return gameLevel.items == ITEMS_QUAKE ? 1 : 0;
  }

  return Mini(Maxi(g_dropBackpacks->integer, 0), 2);
}
#endif

/**
 * @brief Drops a backpack holding the client's ammo and weapons, as NetQuake and QuakeWorld do.
 * @param allWeapons If true, every weapon the client owns is dropped, and not just the held one.
 * @return The backpack entity, or NULL if the client has no ammo or there was no room for it.
 */
GameEntity *G_DropBackpack(GameClient *cl, bool allWeapons) {

  GameBackpack backpack = { 0 };
  bool hasAmmo = false;

  for (GameItemTag tag = AMMO_FIRST; tag < AMMO_LAST; tag++) {
    const int16_t count = cl->inventory[tag];
    if (count > 0) {
      backpack.ammo[tag - AMMO_FIRST] = count;
      hasAmmo = true;
    }
  }

  if (!hasAmmo) {
    return NULL;
  }

  if (allWeapons) {
    for (GameItemTag tag = WEAPON_FIRST; tag < WEAPON_LAST; tag++) {
      if (cl->inventory[tag] && gameItems[tag].def.ammo) {
        backpack.weapons |= 1ull << (tag - WEAPON_FIRST);
      }
    }
  } else if (cl->weapon && cl->weapon->def.ammo) {
    backpack.weapons |= 1ull << (cl->weapon->def.tag - WEAPON_FIRST);
  }

  GameEntity *dropped = G_DropItem(cl, &gameItems[BACKPACK_QUAKE]);
  if (dropped) {
    dropped->backpack = backpack;
  }

  return dropped;
}

/**
 * @brief Returns true if the specified client can fire their weapon, false
 * otherwise.
 */
bool G_FireWeapon(GameClient *cl) {

  const uint32_t buttons = (cl->latchedButtons | cl->buttons);

  if (!(buttons & BUTTON_ATTACK)) {
    return false;
  }

  cl->latchedButtons &= ~BUTTON_ATTACK;

  // use small epsilon for low server frame rates
  if (cl->weaponFireTime > gameLevel.time + 1) {
    return false;
  }

  // determine if ammo is required, and if the quantity is sufficient
  int16_t ammo;
  if (cl->ammoIndex) {
    ammo = cl->inventory[cl->ammoIndex];
  } else {
    ammo = 0;
  }

  const uint16_t ammoNeeded = cl->weapon->def.quantity;

  // if the client does not have enough ammo, change weapons
  if (cl->ammoIndex && ammo < ammoNeeded) {

    if (gameLevel.time >= cl->painTime) { // play a click sound
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.weaponNoAmmo,
        .entity = cl->entity,
      }, MULTICAST_PHS);
      cl->painTime = gameLevel.time + 1000;
    }

    G_UseBestWeapon(cl);
    return false;
  }

  // you may fire when ready, commander
  return true;
}

/**
 * @brief Records that the weapon was fired, decrementing ammo and advancing the attack animation.
 */
void G_WeaponFired(GameClient *cl, uint32_t interval, uint32_t ammoNeeded) {

  // set the attack animation
  G_SetAnimation(cl, ANIM_TORSO_ATTACK1, true);

#if defined(G_TECH)
  if (G_HasTech(cl, TECH_HASTE)) {
    interval *= TECH_HASTE_FACTOR;
    G_PlayTechSound(cl);
  } else if (G_HasTech(cl, TECH_STRENGTH)) {
    G_PlayTechSound(cl);
  }
#endif

  // push the next fire time out by the interval
  cl->weaponFireTime = gameLevel.time + interval;
  cl->weaponFiredTime = gameLevel.time;

  cl->spawnProtectionTime = 0;

  G_ClientShotStats(cl);

  // and decrease their inventory
  if ((gameLevel.gameplay & ~GAMEPLAY_TEAMS) != GAMEPLAY_INSTAGIB) {
    if (cl->ammoIndex) {
      cl->inventory[cl->ammoIndex] -= ammoNeeded;
    }
  }

  // play a quad damage sound if applicable
  if (cl->inventory[POWERUP_QUAD]) {

    if (cl->quadAttackTime < gameLevel.time) {
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.quadAttack,
        .entity = cl->entity,
      }, MULTICAST_PHS);

      cl->quadAttackTime = gameLevel.time + 500;
    }
  }
}

/**
 * @brief Runs weapon state logic for the client each frame, including firing, switching, and animations.
 */
void G_ClientWeaponThink(GameClient *cl) {

  cl->weaponSound = 0;

  if (cl->entity->dead) {
    return;
  }

  if (cl->persistent.spectator) {
    return;
  }

  cl->weaponThinkTime = gameLevel.time;

  // if changing weapons, carry out the change and re-enable firing
  if (cl->weaponChangeTime > gameLevel.time) {

    const uint32_t delta = cl->weaponChangeTime - gameLevel.time;
    if (delta <= 250) {
      if (cl->weapon != cl->nextWeapon) {
        cl->weapon = cl->nextWeapon;

        const GameItem *item = cl->weapon;
        if (item) {

          cl->entity->s.model2 = item->modelIndex;

          if (item->def.ammo) {
            cl->ammoIndex = item->def.ammo;
          } else {
            cl->ammoIndex = 0;
          }
        } else {
          cl->entity->s.model2 = 0;
        }
      }
    }
  } else {

    // if the change sequence is complete, clear the next weapon, and reset the animation
    if (G_IsAnimation(cl, ANIM_TORSO_DROP) || G_IsAnimation(cl, ANIM_TORSO_RAISE)) {

      cl->nextWeapon = NULL;
      G_SetAnimation(cl, ANIM_TORSO_STAND1, false);

      // if the attack animation is complete, go back to standing
    } else if (G_IsAnimation(cl, ANIM_TORSO_ATTACK1)) {
      if (gameLevel.time - cl->weaponFiredTime > 400) {
        G_SetAnimation(cl, ANIM_TORSO_STAND1, false);
      }
    }

    // call active weapon think routine
    if (cl->weapon && cl->weapon->Think) {
      cl->weapon->Think(cl);
    }
  }
}

#if !defined(G_ACES)
/**
 * @brief Broadcasts a muzzle flash event for the entity's current weapon.
 */
static void G_ClientMuzzleFlash(GameEntity *ent, GameMuzzleFlash flash) {

  gi.WriteByte(SV_CMD_MUZZLE_FLASH);
  gi.WriteShort(ent->s.number);
  gi.WriteByte(flash);

  gi.Multicast(ent->s.origin, MULTICAST_PHS);

  G_Ai_Hear(ent, AI_HEAR_WEAPON_DISTANCE);
}
#endif

/**
 * @brief Broadcasts a muzzle flash for a shooter the server does not transmit, such as a
 * `ballistics_*` entity. The origin and direction accompany the flash, as there is no entity for
 * the client to infer them from.
 * @param client The client whose colors the flash takes, being the operator of a `turret_*`
 * entity, or `MAX_CLIENTS` for anything firing on its own account.
 */
void G_WorldMuzzleFlash(const Vec3 org, const Vec3 dir, GameMuzzleFlash flash, uint8_t client) {

  gi.WriteByte(SV_CMD_MUZZLE_FLASH);
  gi.WriteShort(MUZZLE_FLASH_WORLD);
  gi.WriteByte(flash);
  gi.WritePosition(org);
  gi.WriteDir(dir);
  gi.WriteByte(client);

  gi.Multicast(org, MULTICAST_PHS);
}

#if !defined(G_ACES)
/**
 * @brief Fires a blaster bolt from the client's weapon.
 */
void G_FireBlaster(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_BlasterProjectile(cl->entity, cl->entity, org, forward, g_balanceBlasterSpeed->integer,
      g_balanceBlasterDamage->integer, g_balanceBlasterKnockback->integer, MOD_BLASTER);

    G_ClientMuzzleFlash(cl->entity, MZ_BLASTER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceBlasterRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a spread of pellets from the shotgun.
 */
void G_FireShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceShotgunDamage->integer,
      g_balanceShotgunKnockback->integer, g_balanceShotgunSpreadX->integer,
      g_balanceShotgunSpreadY->integer, g_balanceShotgunPellets->integer, MOD_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a wider, denser spread of pellets from the super shotgun.
 */
void G_FireSuperShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceSuperShotgunDamage->integer,
      g_balanceSuperShotgunKnockback->integer, g_balanceSuperShotgunSpreadX->integer,
      g_balanceSuperShotgunSpreadY->integer, g_balanceSuperShotgunPellets->integer, MOD_SUPER_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_SUPER_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceSuperShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a single machinegun bullet with random spread.
 */
void G_FireMachinegun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_BulletProjectile(cl->entity, cl->entity, org, forward, g_balanceMachinegunDamage->integer,
      g_balanceMachinegunKnockback->integer, g_balanceMachinegunSpreadX->integer,
      g_balanceMachinegunSpreadY->integer, MOD_MACHINEGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_MACHINEGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceMachinegunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Defensive no-op think callback for held grenades.
 */
static void G_HeldGrenadeThink(GameEntity *ent) {
  (void) ent;
}

/**
 * @brief Spawns a grenade entity attached to the client that ticks until thrown or released.
 */
static void G_PullGrenadePin(GameClient *cl) {
  if (cl->heldGrenade) {
    G_FreeEntity(cl->heldGrenade);
    cl->heldGrenade = NULL;
  }

  GameEntity *nade = G_AllocEntity(__func__);
  cl->heldGrenade = nade;
  nade->owner = cl->entity;
  nade->mod = cl->weapon->def.tag == WEAPON_QUAKE2_HAND_GRENADE ? MOD_QUAKE2_HANDGRENADE : MOD_HANDGRENADE;
  nade->s.origin = cl->entity->s.origin;
  nade->solid = SOLID_NOT;
  nade->serverFlags |= SVF_NO_CLIENT;
  nade->moveType = MOVE_TYPE_NONE;
  nade->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  nade->takeDamage = true;
  nade->nextThink = 0;
  nade->Think = G_HeldGrenadeThink;
  nade->Touch = G_GrenadeProjectile_Touch;
  nade->touchTime = gameLevel.time;
  nade->s.trail = nade->mod == MOD_QUAKE2_HANDGRENADE ? TRAIL_QUAKE_GRENADE : TRAIL_GRENADE;
  nade->s.model1 = nade->mod == MOD_QUAKE2_HANDGRENADE ? gameMedia.models.quake2Grenade : gameMedia.models.grenade;
  nade->s.sound = gameMedia.sounds.grenadeTick;
  gi.LinkEntity(nade);
}

/**
 * @brief Checks button status and hold time to determine if we're still holding
 * a primed grenade
 */
static bool G_CheckGrenadeHold(GameClient *cl, uint32_t buttons) {
  bool currentHold = buttons & BUTTON_ATTACK;

  // just pulled the pin
  if (!cl->grenadeHoldTime && currentHold) {
    G_PullGrenadePin(cl);
    cl->grenadeHoldTime = gameLevel.time;
    cl->grenadeHoldFrame = gameLevel.frameNum;
    return true;
  }
  // already pulled the pin and holding it
  else if (cl->grenadeHoldTime && currentHold) {
    return true;
  }

  return false;
}

/**
 * @brief Handles hand grenade pin-pulling, priming, and throwing logic.
 */
static void G_FireHandGrenade_(GameClient *cl, bool quake2) {

  uint32_t buttons = (cl->latchedButtons | cl->buttons);

  // didn't touch fire button or holding a grenade
  if (!(buttons & BUTTON_ATTACK) && !cl->grenadeHoldTime) {
    return;
  }

  const uint32_t nadeTime = 3 * 1000; // 3 seconds before boom
  float throwSpeed = 500.0; // minimum

  // use small epsilon for low server frame rates
  if (cl->weaponFireTime > gameLevel.time + 1) {
    return;
  }

  int16_t ammo;
  if (cl->ammoIndex) {
    ammo = cl->inventory[cl->ammoIndex];
  } else {
    ammo = 0;
  }

  // override quantity needed from GameItem since grenades are both ammo and weapon
  const uint16_t ammoNeeded = 1;

  // if the client does not have enough ammo, change weapons
  if (cl->ammoIndex && ammo < ammoNeeded) {

    if (gameLevel.time >= cl->painTime) { // play a click sound
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.weaponNoAmmo,
        .entity = cl->entity,
      }, MULTICAST_PHS);
      
      cl->painTime = gameLevel.time + 1000;
    }

    G_UseBestWeapon(cl);
    return;
  }

  // are we holding a primed grenade?
  bool holding = G_CheckGrenadeHold(cl, buttons);

  // how long have we been holding it?
  uint32_t holdTime = gameLevel.time - cl->grenadeHoldTime;

  // continue holding if time allows
  if (holding && (int32_t)(nadeTime - holdTime) > 0) {

    // play the timer sound if we're holding once every second
    if ((gameLevel.frameNum - cl->grenadeHoldFrame) % QUETOO_TICK_RATE == 0) {
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.grenadeClang,
        .entity = cl->entity,
      }, MULTICAST_PHS);
    }
    return;
  }

  // to tell if it went off in player's hand or not
  if (!holding) {
    cl->grenadeHoldTime = 0;
  }

  // figure out how fast/far to throw
  if (quake2) {
    throwSpeed = 400.f + 400.f * holdTime / nadeTime;
    throwSpeed = Clampf(throwSpeed, 400, 800);
  } else {
    throwSpeed *= (float) holdTime / 1000;
    throwSpeed = Clampf(throwSpeed, 500, 1200);
  }
  const int32_t fuse = Clampf((int32_t) nadeTime - (int32_t) holdTime, 1, (int32_t) nadeTime);

  Vec3 forward, right, up, org;

  G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);
  G_HandGrenadeProjectile(
      cl->entity,             // player
      cl->heldGrenade,       // the grenade
      org,                    // starting point
      forward,                // direction
      (uint32_t) throwSpeed, // how fast does it fly
      quake2 ? g_balanceQuake2HandgrenadeDamage->integer : 120, // damage dealt
      quake2 ? g_balanceQuake2HandgrenadeKnockback->integer : 120, // knockback
      quake2 ? g_balanceQuake2HandgrenadeRadius->value : 240.f, // blast radius
      fuse                    // time before explode (next think)
  );

  // play the sound if we throw it
  G_MulticastSound(&(const GamePlaySound) {
    .index = gameMedia.sounds.grenadeThrow,
    .entity = cl->entity,
  }, MULTICAST_PHS);

  // push the next fire time out by the interval (2 secs)
  G_WeaponFired(cl, SECONDS_TO_MILLIS(quake2 ? g_balanceQuake2HandgrenadeRefire->value : g_balanceHandgrenadeRefire->value), ammoNeeded);

  cl->grenadeHoldTime = 0;
  cl->grenadeHoldFrame = 0;
  cl->heldGrenade = NULL;
}

void G_FireHandGrenade(GameClient *cl) {
  G_FireHandGrenade_(cl, false);
}

void G_FireQuake2HandGrenade(GameClient *cl) {
  G_FireHandGrenade_(cl, true);
}

/**
 * @brief Fires a bouncing grenade from the grenade launcher.
 */
void G_FireGrenadeLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_GrenadeProjectile(cl->entity, cl->entity, org, forward, g_balanceGrenadeLauncherSpeed->integer,
      g_balanceGrenadeLauncherDamage->integer, g_balanceGrenadeLauncherKnockback->integer,
      g_balanceGrenadeLauncherRadius->value, SECONDS_TO_MILLIS(g_balanceGrenadeLauncherTimer->value), MOD_GRENADE);

    G_ClientMuzzleFlash(cl->entity, MZ_GRENADE_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceGrenadeLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a rocket from the rocket launcher.
 */
void G_FireRocketLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_RocketProjectile(cl->entity, cl->entity, org, forward, g_balanceRocketLauncherSpeed->integer,
      g_balanceRocketLauncherDamage->integer, g_balanceRocketLauncherKnockback->integer,
      g_balanceRocketLauncherRadius->value, MOD_ROCKET);

    G_ClientMuzzleFlash(cl->entity, MZ_ROCKET_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceRocketLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a hyperblaster bolt.
 */
void G_FireHyperblaster(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_HyperblasterProjectile(cl->entity, cl->entity, org, forward, g_balanceHyperblasterSpeed->integer,
      g_balanceHyperblasterDamage->integer, g_balanceHyperblasterKnockback->value);

    G_ClientMuzzleFlash(cl->entity, MZ_HYPERBLASTER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceHyperblasterRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a continuous lightning beam, dealing damage along its path.
 */
void G_FireLightning(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    GameEntity *projectile = NULL;

    while ((projectile = G_Find(projectile, EOFS(classname), "G_LightningProjectile"))) {
      if (projectile->owner == cl->entity) {
        break;
      }
    }

    if (projectile == NULL) {
      G_ClientMuzzleFlash(cl->entity, MZ_LIGHTNING);
    }

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_LightningProjectile(cl->entity, org, forward, g_balanceLightningDamage->integer,
      g_balanceLightningKnockback->integer, MOD_LIGHTNING, MOD_LIGHTNING_DISCHARGE);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceLightningRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a railgun slug that instantly hits the first target along its path.
 */
void G_FireRailgun(GameClient *cl) {
  cl->weaponSound = gameMedia.sounds.railgunHum;
  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    const int16_t damage = ((gameLevel.gameplay & ~GAMEPLAY_TEAMS) == GAMEPLAY_INSTAGIB) ? 999 : g_balanceRailgunDamage->integer;

    G_RailgunProjectile(cl->entity, cl->entity, org, forward, damage, g_balanceRailgunKnockback->integer, MOD_RAILGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_RAILGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceRailgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a wider, Quake-style super shotgun spread.
 */
/**
 * @brief Fires a spread of pellets from the Quake Shotgun.
 */
void G_FireQuakeShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceQuakeShotgunDamage->integer,
      g_balanceQuakeShotgunKnockback->integer, g_balanceQuakeShotgunSpreadX->integer,
      g_balanceQuakeShotgunSpreadY->integer, g_balanceQuakeShotgunPellets->integer,
      MOD_QUAKE_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a wider spread of shells from the Quake Super Shotgun.
 */
void G_FireQuakeSuperShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceQuakeSuperShotgunDamage->integer,
      g_balanceQuakeSuperShotgunKnockback->integer, g_balanceQuakeSuperShotgunSpreadX->integer,
      g_balanceQuakeSuperShotgunSpreadY->integer, g_balanceQuakeSuperShotgunPellets->integer,
      MOD_QUAKE_SUPER_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_SUPER_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeSuperShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a single nail from the Quake nailgun.
 */
void G_FireQuakeNailgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    const float barrelOffset = (cl->quakeNailgunBarrel & 1) ? 2.0f : -2.0f;
    org = Vec3_Fmaf(org, barrelOffset, right);
    cl->quakeNailgunBarrel++;

    G_NailProjectile(cl->entity, cl->entity, org, forward, g_balanceQuakeNailgunSpeed->integer,
      g_balanceQuakeNailgunDamage->integer, g_balanceQuakeNailgunKnockback->integer, MOD_QUAKE_NAILGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_NAILGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeNailgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires two nails per shot from the Quake super nailgun, offset from parallel barrels.
 */
void G_FireQuakeSuperNailgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    // Cycle through 4 barrels: up, right, down, left.
    switch (cl->quakeNailgunBarrel % 4) {
      case 0: org = Vec3_Fmaf(org,  2.0f, up);    break;
      case 1: org = Vec3_Fmaf(org,  2.0f, right); break;
      case 2: org = Vec3_Fmaf(org, -2.0f, up);    break;
      case 3: org = Vec3_Fmaf(org, -2.0f, right); break;
    }
    cl->quakeNailgunBarrel++;

    G_NailProjectile(cl->entity, cl->entity, org, forward,
      g_balanceQuakeSuperNailgunSpeed->integer, g_balanceQuakeSuperNailgunDamage->integer,
      g_balanceQuakeSuperNailgunKnockback->integer, MOD_QUAKE_SUPER_NAILGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_SUPER_NAILGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeSuperNailgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a bouncing grenade from the Quake grenade launcher.
 */
void G_FireQuakeGrenadeLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_QuakeGrenadeProjectile(cl->entity, cl->entity, org, forward, g_balanceQuakeGrenadeLauncherSpeed->integer,
      g_balanceQuakeGrenadeLauncherDamage->integer, g_balanceQuakeGrenadeLauncherKnockback->integer,
      g_balanceQuakeGrenadeLauncherRadius->value, SECONDS_TO_MILLIS(g_balanceQuakeGrenadeLauncherTimer->value),
      MOD_QUAKE_GRENADE);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_GRENADE_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeGrenadeLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a rocket from the Quake rocket launcher.
 */
void G_FireQuakeRocketLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_RocketProjectile(cl->entity, cl->entity, org, forward,
                       g_balanceQuakeRocketLauncherSpeed->integer,
                       g_balanceQuakeRocketLauncherDamage->integer,
                       g_balanceQuakeRocketLauncherKnockback->integer,
                       g_balanceQuakeRocketLauncherRadius->value,
                       MOD_QUAKE_ROCKET);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_ROCKET_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeRocketLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a continuous lightning beam from the Quake thunderbolt.
 */
void G_FireQuakeThunderbolt(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    GameEntity *projectile = NULL;

    while ((projectile = G_Find(projectile, EOFS(classname), "G_LightningProjectile"))) {
      if (projectile->owner == cl->entity) {
        break;
      }
    }

    if (projectile == NULL) {
      G_ClientMuzzleFlash(cl->entity, MZ_LIGHTNING);
    }

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    const int32_t damage = (gameLevel.gameplay & ~GAMEPLAY_TEAMS) == GAMEPLAY_INSTAGIB
      ? 999 : g_balanceQuakeThunderboltDamage->integer;
    G_LightningProjectile(cl->entity, org, forward, damage,
      g_balanceQuakeThunderboltKnockback->integer, MOD_QUAKE_THUNDERBOLT, MOD_QUAKE_THUNDERBOLT_DISCHARGE);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeThunderboltRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires the base Quake II blaster.
 */
void G_FireQuake2Blaster(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_BlasterProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2BlasterSpeed->integer,
      g_balanceQuake2BlasterDamage->integer, g_balanceQuake2BlasterKnockback->integer, MOD_QUAKE2_BLASTER);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_BLASTER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2BlasterRefire->value), 0);
  }
}

void G_FireQuake2Shotgun(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceQuake2ShotgunDamage->integer,
      g_balanceQuake2ShotgunKnockback->integer, g_balanceQuake2ShotgunSpreadX->integer,
      g_balanceQuake2ShotgunSpreadY->integer, g_balanceQuake2ShotgunPellets->integer, MOD_QUAKE2_SHOTGUN);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_SHOTGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2ShotgunRefire->value), 1);
  }
}

void G_FireQuake2SuperShotgun(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    const Vec3 angles = Vec3_Euler(forward);
    for (int32_t side = -1; side <= 1; side += 2) {
      Vec3 aim;
      Vec3_Vectors(Vec3_Add(angles, MakeVec3(0, side * 5, 0)), &aim, NULL, NULL);
      G_ShotgunProjectiles(cl->entity, cl->entity, org, aim, g_balanceQuake2SuperShotgunDamage->integer,
        g_balanceQuake2SuperShotgunKnockback->integer, g_balanceQuake2SuperShotgunSpreadX->integer,
        g_balanceQuake2SuperShotgunSpreadY->integer, g_balanceQuake2SuperShotgunPellets->integer,
        MOD_QUAKE2_SUPER_SHOTGUN);
    }
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_SUPER_SHOTGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2SuperShotgunRefire->value), 2);
  }
}

void G_FireQuake2Machinegun(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_BulletProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2MachinegunDamage->integer,
      g_balanceQuake2MachinegunKnockback->integer, g_balanceQuake2MachinegunSpreadX->integer,
      g_balanceQuake2MachinegunSpreadY->integer, MOD_QUAKE2_MACHINEGUN);
    cl->kickAngles.x += RandomRangef(-0.7f, 0.7f);
    cl->kickAngles.z += RandomRangef(-0.7f, 0.7f);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_MACHINEGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2MachinegunRefire->value), 1);
  }
}

void G_FireQuake2Chaingun(GameClient *cl) {
  const bool attack = (cl->buttons | cl->latchedButtons) & BUTTON_ATTACK;
  if (!cl->quake2AttackFrame) {
    if (!G_FireWeapon(cl)) {
      return;
    }
    cl->quake2AttackFrame = 5;
    cl->quake2AttackTime = gameLevel.time;

    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.quake2ChaingunSpinUp,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
  if (cl->quake2AttackFrame < 22) {
    cl->weaponSound = gameMedia.sounds.quake2ChaingunHum;
  }
  if (gameLevel.time < cl->quake2AttackTime || gameLevel.time < cl->weaponFireTime) {
    return;
  }
  cl->quake2AttackTime = gameLevel.time + 100;
  cl->latchedButtons &= ~BUTTON_ATTACK;
  if (cl->quake2AttackFrame == 14 && !attack) {
    cl->quake2AttackFrame = 0;
    cl->weaponFireTime = gameLevel.time + 100;
    return;
  }
  if (cl->quake2AttackFrame >= 22) {
    if (++cl->quake2AttackFrame >= 32) {
      cl->quake2AttackFrame = 0;
    }
    return;
  }
  if (cl->quake2AttackFrame == 21 && attack && cl->inventory[cl->ammoIndex]) {
    cl->quake2AttackFrame = 15;
  } else if (++cl->quake2AttackFrame == 22) {
    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.quake2ChaingunSpinDown,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
  const int32_t requested = cl->quake2AttackFrame <= 9 ? 1
    : cl->quake2AttackFrame <= 14 ? (attack ? 2 : 1) : 3;
  const int32_t shots = Mini(requested, cl->inventory[cl->ammoIndex]);
  if (!shots) {
    cl->quake2AttackFrame = 22;
    G_UseBestWeapon(cl);
    return;
  }
  Vec3 forward, right, up, org;
  G_ClientProjectile(cl, &forward, &right, &up, &org, 1.f);
  for (int32_t i = 0; i < shots; i++) {
    const Vec3 muzzle = Vec3_Fmaf(Vec3_Fmaf(org, RandomRangef(-4, 4), right),
                                 RandomRangef(-4, 4), up);
    G_BulletProjectile(cl->entity, cl->entity, muzzle, forward, g_balanceQuake2ChaingunDamage->integer,
      g_balanceQuake2ChaingunKnockback->integer, g_balanceQuake2ChaingunSpreadX->integer,
      g_balanceQuake2ChaingunSpreadY->integer, MOD_QUAKE2_CHAINGUN);
  }
  cl->kickAngles.x += RandomRangef(-0.7f, 0.7f);
  cl->kickAngles.z += RandomRangef(-0.7f, 0.7f);
  G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_CHAINGUN1 + shots - 1);
  G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2ChaingunRefire->value), shots);
  cl->quake2AttackTime = cl->weaponFireTime;
}

void G_FireQuake2GrenadeLauncher(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_GrenadeProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2GrenadeLauncherSpeed->integer,
      g_balanceQuake2GrenadeLauncherDamage->integer, g_balanceQuake2GrenadeLauncherKnockback->integer,
      g_balanceQuake2GrenadeLauncherRadius->value, SECONDS_TO_MILLIS(g_balanceQuake2GrenadeLauncherTimer->value),
      MOD_QUAKE2_GRENADE);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_GRENADE_LAUNCHER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2GrenadeLauncherRefire->value), 1);
  }
}

void G_FireQuake2RocketLauncher(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_RocketProjectile(cl->entity, cl->entity, org, forward,
                       g_balanceQuake2RocketLauncherSpeed->integer,
                       g_balanceQuake2RocketLauncherDamage->integer,
                       g_balanceQuake2RocketLauncherKnockback->integer,
                       g_balanceQuake2RocketLauncherRadius->value,
                       MOD_QUAKE2_ROCKET);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_ROCKET_LAUNCHER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2RocketLauncherRefire->value), 1);
  }
}

void G_FireQuake2Hyperblaster(GameClient *cl) {
  const bool attack = (cl->buttons | cl->latchedButtons) & BUTTON_ATTACK;
  if (attack && cl->inventory[cl->ammoIndex]) {
    cl->quake2AttackFrame = 1;
    cl->weaponSound = gameMedia.sounds.quake2HyperblasterHum;
  } else if (cl->quake2AttackFrame) {
    cl->quake2AttackFrame = 0;
    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.quake2HyperblasterSpinDown,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_BlasterProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2HyperblasterSpeed->integer,
      g_balanceQuake2HyperblasterDamage->integer, g_balanceQuake2HyperblasterKnockback->integer,
      MOD_QUAKE2_HYPERBLASTER);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_HYPERBLASTER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2HyperblasterRefire->value), 1);
  }
}

/**
 * @brief Fires the Quake II railgun, which hums while it is held, as G_SetClientSound does in Quake II.
 */
void G_FireQuake2Railgun(GameClient *cl) {
  cl->weaponSound = gameMedia.sounds.railgunHum;
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    const int32_t damage = (gameLevel.gameplay & ~GAMEPLAY_TEAMS) == GAMEPLAY_INSTAGIB ? 999 : g_balanceQuake2RailgunDamage->integer;
    G_RailgunProjectile(cl->entity, cl->entity, org, forward, damage, g_balanceQuake2RailgunKnockback->integer, MOD_QUAKE2_RAILGUN);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_RAILGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2RailgunRefire->value), 1);
  }
}

/**
 * @brief Think callback that detonates an in-flight BFG ball on expiry or target impact.
 */
static void G_FireBfg_(GameEntity *ent) {

  GameClient *cl = ent->owner->client;

  if (ent->owner->dead == false) {
    if (cl->weapon == &gameItems[WEAPON_BFG10K]) {
      Vec3 forward, right, up, org;

      G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

      G_BfgProjectile(ent->owner, ent->owner, org, forward, g_balanceBfgSpeed->integer,
        g_balanceBfgDamage->integer, g_balanceBfgKnockback->integer,
        g_balanceBfgRadius->value);

      G_ClientMuzzleFlash(ent->owner, MZ_BFG10K);

      G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceBfgRefire->value), cl->weapon->def.quantity);
    }
  }

  ent->Think = G_FreeEntity;
  ent->nextThink = gameLevel.time + 1;
}

/**
 * @brief Launches the Quake II BFG ball at the end of its windup. As in Quake II, firing is
 * abandoned if the weapon was put away, its owner died, or its cells dropped during the windup.
 */
static void G_FireQuake2BFG_(GameEntity *ent) {

  GameClient *cl = ent->owner->client;

  if (ent->owner->inUse && cl && !ent->owner->dead && cl->weapon == &gameItems[WEAPON_QUAKE2_BFG] &&
      !cl->nextWeapon && cl->weaponChangeTime <= gameLevel.time &&
      cl->inventory[AMMO_QUAKE2_CELLS] >= cl->weapon->def.quantity) {

    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_Quake2BfgProjectile(cl->entity, cl->entity, org, forward);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_BFG);

    G_WeaponFired(cl, 1600, cl->weapon->def.quantity);
  }

  G_FreeEntity(ent);
}

/**
 * @brief Fires the Quake II BFG9000. The BFG10K's prime sound begins a 0.8 second windup, after which
 * the ball launches with the muzzle flash. A shot takes 2.4 seconds in all.
 */
void G_FireQuake2BFG(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    cl->weaponFireTime = gameLevel.time + 2400;

    GameEntity *timer = G_AllocEntity(__func__);
    timer->owner = cl->entity;
    timer->serverFlags = SVF_NO_CLIENT;
    timer->Think = G_FireQuake2BFG_;
    timer->nextThink = gameLevel.time + 800;

    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.bfgPrime,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
}

/**
 * @brief Fires a BFG energy ball that damages everything along its flight path.
 */
void G_FireBfg(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    cl->weaponFireTime = gameLevel.time + SECONDS_TO_MILLIS(g_balanceBfgRefire->value + g_balanceBfgPrefire->value);

    GameEntity *timer = G_AllocEntity(__func__);
    timer->owner = cl->entity;
    timer->serverFlags = SVF_NO_CLIENT;

    timer->Think = G_FireBfg_;
    timer->nextThink = gameLevel.time + SECONDS_TO_MILLIS(g_balanceBfgPrefire->value) - QUETOO_TICK_MILLIS;

    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.bfgPrime,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
}
#endif
