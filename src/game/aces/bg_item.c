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

#include "g_types.h"

#include "bg_item.h"

/**
 * @brief The item definitions, shared between game and cgame, by tag. Aces has no items to pick up:
 * only an aircraft's guns and what it carries, its bullets, its flares, its bombs and its fuel, none of
 * which lies in the world. The rest of the tags name Quetoo's items, which the common code compiled
 * into aces names too; their definitions are empty, so that none of them is spawned, given or precached.
 */
const GameItemDef gameItemDefs[ITEM_TOTAL] = {

  [WEAPON_GUNS] = {
    .classname = "weapon_guns",
    .icon = "pics/machinegun",
    .name = "Guns",
    .quantity = 1,
    .ammo = AMMO_BULLETS,
    .type = ITEM_TYPE_WEAPON,
    .tag = WEAPON_GUNS,
    .effectColor = { { 0.739f, 0.556f, 0.032f, 1.f } },
    .flags = WF_PROJECTILE | WF_MED_RANGE | WF_LONG_RANGE,
    .priority = 0.30,
    .precaches = "weapons/machinegun/fire_1.wav weapons/machinegun/fire_2.wav "
    "weapons/machinegun/fire_3.wav"
  },

  [AMMO_BULLETS] = {
    .classname = "ammo_bullets",
    .icon = "pics/machinegun",
    .name = "Bullets",
    .quantity = 50,
    .max = 200,
    .type = ITEM_TYPE_AMMO,
    .tag = AMMO_BULLETS,
    .effectColor = { { 0.739f, 0.556f, 0.032f, 1.f } },
    .priority = 0.15,
    .precaches = ""
  },

  [AMMO_FLARES] = {
    .classname = "ammo_flares",
    .icon = "pics/blaster",
    .name = "Flares",
    .quantity = 6,
    .max = 12,
    .type = ITEM_TYPE_AMMO,
    .tag = AMMO_FLARES,
    .effectColor = { { 0.9f, 0.2f, 0.1f, 1.f } },
    .priority = 0.05,
    .precaches = ""
  },

  [AMMO_BOMBS] = {
    .classname = "ammo_bombs",
    .icon = "pics/grenadelauncher",
    .name = "Bomb Load",
    .quantity = 4,
    .max = 4,
    .type = ITEM_TYPE_AMMO,
    .tag = AMMO_BOMBS,
    .effectColor = { { 0.3f, 0.3f, 0.3f, 1.f } },
    .priority = 0.10,
    .precaches = ""
  },

  [AMMO_FUEL] = {
    .classname = "ammo_fuel",
    .icon = "pics/hyperblaster",
    .name = "Fuel",
    .quantity = 1000,
    .max = 3000,
    .type = ITEM_TYPE_AMMO,
    .tag = AMMO_FUEL,
    .effectColor = { { 0.8f, 0.6f, 0.2f, 1.f } },
    .priority = 0.05,
    .precaches = ""
  },
};

size_t gameNumItems = sizeof(gameItemDefs) / sizeof(gameItemDefs[0]);
