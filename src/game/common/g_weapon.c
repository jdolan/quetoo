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

#if G_WEAPONS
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
#if G_WEAPONS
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

#if G_PICKUPS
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
