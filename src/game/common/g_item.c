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

const Box3 ITEM_BOUNDS = {
  .mins = { { -16.0, -16.0, -16.0 } },
  .maxs = { {  16.0,  16.0,  32.0 } }
};

/**
 * @brief Finds an item by its entity class name.
 */
const GameItem *G_FindItemByClassName(const char *classname) {

  for (GameItemTag t = WEAPON_FIRST; t < ITEM_TOTAL; t++) {
    const GameItem *it = &gameItems[t];

    if (!Str_Compare(it->def.classname, classname)) {
      return it;
    }
  }

  return NULL;
}

/**
 * @brief Finds an item by its display name.
 */
const GameItem *G_FindItem(const char *name) {

  if (!name) {
    return NULL;
  }

  const GameItem *fallback = NULL;
  for (GameItemTag t = WEAPON_FIRST; t < ITEM_TOTAL; t++) {
    const GameItem *it = &gameItems[t];

    if (!Str_CaseCompare(it->def.name, name)) {
      if (G_ItemAvailable(it)) {
        return it;
      }
      if (!fallback) {
        fallback = it;
      }
    }
  }

  if (fallback) {
    const GameItemTag mapped = GameItems_MapTag(gameLevel.items, fallback->def.tag);
    return mapped ? &gameItems[mapped] : NULL;
  }
  return NULL;
}

/**
 * @brief Returns the active set's equivalent weapon, or NULL if none exists.
 */
const GameItem *G_MappedWeapon(const GameItem *weapon) {

  if (weapon->def.type != ITEM_TYPE_WEAPON) {
    return NULL;
  }

  const GameItemTag mapped = GameItems_MapTag(gameLevel.items, weapon->def.tag);
  if (!mapped) {
    return NULL;
  }

  return &gameItems[mapped];
}

/**
 * @brief Returns the authored definition, a level-owned converted copy, or NULL for suppression.
 * @details Converted copies borrow unchanged strings. Never pass them to FreeEntity;
 * their allocations are reclaimed with MEM_TAG_GAME_LEVEL.
 */
const Entity *G_PreprocessItems(const Entity *def) {
  if (gameLevel.items == ITEMS_DEFAULT) {
    return def;
  }
  const GameItem *item = G_FindItemByClassName(gi.EntityValue(def, "classname")->string);
  if (!item) {
    return def;
  }
  GameItemTag tag = GameItems_MapTag(gameLevel.items, item->def.tag);
  const char *mode = GameItems_Name(gameLevel.items);
  for (const Entity *pair = def; pair; pair = pair->next) {
    if (Str_Compare(pair->key, mode)) {
      continue;
    }
    if (!*pair->string) {
      return NULL;
    }
    const GameItem *replacement = G_FindItemByClassName(pair->string);
    if (!replacement) {
      G_Warn("%s has unknown %s item replacement \"%s\"; suppressing item\n",
             item->def.classname, mode, pair->string);
      return NULL;
    }
    tag = replacement->def.tag;
    break;
  }
  if (!tag) {
    return NULL;
  }
  if (tag == item->def.tag) {
    return def;
  }

  Entity *copy = NULL, *previous = NULL, **next = &copy;
  for (const Entity *in = def; in; in = in->next) {
    // A foreign model override must not hide the replacement's model.
    if (!Str_Compare(in->key, "model")) {
      continue;
    }
    Entity *out = gi.Malloc(sizeof(Entity), MEM_TAG_GAME_LEVEL);
    *out = *in;
    out->prev = previous;
    out->next = NULL;
    if (!Str_Compare(in->key, "classname")) {
      const char *classname = gameItems[tag].def.classname;
      out->string = gi.LinkMalloc(strlen(classname) + 1, out);
      strcpy(out->string, classname);
      out->nullableString = out->string;
      out->parsed = ENTITY_STRING;
    }
    *next = out;
    next = &out->next;
    previous = out;
  }
  return copy;
}

/**
 * @return The strongest armor item held by the specified client, or `NULL`. This
 * will never return the shard armor, because shards are added to the currently
 * held armor type, or to jacket armor if no armor is held.
 */
const GameItem *G_ClientArmor(const GameClient *cl) {

  for (GameItemTag armor = ARMOR_LAST - 1; armor > ARMOR_SHARD; armor--) {
    if (armor == ARMOR_QUAKE2_SHARD) {
      continue;
    }

    if (cl->inventory[armor]) {
      return &gameItems[armor];
    }
  }

  return NULL;
}

/**
 * @brief Returns the item to the origin authored in the map, so that an item carried
 * away by a mover comes back where the mapper placed it. Callers that are visible
 * should expect the item to settle back onto the floor under its own physics.
 * @return True if the item was moved.
 */
static bool G_ItemRestoreOrigin(GameEntity *ent) {

  const Entity *origin = gi.EntityValue(ent->def, "origin");
  if (!(origin->parsed & ENTITY_VEC3)) {
    return false;
  }

  if (Vec3_Equal(ent->s.origin, origin->vec3)) {
    return false;
  }

  ent->s.origin = origin->vec3;
  ent->velocity = Vec3_Zero();
  ent->avelocity = Vec3_Zero();
  memset(&ent->ground, 0, sizeof(ent->ground));

  return true;
}

/**
 * @return The entity that respawns in place of the given one: the next of its team that the gameplay
 * does not withhold, or itself.
 */
static GameEntity *G_ItemRespawnTarget(GameEntity *ent) {

  if (ent->team) {
    GameEntity *next = ent;

    do {
      next = next->teamNext ?: next->teamMaster;
    } while (next != ent && next->item && G_InhibitItem(next));

    return next;
  }

  return ent;
}

/**
 * @brief Think function that respawns an item entity after its delay expires.
 */
static void G_ItemRespawn(GameEntity *ent) {

  ent = G_ItemRespawnTarget(ent);

  ent->serverFlags &= ~SVF_NO_CLIENT;
  ent->solid = SOLID_TRIGGER;

  gi.LinkEntity(ent);

  // send an effect
  ent->s.event = EV_ITEM_RESPAWN;
  ent->s.eventData = ent->item->def.tag;
}

/**
 * @brief Returns an item flagged `hazard_respawn` to its map origin if it has ended up
 * in lava or slime. Called from `G_CheckWater`, so that only items that are actually
 * moving through the world are considered.
 */
void G_CheckItemHazard(GameEntity *ent) {

  if (!ent->item) {
    return;
  }

  if (!(ent->spawnFlags & SF_ITEM_HAZARD_RESPAWN)) {
    return;
  }

  if (!(ent->waterType & (CONTENTS_LAVA | CONTENTS_SLIME))) {
    return;
  }

  if (!G_ItemRestoreOrigin(ent)) {
    return;
  }

  ent->waterLevel = WATER_NONE;
  ent->waterType = 0;

  gi.LinkEntity(ent);

  ent->s.event = EV_ITEM_RESPAWN;
  ent->s.eventData = ent->item->def.tag;
}

/**
 * @brief Schedules an item entity to respawn after the specified delay in milliseconds.
 */
void G_SetItemRespawn(GameEntity *ent, uint32_t delay) {

  ent->nextThink = gameLevel.time + delay;
  ent->Think = G_ItemRespawn;

  ent->solid = SOLID_NOT;
  ent->serverFlags |= SVF_NO_CLIENT;

  G_ItemRestoreOrigin(ent);

  gi.LinkEntity(ent);
}

#if G_PICKUPS
/**
 * @return The `CS_ITEM_TIMER_*` config string that times the given item, or 0 if none does.
 */
static int32_t G_ItemTimer(const GameItem *item) {

  switch (item->def.tag) {
    case HEALTH_MEGA:
    case HEALTH_QUAKE_MEGA:
    case HEALTH_QUAKE2_MEGA:
      return CS_ITEM_TIMER_MEGA;
    case POWERUP_QUAD:
      return CS_ITEM_TIMER_QUAD;
    case POWERUP_INVULNERABILITY:
    case POWERUP_QUAKE2_INVULNERABILITY:
      return CS_ITEM_TIMER_INVULNERABILITY;
    case POWERUP_INVISIBILITY:
      return CS_ITEM_TIMER_INVISIBILITY;
    default:
      return 0;
  }
}

/**
 * @brief Publishes the seconds until the next mega health and each powerup respawns, to the
 * `CS_ITEM_TIMER_*` config strings. A config string is empty if no such item is pending, or if
 * `g_itemTimers` is off; otherwise it contains seconds and the respawning item tag.
 */
void G_RunItemTimers(void) {
  uint32_t respawns[CS_ITEM_TIMER_INVISIBILITY - CS_ITEM_TIMER_MEGA + 1];
  GameItemTag tags[lengthof(respawns)] = { ITEM_NONE };

  for (size_t i = 0; i < lengthof(respawns); i++) {
    respawns[i] = UINT32_MAX;
  }

  if (g_itemTimers->integer) {
    G_ForEachEntity(ent, {

      if (!ent->item || ent->Think != G_ItemRespawn || !ent->nextThink) {
        continue;
      }

      const GameItem *item = G_ItemRespawnTarget(ent)->item;
      const int32_t timer = G_ItemTimer(item);
      if (timer) {
        uint32_t *respawn = &respawns[timer - CS_ITEM_TIMER_MEGA];
        if (ent->nextThink < *respawn) {
          *respawn = ent->nextThink;
          tags[timer - CS_ITEM_TIMER_MEGA] = item->def.tag;
        }
      }
    });
  }

  for (size_t i = 0; i < lengthof(respawns); i++) {
    if (respawns[i] == UINT32_MAX) {
      gi.SetConfigString(CS_ITEM_TIMER_MEGA + (int32_t) i, NULL);
    } else {
      const uint32_t millis = respawns[i] > gameLevel.time ? respawns[i] - gameLevel.time : 0;
      gi.SetConfigString(CS_ITEM_TIMER_MEGA + (int32_t) i,
                        va("%u %d", (millis + 999) / 1000, tags[i]));
    }
  }
}

/**
 * @brief Handles pickup of the adrenaline powerup, boosting the player to `g_balanceAdrenalineBoost`
 * times their max health, even if they are already at it. The boost decays back to max health over
 * time, as the health from other boosting items does. Adrenaline is consumed on pickup, so it is
 * never held and can not be dropped.
 */
static bool G_PickupAdrenaline(GameClient *cl, GameEntity *ent) {

  GameEntity *self = cl->entity;

  const int32_t boosted = Mini((int32_t) (self->maxHealth * g_balanceAdrenalineBoost->value), cl->maxBoostHealth);
  if (self->health < boosted) {
    self->health = boosted;
  }

  if (self->health > self->maxHealth && !cl->boostTime) {
    cl->boostTime = gameLevel.time + 1000;
  }

  if (!(ent->spawnFlags & SF_ITEM_DROPPED)) {
    G_SetItemRespawn(ent, SECONDS_TO_MILLIS(g_balanceAdrenalineRespawnTime->value));
  }

  return true;
}

/**
 * @brief Handles pickup of the quad damage powerup, granting the player quad damage for its duration.
 */
static bool G_PickupQuadDamage(GameClient *cl, GameEntity *ent) {

  if (cl->inventory[POWERUP_QUAD]) {
    return false; // already have it
  }

  cl->inventory[POWERUP_QUAD] = 1;

  uint32_t delta = 3000;

  if (ent->spawnFlags & SF_ITEM_DROPPED) { // receive only the time left
    cl->quadDamageTime = ent->nextThink;
    cl->quadCountdownTime = ent->nextThink - delta;
  } else {
    cl->quadDamageTime = gameLevel.time + SECONDS_TO_MILLIS(g_balanceQuadDamageTime->value);
    cl->quadCountdownTime = cl->quadDamageTime - delta;
    G_SetItemRespawn(ent, SECONDS_TO_MILLIS(g_balanceQuadDamageRespawnTime->value));
  }

  cl->entity->s.effects |= EF_QUAD;
  return true;
}
#endif

/**
 * @brief Drops the quad damage powerup from the client's inventory as a world entity.
 */
GameEntity *G_TossQuadDamage(GameClient *cl) {
  GameEntity *quad;

  if (!cl->inventory[POWERUP_QUAD]) {
    return NULL;
  }

  quad = G_DropItem(cl, &gameItems[POWERUP_QUAD]);

  if (quad) {
    quad->timestamp = cl->quadDamageTime;
  }

  cl->quadDamageTime = 0.0;
  cl->inventory[POWERUP_QUAD] = 0;

  return quad;
}

#if G_PICKUPS
/**
 * @brief Handles pickup of the Invisibility, granting temporary invisibility.
 */
static bool G_PickupInvisibility(GameClient *cl, GameEntity *ent) {

  if (cl->inventory[POWERUP_INVISIBILITY]) {
    return false; // already have it
  }

  cl->inventory[POWERUP_INVISIBILITY] = 1;

  if (ent->spawnFlags & SF_ITEM_DROPPED) {
    cl->invisibilityTime = ent->nextThink;
  } else {
    cl->invisibilityTime = gameLevel.time + SECONDS_TO_MILLIS(g_balanceInvisibilityTime->value);
    G_SetItemRespawn(ent, SECONDS_TO_MILLIS(g_balanceInvisibilityRespawnTime->value));
  }

  cl->entity->s.effects |= EF_INVISIBILITY;

  G_MulticastSound(&(const GamePlaySound) {
    .index = gameMedia.sounds.invisibilityPickup,
    .entity = cl->entity,
  }, MULTICAST_PHS);

  return true;
}
#endif

/**
 * @brief Drops the Invisibility from the client's inventory as a world entity.
 */
GameEntity *G_TossInvisibility(GameClient *cl) {

  if (!cl->inventory[POWERUP_INVISIBILITY]) {
    return NULL;
  }

  GameEntity *item = G_DropItem(cl, &gameItems[POWERUP_INVISIBILITY]);

  if (item) {
    item->timestamp = cl->invisibilityTime;
  }

  cl->invisibilityTime = 0;
  cl->inventory[POWERUP_INVISIBILITY] = 0;
  cl->entity->s.effects &= ~EF_INVISIBILITY;

  return item;
}

#if G_PICKUPS
/**
 * @brief Handles pickup of the Invulnerability, granting temporary invulnerability.
 */
static bool G_PickupInvulnerability(GameClient *cl, GameEntity *ent) {

  if (cl->inventory[POWERUP_INVULNERABILITY]) {
    return false; // already have it
  }

  cl->inventory[POWERUP_INVULNERABILITY] = 1;

  uint32_t delta = 3000;

  if (ent->spawnFlags & SF_ITEM_DROPPED) {
    cl->invulnerabilityTime = ent->nextThink;
    cl->invulnerabilityCountdownTime = ent->nextThink - delta;
  } else {
    cl->invulnerabilityTime = gameLevel.time + SECONDS_TO_MILLIS(g_balanceInvulnerabilityTime->value);
    cl->invulnerabilityCountdownTime = cl->invulnerabilityTime - delta;
    G_SetItemRespawn(ent, SECONDS_TO_MILLIS(g_balanceInvulnerabilityRespawnTime->value));
  }

  cl->entity->s.effects |= EF_INVULNERABILITY;

  G_MulticastSound(&(const GamePlaySound) {
    .index = gameMedia.sounds.invulnerabilityPickup,
    .entity = cl->entity,
  }, MULTICAST_PHS);

  return true;
}
#endif

/**
 * @brief Drops the Invulnerability from the client's inventory as a world entity.
 */
GameEntity *G_TossInvulnerability(GameClient *cl) {

  if (!cl->inventory[POWERUP_INVULNERABILITY]) {
    return NULL;
  }

  // the invulnerability is held as Quetoo's, but drops as the item set's own
  const GameItemTag tag = GameItems_MapTag(gameLevel.items, POWERUP_INVULNERABILITY);
  GameEntity *item = G_DropItem(cl, &gameItems[tag]);

  if (item) {
    item->timestamp = cl->invulnerabilityTime;
  }

  cl->invulnerabilityTime = 0;
  cl->invulnerabilityCountdownTime = 0;
  cl->inventory[POWERUP_INVULNERABILITY] = 0;
  cl->entity->s.effects &= ~EF_INVULNERABILITY;

  return item;
}

/**
 * @brief The tail of the `G_TossInventory` chain, tossing the quad damage.
 */
static void G_TossInventory_Common(GameClient *cl) {

  G_TossQuadDamage(cl);
}

GameTossInventoryHook G_TossInventory = G_TossInventory_Common;

/**
 * @brief The most of an ammo item the client can carry. The Quake II ammo pack raises every cap.
 */
int16_t G_AmmoMax(const GameClient *cl, const GameItem *item) {
  const int16_t max = item->def.max;

  if (!max || !cl->inventory[BACKPACK_QUAKE2]) {
    return max;
  }

  // Quake II's pack takes 200 to 300, and 50 or 100 to double
  return max >= 200 ? max * 3 / 2 : max * 2;
}

/**
 * @brief Adds the given amount of ammo to the client's inventory, clamped to the item's maximum.
 */
bool G_AddAmmo(GameClient *cl, const GameItem *item, int16_t count) {
  const int16_t max = G_AmmoMax(cl, item);

  if (!max) {
    return false;
  }

  const GameItemTag index = item->def.tag;

  cl->inventory[index] += count;

  if (cl->inventory[index] > max) {
    cl->inventory[index] = max;
  } else if (cl->inventory[index] < 0) {
    cl->inventory[index] = 0;
  }

  return true;
}

/**
 * @brief Sets the client's ammo count for the given item to an absolute value, clamped to its maximum.
 */
bool G_SetAmmo(GameClient *cl, const GameItem *item, int16_t count) {
  const int16_t max = G_AmmoMax(cl, item);

  if (!max) {
    return false;
  }

  const GameItemTag index = item->def.tag;

  cl->inventory[index] = count;

  if (cl->inventory[index] > max) {
    cl->inventory[index] = max;
  } else if (cl->inventory[index] < 0) {
    cl->inventory[index] = 0;
  }

  return true;
}

/**
 * @brief Handles pickup of an ammo item, adding its quantity to the client's inventory.
 */
static bool G_PickupAmmo(GameClient *cl, GameEntity *ent) {
  int32_t count;

  if (ent->count) {
    count = ent->count;
  } else {
    count = ent->item->def.quantity;
  }

  if (!G_AddAmmo(cl, ent->item, count)) {
    return false;
  }

#if G_PICKUPS
  if (!(ent->spawnFlags & SF_ITEM_DROPPED)) {
    G_SetItemRespawn(ent, ent->item->def.tag >= AMMO_QUAKE2_SHELLS
                         ? 30000 : g_ammoRespawnTime->value * 1000);
  }
#endif

  return true;
}

/**
 * @brief When picking up grenades, give the hand grenades weapon in addition to the ammo.
 */
static bool G_PickupGrenades(GameClient *cl, GameEntity *ent) {

  const bool pickup = G_PickupAmmo(cl, ent);
  if (pickup) {
    const GameItemTag weapon = ent->item->def.tag == AMMO_QUAKE2_GRENADES
      ? WEAPON_QUAKE2_HAND_GRENADE : WEAPON_HAND_GRENADE;
    const GameItemTag blaster = ent->item->def.tag == AMMO_QUAKE2_GRENADES
      ? WEAPON_QUAKE2_BLASTER : WEAPON_BLASTER;
    if (!cl->inventory[weapon]) {
      cl->inventory[weapon]++;
    }

    if (cl->persistent.autoSwitch && cl->weapon == &gameItems[blaster]) {
      G_UseWeapon(cl, &gameItems[weapon]);
    }
  }

  return pickup;
}

/**
 * @brief When "using" grenades, route it to the Hand Grenades
 */
static void G_UseGrenades(GameClient *cl, const GameItem *item) {
  G_UseWeapon(cl, &gameItems[item->def.tag == AMMO_QUAKE2_GRENADES
                            ? WEAPON_QUAKE2_HAND_GRENADE : WEAPON_HAND_GRENADE]);
}

#if G_WEAPONS
/**
 * @brief When picking up the grenade launcher, give the hand grenades weapon as well.
 */
static bool G_PickupGrenadeLauncher(GameClient *cl, GameEntity *ent) {

  const bool pickup = G_PickupWeapon(cl, ent);
  if (pickup) {
    const GameItemTag weapon = ent->item->def.tag == WEAPON_QUAKE2_GRENADE_LAUNCHER
      ? WEAPON_QUAKE2_HAND_GRENADE : WEAPON_HAND_GRENADE;
    if (!cl->inventory[weapon]) {
      cl->inventory[weapon]++;
    }
  }

  return pickup;
}
#endif

#if G_PICKUPS
/**
 * @brief Handles pickup of a health item, healing the player according to health type rules.
 */
static bool G_PickupHealth(GameClient *cl, GameEntity *ent) {
  int32_t h, max;

  const uint16_t tag = ent->item->def.tag;

  const bool alwaysAdd = tag == HEALTH_SMALL;
  const bool alwaysPickup = (tag == HEALTH_SMALL || tag == HEALTH_MEGA || tag == HEALTH_QUAKE_MEGA);

  if (cl->entity->health < cl->entity->maxHealth || alwaysAdd || alwaysPickup) {

    h = cl->entity->health + ent->item->def.quantity; // target health points
    max = cl->entity->maxHealth;

    if (alwaysPickup) { // resolve max
      if (h > max && cl) {
        if (tag == HEALTH_MEGA || tag == HEALTH_QUAKE_MEGA) {
          cl->boostTime = gameLevel.time + 1000;
        }
        max = cl->maxBoostHealth;
      }
    } else if (alwaysAdd) {
      max = INT16_MAX;
    }
    if (h > max) { // and enforce it
      h = max;
    }

    cl->entity->health = h;

    switch (tag) {
      case HEALTH_SMALL:
        G_SetItemRespawn(ent, g_balanceHealthSmallRespawn->integer * 1000);
        break;
      case HEALTH_MEDIUM:
        G_SetItemRespawn(ent, g_balanceHealthMediumRespawn->integer * 1000);
        break;
      case HEALTH_LARGE:
        G_SetItemRespawn(ent, g_balanceHealthLargeRespawn->integer * 1000);
        break;
      case HEALTH_MEGA:
        G_SetItemRespawn(ent, g_balanceHealthMegaRespawn->integer * 1000);
        break;
      case HEALTH_QUAKE_MEDIUM:
        G_SetItemRespawn(ent, g_balanceHealthMediumRespawn->integer * 1000);
        break;
      case HEALTH_QUAKE_LARGE:
        G_SetItemRespawn(ent, g_balanceHealthLargeRespawn->integer * 1000);
        break;
      case HEALTH_QUAKE_MEGA:
        G_SetItemRespawn(ent, g_balanceHealthMegaRespawn->integer * 1000);
        break;
    }

    return true;
  }

  return false;
}
#endif

/**
 * @brief Megahealth stays hidden until its carrier loses the excess health.
 */
static void G_Quake2MegaHealthThink(GameEntity *ent) {
  const GameEntity *carrier = ent->owner;
  if (carrier && carrier->inUse && !carrier->dead &&
      carrier->s.spawnId == ent->timestamp && carrier->health > carrier->maxHealth) {
    ent->nextThink = gameLevel.time + 1000;
    return;
  }
  ent->owner = NULL;
  G_SetItemRespawn(ent, 20000);
}

#if G_PICKUPS
/**
 * @brief Quake II health ignores the normal cap for stimpacks and megahealth.
 */
static bool G_PickupQuake2Health(GameClient *cl, GameEntity *ent) {
  const GameItemTag tag = ent->item->def.tag;
  const bool ignoreMax = tag == HEALTH_QUAKE2_SMALL || tag == HEALTH_QUAKE2_MEGA;
  if (!ignoreMax && cl->entity->health >= cl->entity->maxHealth) {
    return false;
  }
  const int32_t amount = ent->count ? ent->count : ent->item->def.quantity;
  cl->entity->health = Mini(cl->entity->health + amount,
                           ignoreMax ? INT16_MAX : cl->entity->maxHealth);
  if (tag == HEALTH_QUAKE2_MEGA) {
    cl->boostTime = gameLevel.time + 5000;
  }
  if (!(ent->spawnFlags & SF_ITEM_DROPPED)) {
    G_SetItemRespawn(ent, tag == HEALTH_QUAKE2_MEGA ? 20000 : 30000);
    if (tag == HEALTH_QUAKE2_MEGA) {
      ent->owner = cl->entity;
      ent->timestamp = cl->entity->s.spawnId;
      ent->Think = G_Quake2MegaHealthThink;
      ent->nextThink = gameLevel.time + 5000;
    }
  }
  return true;
}
#endif

/**
 * @return The `GameArmorInfo` for the specified item.
 */
const GameArmorInfo *G_ArmorInfo(const GameItem *armor) {
  static const GameArmorInfo armorInfo[] = {
    { ARMOR_QUAKE2_JACKET, 0.3, 0.0 },
    { ARMOR_QUAKE2_COMBAT, 0.6, 0.3 },
    { ARMOR_QUAKE2_BODY,   0.8, 0.6 },
    { ARMOR_QUAKE_JACKET, 0.3, 0.0 },
    { ARMOR_QUAKE_COMBAT, 0.6, 0.0 },
    { ARMOR_QUAKE_BODY,   0.8, 0.0 },
    { ARMOR_BODY,         0.8, 0.6 },
    { ARMOR_COMBAT,       0.6, 0.3 },
    { ARMOR_JACKET,       0.3, 0.0 }
  };

  if (!armor) {
    return NULL;
  }

  for (size_t i = 0; i < lengthof(armorInfo); i++) {
    if (armor->def.tag == armorInfo[i].tag) {
      return &armorInfo[i];
    }
  }

  return NULL;
}

/**
 * @brief Resolves an armor pickup without applying it: the client loses `drop`, and has `count`
 * of `give`. A shard is always taken, even at the cap, which still limits it: it adds to the
 * client's armor, or gives jacket armor. A client with no armor takes any. Quake armor replaces the
 * client's armor, with no salvage, only if its protection times its quantity is greater (Quake's
 * effective score). Quake II armor that protects more replaces it, and keeps the old armor in
 * proportion to their protections, as q2pro does. Quake II armor that protects as much or less adds
 * to the client's armor in proportion to their protections, if that adds anything below the
 * armor's maximum and the client's cap.
 * @return True if the client takes the armor.
 */
bool G_ResolveArmorPickup(const GameClient *cl, const GameItem *newArmor, const GameItem **drop,
                          const GameItem **give, int16_t *count) {

  const GameItem *currentArmor = G_ClientArmor(cl);

  const GameArmorInfo *newInfo = G_ArmorInfo(newArmor);
  const GameArmorInfo *currentInfo = G_ArmorInfo(currentArmor);

  *drop = NULL;
  *give = NULL;
  *count = 0;

  if (newArmor->def.tag == ARMOR_SHARD || newArmor->def.tag == ARMOR_QUAKE2_SHARD) {
    if (currentArmor) {
      *give = currentArmor;
      *count = Clampf(cl->inventory[currentArmor->def.tag] + newArmor->def.quantity, 0,
                      cl->maxArmor);
    } else {
      *give = &gameItems[newArmor->def.tag == ARMOR_QUAKE2_SHARD
                         ? ARMOR_QUAKE2_JACKET : ARMOR_JACKET];
      *count = Clampf((int16_t) newArmor->def.quantity, 0, cl->maxArmor);
    }

    return true;
  }

  if (!currentArmor) {
    *give = newArmor;
    *count = Clampf((int16_t) newArmor->def.quantity, 0, cl->maxArmor);

    return true;
  }

  if (newArmor->def.tag >= ARMOR_QUAKE_JACKET && newArmor->def.tag <= ARMOR_QUAKE_BODY) {
    const float currentScore = currentInfo->normalProtection * cl->inventory[currentArmor->def.tag];
    const float newScore = newInfo->normalProtection * newArmor->def.quantity;

    if (newScore > currentScore) {
      *drop = currentArmor;
      *give = newArmor;
      *count = Clampf((int16_t) newArmor->def.quantity, 0, cl->maxArmor);
      return true;
    }

    return false;
  }

  if (newInfo->normalProtection > currentInfo->normalProtection) {
    const float salvage = currentInfo->normalProtection / newInfo->normalProtection;
    const int16_t salvageCount = salvage * cl->inventory[currentArmor->def.tag];

    const int16_t newCount = Clampf(salvageCount + newArmor->def.quantity, 0, newArmor->def.max);

    *drop = currentArmor;
    *give = newArmor;
    *count = Clampf(newCount, 0, cl->maxArmor);

    return true;
  }

  const float salvage = newInfo->normalProtection / currentInfo->normalProtection;
  const int16_t salvageCount = salvage * newArmor->def.quantity;

  int16_t newCount = salvageCount + cl->inventory[currentArmor->def.tag];
  newCount = Clampf(newCount, 0, currentArmor->def.max);

  if (cl->inventory[currentArmor->def.tag] < newCount &&
          cl->inventory[currentArmor->def.tag] < cl->maxArmor) {
    *give = currentArmor;
    *count = Clampf(newCount, 0, cl->maxArmor);
    return true;
  }

  return false;
}

#if G_PICKUPS
/**
 * @brief Handles pickup of an armor item, merging with or replacing the client's existing armor.
 */
static bool G_PickupArmor(GameClient *cl, GameEntity *ent) {

  const GameItem *newArmor = ent->item;

  const GameItem *drop, *give;
  int16_t count;

  const bool taken = G_ResolveArmorPickup(cl, newArmor, &drop, &give, &count);

  if (drop) {
    cl->inventory[drop->def.tag] = 0;
  }

  if (give) {
    cl->inventory[give->def.tag] = count;
  }

  if (taken && !(ent->spawnFlags & SF_ITEM_DROPPED)) {
    switch (newArmor->def.tag) {
      case ARMOR_SHARD:
        G_SetItemRespawn(ent, g_balanceArmorShardRespawn->integer * 1000);
        break;
      case ARMOR_JACKET:
        G_SetItemRespawn(ent, g_balanceArmorJacketRespawn->integer * 1000);
        break;
      case ARMOR_COMBAT:
        G_SetItemRespawn(ent, g_balanceArmorCombatRespawn->integer * 1000);
        break;
      case ARMOR_BODY:
        G_SetItemRespawn(ent, g_balanceArmorBodyRespawn->integer * 1000);
        break;
      case ARMOR_QUAKE_JACKET:
        G_SetItemRespawn(ent, g_balanceArmorJacketRespawn->integer * 1000);
        break;
      case ARMOR_QUAKE_COMBAT:
        G_SetItemRespawn(ent, g_balanceArmorCombatRespawn->integer * 1000);
        break;
      case ARMOR_QUAKE_BODY:
        G_SetItemRespawn(ent, g_balanceArmorBodyRespawn->integer * 1000);
        break;
      default:
        G_Debug("Invalid armor tag: %d\n", newArmor->def.tag);
        break;
    }
  }

  return taken;
}

/**
 * @brief Quake II armor uses salvage and a twenty-second deathmatch respawn.
 */
static bool G_PickupQuake2Armor(GameClient *cl, GameEntity *ent) {
  const GameItem *drop, *give;
  int16_t count;
  if (!G_ResolveArmorPickup(cl, ent->item, &drop, &give, &count)) {
    return false;
  }
  if (drop) {
    cl->inventory[drop->def.tag] = 0;
  }
  if (give) {
    cl->inventory[give->def.tag] = count;
  }
  if (!(ent->spawnFlags & SF_ITEM_DROPPED)) {
    G_SetItemRespawn(ent, 20000);
  }
  return true;
}
#endif

/**
 * @brief The tail of the `G_ResetDroppedItem` chain, disposing of an item that
 * has left the world. Features that would rather recycle it install over the
 * top.
 */
static void G_ResetDroppedItem_Common(GameEntity *ent) {
  G_FreeEntity(ent);
}

GameResetDroppedItemHook G_ResetDroppedItem = G_ResetDroppedItem_Common;

/**
 * @brief Sets the expiration timer and think function for a dropped item entity.
 */
static void G_DropItem_SetExpiration(GameEntity *ent) {

  ent->Think = G_ResetDroppedItem;

  uint32_t expiration;
  if (ent->item->def.type == ITEM_TYPE_POWERUP) { // expire from last touch
    expiration = ent->timestamp - gameLevel.time;
  } else if (ent->item->def.type == ITEM_TYPE_BACKPACK) { // as in QuakeWorld
    expiration = 120000;
  } else { // general case
    expiration = 30000;
  }

  const int32_t contents = gi.PointContents(ent->s.origin);

  if (contents & CONTENTS_LAVA) { // expire more quickly in lava
    expiration /= 5;
  }
  if (contents & CONTENTS_SLIME) { // and slime
    expiration /= 2;
  }

  ent->nextThink = gameLevel.time + expiration;
}

/**
 * @brief Think function for dropped items that waits until the item lands before setting its expiration.
 */
static void G_DropItem_Think(GameEntity *ent) {

  // continue to think as we drop to the floor
  if (ent->ground.ent || (gi.PointContents(ent->s.origin) & CONTENTS_MASK_LIQUID)) {
    G_DropItem_SetExpiration(ent);
  } else {
    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }
}

/**
 * @brief Touch callback that handles item pickup when a player contacts an item entity.
 */
void G_TouchItem(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  // an item that was dropped ignores whoever dropped it for a moment; one that
  // nobody dropped ignores everybody, so an item placed by the game cannot be
  // taken the instant it appears
  if (ent->touchTime > gameLevel.time) {
    if (ent->owner == NULL || other == ent->owner) {
      return;
    }
  }

  if (!other->client) {
    return;
  }

  if (other->dead) {
    return; // dead people can't pickup
  }

  if (!ent->item->Pickup) {
    return; // item can't be picked up
  }

  // if we still haven't thunk from being dropped, set the expiration now
  if (ent->Think == G_DropItem_Think) {
    G_DropItem_SetExpiration(ent);
  }

  GameClient *cl = other->client;

  const bool pickup = ent->item->Pickup(cl, ent);
  if (pickup) {
    G_Ai_Hear(other, AI_HEAR_PICKUP_DISTANCE);
    G_Ai_ItemTaken(ent, other);

    // show icon and name on status bar
    uint16_t tag = ent->item->def.tag;

    if ((cl->ps.stats[STAT_PICKUP] & ~STAT_TOGGLE_BIT) == tag) {
      tag |= STAT_TOGGLE_BIT;
    }

    cl->ps.stats[STAT_PICKUP] = tag;
    
    if (ent->item->Use) {
      cl->lastPickup = ent->item;
    }
    cl->pickupMsgTime = gameLevel.time + 3000;

    if (ent->item->def.pickupSound) {
      G_MulticastSound(&(const GamePlaySound) {
        .index = ent->item->pickupSoundIndex,
        .origin = &other->s.origin,
      }, MULTICAST_PHS);
    }

    other->s.event = EV_ITEM_PICKUP;
    other->s.eventData = ent->item->def.tag;
  }

  if (!(ent->spawnFlags & SF_ITEM_TARGETS_USED)) {
    G_UseTargets(ent, other);
    ent->spawnFlags |= SF_ITEM_TARGETS_USED;
  }

  if (pickup) {
    if (ent->spawnFlags & SF_ITEM_DROPPED) {
      G_FreeEntity(ent);
    }
  }
}

/**
 * @brief Handles the mechanics of dropping items, but does not adjust the client's
 * inventory. That is left to the caller.
 */
GameEntity *G_DropItem(GameClient *cl, const GameItem *item) {
  Vec3 forward;

  GameEntity *it = G_AllocEntity(item->def.classname);
  it->owner = cl->entity;

  it->bounds = Box3_Scale(ITEM_BOUNDS, ITEM_SCALE);

  it->solid = SOLID_TRIGGER;

  // resolve forward direction and project origin
  if (cl->entity->dead) {
    Vec3_Vectors(MakeVec3(.0f, cl->angles.y, .0f), &forward, NULL, NULL);
    it->s.origin = Vec3_Fmaf(cl->entity->s.origin, 24.f, forward);
  } else {
    Vec3_Vectors(cl->entity->s.angles, &forward, NULL, NULL);
    it->s.origin = cl->entity->s.origin;
    it->s.origin.z -= it->bounds.mins.z;
  }

  const CollisionTrace tr = gi.Trace(it->s.origin, it->s.origin, it->bounds, cl->entity, CONTENTS_MASK_SOLID);

  it->item = item;

  // we're in a bad spot, forget it
  if (tr.startSolid) {
    G_ResetDroppedItem(it);

    return NULL;
  }

  it->s.origin = tr.end;

  it->spawnFlags |= SF_ITEM_DROPPED;
  it->moveType = MOVE_TYPE_BOUNCE;
  it->Touch = G_TouchItem;
  it->s.effects = item->def.effects | EF_MODULATE;

  if (item->def.lightRadius) {
    it->s.effects |= EF_LIGHT | EF_LIGHT_PULSE;
    it->s.color = Color_Color32(Color3fv(item->def.lightColor));
    it->s.termination.x = item->def.lightRadius;
  }
  it->touchTime = gameLevel.time + 1000;

  it->s.model1 = item->modelIndex;

#if defined(G_CTF)
  // a dropped flag tints itself by its team, as G_SpawnItem has the flag at its base do
  if (item->def.type == ITEM_TYPE_FLAG) {
    it->s.animation1 = item->def.tag - FLAG_FIRST;
  }
#endif

  if (item->def.type == ITEM_TYPE_WEAPON) {
    const GameItem *ammo = item->def.ammo ? &gameItems[item->def.ammo] : NULL;
    if (ammo) {
      it->health = ammo->def.quantity;
    }
  }

  it->velocity = Vec3_Scale(forward, 100.0);
  it->velocity.z = 300.0 + (Randomf() * 50.0);

  it->Think = G_DropItem_Think;
  it->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(it);

  return it;
}

/**
 * @brief The tail of the `G_ResolveInventoryItem` chain, resolving "weapon" to the client's
 * weapon, "ammo" to that weapon's ammo, and any other name against the item list.
 */
static const GameItem *G_ResolveInventoryItem_Common(GameClient *cl, const char *name) {

  if (cl->weapon) {
    if (!Str_CaseCompare(name, "weapon")) {
      return cl->weapon;
    }

    if (!Str_CaseCompare(name, "ammo") && cl->weapon->def.ammo) {
      return &gameItems[cl->weapon->def.ammo];
    }
  }

  for (GameItemTag tag = WEAPON_FIRST; tag < ITEM_TOTAL; tag++) {
    const GameItem *item = &gameItems[tag];
    if (cl->inventory[tag] && !Str_CaseCompare(item->def.name, name)) {
      return item;
    }
  }
  return G_FindItem(name);
}

GameResolveInventoryItemHook G_ResolveInventoryItem = G_ResolveInventoryItem_Common;

/**
 * @brief Drops the given item from the client's inventory, reporting to them
 * when they can not.
 */
void G_DropInventoryItem(GameClient *cl, const GameItem *it) {

  const char *name = it->def.name;

  // instagib and arena play with the weapons the client spawns with, so only those stay
  const GamePlayId gameplay = gameLevel.gameplay & ~GAMEPLAY_TEAMS;
  if (gameplay == GAMEPLAY_INSTAGIB || gameplay == GAMEPLAY_ARENA) {
    if (it->def.type == ITEM_TYPE_WEAPON || it->def.type == ITEM_TYPE_AMMO) {
      return;
    }
  }

  if (cl->entity->dead) {
    return;
  }

  if (!it->Drop) {
    gi.ClientPrint(cl, PRINT_HIGH, "Item can not be dropped\n");
    return;
  }

  const GameItemTag index = it->def.tag;

  if (cl->inventory[index] == 0) {
    gi.ClientPrint(cl, PRINT_HIGH, "Out of item: %s\n", name);
    return;
  }

  int32_t dropQuantity;

  if (it->def.type == ITEM_TYPE_AMMO) {
    dropQuantity = it->def.quantity;
  } else {
    dropQuantity = 1;
  }

  if (cl->inventory[index] < dropQuantity) {
    gi.ClientPrint(cl, PRINT_HIGH, "Quantity too low: %s\n", name);
    return;
  }

  cl->inventory[index] -= dropQuantity;
  cl->lastDropped = it;

  it->Drop(cl, it);

  // adjust weapon if we need to, cancelling a change to the weapon that was dropped
  if (it->def.type == ITEM_TYPE_WEAPON && !cl->inventory[index]) {
    if (cl->nextWeapon ? cl->nextWeapon == it : cl->weapon == it) {
      cl->weaponChangeTime = 0;
      G_UseBestWeapon(cl);
    }
  }
}

/**
 * @brief Use callback that reveals a hidden item and enables it for pickup, unless the gameplay
 * withholds it.
 */
static void G_UseItem(GameEntity *ent, GameEntity *other, GameEntity *activator) {

  if (G_InhibitItem(ent)) {
    return;
  }

  ent->serverFlags &= ~SVF_NO_CLIENT;
  ent->Use = NULL;

  if (ent->spawnFlags & SF_ITEM_NO_TOUCH) {
    ent->solid = SOLID_BOX;
    ent->Touch = NULL;
  } else {
    ent->solid = SOLID_TRIGGER;
    ent->Touch = G_TouchItem;
  }

  gi.LinkEntity(ent);
}

/**
 * @return True if the item is placed as the level starts, rather than withheld, or left to take its
 * turn: of a team of items, only the first that the gameplay does not withhold is placed.
 */
static bool G_ItemStartsLevel(const GameEntity *ent) {

  if (G_InhibitItem(ent)) {
    return false;
  }

  if (ent->flags & FL_TEAM_SLAVE) {
    for (const GameEntity *e = ent->teamMaster; e && e != ent; e = e->teamNext) {
      if (!e->item || !G_InhibitItem(e)) {
        return false;
      }
    }
  }

  return true;
}

/**
 * @brief Reset the item's interaction state based on the current game state.
 */
static void G_ResetItem_Common(GameEntity *ent) {

  ent->solid = SOLID_TRIGGER;
  ent->serverFlags &= ~SVF_NO_CLIENT;
  ent->Touch = G_TouchItem;

  if (ent->spawnFlags & SF_ITEM_TRIGGER) {
    ent->serverFlags |= SVF_NO_CLIENT;
    ent->solid = SOLID_NOT;
    ent->Use = G_UseItem;
  }

  if (ent->spawnFlags & SF_ITEM_NO_TOUCH) {
    ent->solid = SOLID_BOX;
    ent->Touch = NULL;
  }

  if (!G_ItemStartsLevel(ent)) {
    ent->serverFlags |= SVF_NO_CLIENT;
    ent->solid = SOLID_NOT;
  }

  // if we were mid-respawn, get us out of it
  if (ent->Think == G_ItemRespawn || ent->Think == G_Quake2MegaHealthThink) {
    ent->owner = NULL;
    ent->nextThink = 0;
    ent->Think = NULL;
  }

  gi.LinkEntity(ent);
}

GameResetItemHook G_ResetItem = G_ResetItem_Common;

/**
 * @brief The tail of the `G_InhibitItem` chain: arena and instagib play with
 * whatever the client spawns with.
 */
static bool G_InhibitItem_Common(const GameEntity *ent) {
  const GamePlayId gameplay = gameLevel.gameplay & ~GAMEPLAY_TEAMS;
  return gameplay == GAMEPLAY_ARENA || gameplay == GAMEPLAY_INSTAGIB;
}

GameInhibitItemHook G_InhibitItem = G_InhibitItem_Common;

/**
 * @brief Drops the specified item to the floor and sets up interaction
 * properties (Touch, Use, move type, ..).
 */
static void G_ItemDropToFloor(GameEntity *ent) {
  CollisionTrace tr;
  Vec3 dest;
  bool dropNode = false;

  ent->velocity = Vec3_Zero();
  dest = ent->s.origin;

  if (!(ent->spawnFlags & SF_ITEM_HOVER)) {
    ent->moveType = MOVE_TYPE_BOUNCE;
    dropNode = true;
  } else {
    ent->moveType = MOVE_TYPE_FLY;
  }

  tr = gi.Trace(ent->s.origin, dest, ent->bounds, ent, CONTENTS_MASK_SOLID);
  if (tr.startSolid) {
    // try thinner box
    G_Debug("%s in too small of a spot for large box, correcting..\n", etos(ent));
    ent->bounds.maxs.z /= 2.0;

    tr = gi.Trace(ent->s.origin, dest, ent->bounds, ent, CONTENTS_MASK_SOLID);
    if (tr.startSolid) {

      G_Debug("%s still can't fit, trying Q2 box..\n", etos(ent));

      ent->bounds = Box3_Expand3(ent->bounds, MakeVec3(-2.f, -2.f, -2.f));

      // try Quake 2 box
      tr = gi.Trace(ent->s.origin, dest, ent->bounds, ent, CONTENTS_MASK_SOLID);
      if (tr.startSolid) {

        G_Debug("%s trying higher, last attempt..\n", etos(ent));

        ent->s.origin.z += 8.0;

        // make an effort to come up out of the floor (broken maps)
        tr = gi.Trace(ent->s.origin, ent->s.origin, ent->bounds, ent, CONTENTS_MASK_SOLID);
        if (tr.startSolid) {
          G_Warn("%s start_solid\n", etos(ent));
          G_FreeEntity(ent);
          return;
        }
      }
    }
  }

  G_ResetItem(ent);

  if (dropNode) {
    G_Ai_Node_AddEntity(ent);
  }
}

/**
 * @brief Precaches all data needed for a given item.
 * This will be called for each item spawned in a level,
 * and for each item in each client's inventory.
 */
void G_PrecacheItem(const GameItem *it) {
  const char *s, *start;
  char data[MAX_QPATH];
  ptrdiff_t len;

  if (!it) {
    return;
  }

  if (it->def.pickupSound) {
    gi.SoundIndex(it->def.pickupSound);
  }
  if (it->def.model) {
    gi.ModelIndex(it->def.model);
  }
  if (it->def.icon) {
    gi.ImageIndex(it->def.icon);
  }

  // parse everything for its ammo
  if (it->def.ammo) {
    const GameItem *ammo = &gameItems[it->def.ammo];

    if (ammo != it) {
      G_PrecacheItem(ammo);
    }
  }

  // parse the space-separated precache string for other items
  s = it->def.precaches;
  if (!s || !s[0]) {
    return;
  }

  while (*s) {
    start = s;
    while (*s && *s != ' ') {
      s++;
    }

    len = s - start;
    if (len >= MAX_QPATH || len < 5) {
      G_Error("%s has bad precache string\n", it->def.classname);
    }
    memcpy(data, start, len);
    data[len] = '\0';
    if (*s) {
      s++;
    }

    // determine type based on extension
    const size_t dlen = Str_Length(data);
    if ((dlen >= 4 && (!Str_Compare(data + dlen - 4, ".md3") || !Str_Compare(data + dlen - 4, ".obj")))) {
      gi.ModelIndex(data);
    } else if (dlen >= 4 && (!Str_Compare(data + dlen - 4, ".wav") || !Str_Compare(data + dlen - 4, ".ogg"))) {
      gi.SoundIndex(data);
    } else if (dlen >= 4 && (!Str_Compare(data + dlen - 4, ".png") || !Str_Compare(data + dlen - 4, ".jpg") || !Str_Compare(data + dlen - 4, ".tga") ||
                             !Str_Compare(data + dlen - 4, ".jxl"))) {
      gi.ImageIndex(data);
    } else {
      G_Error("%s has unknown data type\n", it->def.classname);
    }
  }
}

static void G_SetupItem(GameItem *it);

/**
 * @brief Sets the clipping size and plants the object on the floor.
 *
 * Items can't be immediately dropped to floor, because they might
 * be on an entity that hasn't spawned yet.
 */
void G_SpawnItem(GameEntity *ent, const GameItem *item) {

  ent->item = item;
  G_PrecacheItem(ent->item);

  ent->bounds = Box3_Scale(ITEM_BOUNDS, ITEM_SCALE);

  if (ent->model) {
    ent->s.model1 = gi.ModelIndex(ent->model);
  } else {
    G_SetupItem((GameItem *) ent->item);
    ent->s.model1 = ent->item->modelIndex;
  }

  ent->s.effects = item->def.effects | EF_MODULATE;

  if (item->def.lightRadius) {
    ent->s.effects |= EF_LIGHT | EF_LIGHT_PULSE;
    ent->s.color = Color_Color32(Color3fv(item->def.lightColor));
    ent->s.termination.x = item->def.lightRadius;
  }

  // weapons override the health field to store their ammo count
  if (ent->item->def.type == ITEM_TYPE_WEAPON) {
    const GameItem *ammo = ent->item->def.ammo ? &gameItems[ent->item->def.ammo] : NULL;
    if (ammo) {
      ent->health = ammo->def.quantity;
    } else {
      ent->health = 0;
    }
  }

#if defined(G_CTF)
  // the flags override animation1 to tint themselves by team, 0-based
  if (ent->item->def.type == ITEM_TYPE_FLAG) {
    ent->s.animation1 = item->def.tag - FLAG_FIRST;
  }
#endif

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS * 2;
  ent->Think = G_ItemDropToFloor;
}

/**
 * @brief The item list; allocated and initialized in `G_InitItems`.
 */
GameItem *gameItems;

/**
 * @brief Returns true if the item belongs to the active item set.
 */
bool G_ItemAvailable(const GameItem *item) {
  return GameItems_MapTag(gameLevel.items, item->def.tag) == item->def.tag;
}

/**
 * @brief Grenade ammo comes with the means to throw it: grant the hand grenade weapon.
 * @return True if the weapon was newly granted.
 */
static bool G_GrantHandGrenade(GameClient *cl, GameItemTag ammo) {

  if (ammo != AMMO_GRENADES && ammo != AMMO_QUAKE2_GRENADES) {
    return false;
  }

  const GameItemTag weapon = ammo == AMMO_QUAKE2_GRENADES
    ? WEAPON_QUAKE2_HAND_GRENADE : WEAPON_HAND_GRENADE;

  if (!cl->inventory[ammo] || cl->inventory[weapon]) {
    return false;
  }

  cl->inventory[weapon] = 1;
  return true;
}

/**
 * @see g_item.h
 */
void G_Quake2BackpackContents(GameBackpack *backpack) {

  static const struct {
    GameItemTag tag;
    int16_t count;
  } bonus[] = {
    { AMMO_QUAKE2_BULLETS, 30 },
    { AMMO_QUAKE2_SHELLS, 15 },
    { AMMO_QUAKE2_CELLS, 30 },
    { AMMO_QUAKE2_GRENADES, 5 },
    { AMMO_QUAKE2_ROCKETS, 5 },
    { AMMO_QUAKE2_SLUGS, 10 },
  };

  memset(backpack, 0, sizeof(*backpack));

  for (size_t i = 0; i < lengthof(bonus); i++) {
    const GameItemTag tag = GameItems_MapTag(gameLevel.items, bonus[i].tag);
    if (!tag) {
      continue;
    }

    backpack->ammo[tag - AMMO_FIRST] = bonus[i].count;

    if (tag == AMMO_GRENADES) {
      backpack->weapons |= 1ull << (WEAPON_HAND_GRENADE - WEAPON_FIRST);
    } else if (tag == AMMO_QUAKE2_GRENADES) {
      backpack->weapons |= 1ull << (WEAPON_QUAKE2_HAND_GRENADE - WEAPON_FIRST);
    }
  }
}

/**
 * @brief Handles pickup of the Quake II ammo pack, which raises the client's ammo capacity for as
 * long as it is held, and tops off a little of each ammo the level uses.
 */
static bool G_PickupQuake2Backpack(GameClient *cl, GameEntity *ent) {

  if (cl->inventory[BACKPACK_QUAKE2]) {
    return false;
  }

  cl->inventory[BACKPACK_QUAKE2] = 1;

  GameBackpack contents;
  G_Quake2BackpackContents(&contents);

  for (GameItemTag tag = AMMO_FIRST; tag < AMMO_LAST; tag++) {
    const int16_t count = contents.ammo[tag - AMMO_FIRST];
    if (count) {
      G_AddAmmo(cl, &gameItems[tag], count);
      G_GrantHandGrenade(cl, tag);
    }
  }

  if (!(ent->spawnFlags & SF_ITEM_DROPPED)) {
    G_SetItemRespawn(ent, 60000);
  }

  return true;
}

/**
 * @brief Handles pickup of a backpack dropped by a fragged player, granting its weapons and ammo.
 * @return False if the backpack holds nothing the client could use.
 */
static bool G_PickupBackpack(GameClient *cl, GameEntity *ent) {

  const GameBackpack *backpack = &ent->backpack;
  bool pickup = false;

  uint64_t owned = 0;

  for (GameItemTag tag = WEAPON_FIRST; tag < WEAPON_LAST; tag++) {
    const uint64_t bit = 1ull << (tag - WEAPON_FIRST);
    if (!(backpack->weapons & bit)) {
      continue;
    }
    if (cl->inventory[tag]) {
      owned |= bit;
    } else {
      cl->inventory[tag] = 1;
      pickup = true;
    }
  }

  for (GameItemTag tag = AMMO_FIRST; tag < AMMO_LAST; tag++) {
    const int16_t count = backpack->ammo[tag - AMMO_FIRST];
    if (!count) {
      continue;
    }

    const int16_t before = cl->inventory[tag];
    if (G_AddAmmo(cl, &gameItems[tag], count) && cl->inventory[tag] > before) {
      pickup = true;
    }

    if (G_GrantHandGrenade(cl, tag)) {
      pickup = true;
    }
  }

  if (!pickup) {
    return false;
  }

  // switch to the first weapon the pack leaves the client able to fire, preferring new ones
  const GameItem *candidate = NULL;
  bool candidateOwned = true;

  for (GameItemTag tag = WEAPON_FIRST; tag < WEAPON_LAST; tag++) {
    const uint64_t bit = 1ull << (tag - WEAPON_FIRST);
    if (!(backpack->weapons & bit)) {
      continue;
    }

    const GameItem *weapon = &gameItems[tag];
    if (weapon->def.ammo && cl->inventory[weapon->def.ammo] < weapon->def.quantity) {
      continue;
    }

    const bool hadWeapon = (owned & bit) != 0;
    if (!candidate || (candidateOwned && !hadWeapon)) {
      candidate = weapon;
      candidateOwned = hadWeapon;
    }
  }

  if (candidate) {
    G_AutoSwitchWeapon(cl, candidate, candidateOwned);
  }

  return true;
}

/**
 * @brief The tail of the `G_InitItem` chain, answering for the deathmatch item
 * types and erroring on any other.
 */
static void G_InitItem_Common(GameItem *it) {

  switch (it->def.type) {
    case ITEM_TYPE_ARMOR:
#if G_PICKUPS
      it->Pickup = it->def.tag >= ARMOR_QUAKE2_SHARD ? G_PickupQuake2Armor : G_PickupArmor;
#endif
      break;

    case ITEM_TYPE_WEAPON:
      it->Pickup = G_PickupWeapon;
      it->Use = G_UseWeapon;
      it->Drop = G_DropWeapon;

#if G_WEAPONS
      if (it->def.tag >= WEAPON_QUAKE2_BLASTER) {
        switch (it->def.tag) {
          case WEAPON_QUAKE2_BLASTER: it->Think = G_FireQuake2Blaster; it->Drop = NULL; break;
          case WEAPON_QUAKE2_SHOTGUN: it->Think = G_FireQuake2Shotgun; break;
          case WEAPON_QUAKE2_SUPER_SHOTGUN: it->Think = G_FireQuake2SuperShotgun; break;
          case WEAPON_QUAKE2_MACHINEGUN: it->Think = G_FireQuake2Machinegun; break;
          case WEAPON_QUAKE2_CHAINGUN: it->Think = G_FireQuake2Chaingun; break;
          case WEAPON_QUAKE2_HAND_GRENADE: it->Think = G_FireQuake2HandGrenade; it->Drop = NULL; break;
          case WEAPON_QUAKE2_GRENADE_LAUNCHER:
            it->Think = G_FireQuake2GrenadeLauncher;
            it->Pickup = G_PickupGrenadeLauncher;
            break;
          case WEAPON_QUAKE2_ROCKET_LAUNCHER: it->Think = G_FireQuake2RocketLauncher; break;
          case WEAPON_QUAKE2_HYPERBLASTER: it->Think = G_FireQuake2Hyperblaster; break;
          case WEAPON_QUAKE2_RAILGUN: it->Think = G_FireQuake2Railgun; break;
          case WEAPON_QUAKE2_BFG: it->Think = G_FireQuake2BFG; break;
          default: G_Error("Invalid Quake II weapon %s\n", it->def.classname);
        }
        break;
      }

      if (!Str_Compare(it->def.classname, "weapon_blaster") ||
          !Str_Compare(it->def.classname, "weapon_handgrenades")) {
        it->Drop = NULL;
      } else if (!Str_Compare(it->def.classname, "weapon_grenadelauncher")) {
        it->Pickup = G_PickupGrenadeLauncher;
      }

      if (!Str_Compare(it->def.classname, "weapon_blaster")) {
        it->Think = G_FireBlaster;
      } else if (!Str_Compare(it->def.classname, "weapon_shotgun")) {
        it->Think = G_FireShotgun;
      } else if (!Str_Compare(it->def.classname, "weapon_supershotgun")) {
        it->Think = G_FireSuperShotgun;
      } else if (!Str_Compare(it->def.classname, "weapon_machinegun")) {
        it->Think = G_FireMachinegun;
      } else if (!Str_Compare(it->def.classname, "weapon_handgrenades")) {
        it->Think = G_FireHandGrenade;
      } else if (!Str_Compare(it->def.classname, "weapon_grenadelauncher")) {
        it->Think = G_FireGrenadeLauncher;
      } else if (!Str_Compare(it->def.classname, "weapon_rocketlauncher")) {
        it->Think = G_FireRocketLauncher;
      } else if (!Str_Compare(it->def.classname, "weapon_hyperblaster")) {
        it->Think = G_FireHyperblaster;
      } else if (!Str_Compare(it->def.classname, "weapon_lightning")) {
        it->Think = G_FireLightning;
      } else if (!Str_Compare(it->def.classname, "weapon_railgun")) {
        it->Think = G_FireRailgun;
      } else if (!Str_Compare(it->def.classname, "weapon_bfg")) {
        it->Think = G_FireBfg;
      } else if (!Str_Compare(it->def.classname, "weapon_quake_shotgun")) {
        it->Think = G_FireQuakeShotgun;
      } else if (!Str_Compare(it->def.classname, "weapon_quake_supershotgun")) {
        it->Think = G_FireQuakeSuperShotgun;
      } else if (!Str_Compare(it->def.classname, "weapon_quake_nailgun")) {
        it->Think = G_FireQuakeNailgun;
      } else if (!Str_Compare(it->def.classname, "weapon_quake_supernailgun")) {
        it->Think = G_FireQuakeSuperNailgun;
      } else if (!Str_Compare(it->def.classname, "weapon_quake_grenadelauncher")) {
        it->Think = G_FireQuakeGrenadeLauncher;
      } else if (!Str_Compare(it->def.classname, "weapon_quake_rocketlauncher")) {
        it->Think = G_FireQuakeRocketLauncher;
      } else if (!Str_Compare(it->def.classname, "weapon_quake_thunderbolt")) {
        it->Think = G_FireQuakeThunderbolt;
      }
#endif
      break;

    case ITEM_TYPE_AMMO:
      it->Pickup = G_PickupAmmo;
      it->Drop = G_DropItem;
      if (!Str_Compare(it->def.classname, "ammo_grenades") ||
          it->def.tag == AMMO_QUAKE2_GRENADES) {
        it->Pickup = G_PickupGrenades;
        it->Use = G_UseGrenades;
      }
      break;

    case ITEM_TYPE_HEALTH:
#if G_PICKUPS
      it->Pickup = it->def.tag >= HEALTH_QUAKE2_SMALL ? G_PickupQuake2Health : G_PickupHealth;
#endif
      break;

    case ITEM_TYPE_POWERUP:
#if G_PICKUPS
      if (!Str_Compare(it->def.classname, "item_adrenaline") ||
          !Str_Compare(it->def.classname, "item_quake2_adrenaline")) {
        it->Pickup = G_PickupAdrenaline;
      } else if (!Str_Compare(it->def.classname, "item_quad")) {
        it->Pickup = G_PickupQuadDamage;
      } else if (!Str_Compare(it->def.classname, "item_invisibility")) {
        it->Pickup = G_PickupInvisibility;
      } else if (!Str_Compare(it->def.classname, "item_invulnerability") ||
                 !Str_Compare(it->def.classname, "item_quake2_invulnerability")) {
        it->Pickup = G_PickupInvulnerability;
      }
#endif
      break;

    case ITEM_TYPE_BACKPACK:
      it->Pickup = it->def.tag == BACKPACK_QUAKE2 ? G_PickupQuake2Backpack : G_PickupBackpack;
      break;

    default:
      G_Error("Item %s (tag %d) has an invalid type\n", it->def.name, it->def.tag);
  }

}

GameInitItemHook G_InitItem = G_InitItem_Common;

/**
 * @brief Fills in an item's behaviour and indexes its media. The behaviour is a
 * hook, so a feature answering for its own type never has to remember the media.
 */
static void G_SetupItem(GameItem *it) {

  G_InitItem(it);

  it->modelIndex = gi.ModelIndex(it->def.model);
  it->pickupSoundIndex = gi.SoundIndex(it->def.pickupSound);
}

/**
 * @brief Called to setup special private data for the item list.
 */
void G_InitItems(void) {

  gameItems = gi.Malloc(ITEM_TOTAL * sizeof(GameItem), MEM_TAG_GAME);

  for (GameItemTag tag = ITEM_FIRST; tag < ITEM_TOTAL; tag++) {
    gameItems[tag].def = gameItemDefs[tag];
    G_SetupItem(&gameItems[tag]);
  }
}
