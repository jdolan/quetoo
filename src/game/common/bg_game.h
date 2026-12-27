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

#include "collision/cm_types.h"
#include "g_types.h"

/**
 * @defgroup module_defaults Module defaults
 * @brief What a game module gets unless its `g_types.h`, which is read first, defines the macro.
 * @{
 */

/**
 * @brief The HUD that `cg_hud` stands for when it is "default": the `ui/hud/<name>` directory that
 * its layout and style are read from. The cvar holds "default", and not this name, because a config
 * can come from another game.
 */
#ifndef DEFAULT_HUD
#define DEFAULT_HUD "default"
#endif

/**
 * @brief 1 for a module whose matches are played for points, which posts them to the stats service with
 * `gi.PostResults`: its leaderboard is by points, and shows them.
 */
#ifndef GAME_RESULTS
#define GAME_RESULTS 0
#endif

/**
 * @brief What the leaderboard and the player's stats call a frag.
 */
#ifndef GAME_FRAGS_NAME
#define GAME_FRAGS_NAME "Frags"
#endif

/**
 * @brief The player model that a client wears by default, and wears when its own cannot be loaded.
 */
#ifndef DEFAULT_PLAYER_MODEL
#define DEFAULT_PLAYER_MODEL "enforcer"
#endif

/**
 * @brief The skin that a client wears by default, and wears when its own cannot be loaded, of its
 * model or else of `DEFAULT_PLAYER_MODEL`.
 */
#ifndef DEFAULT_PLAYER_SKIN
#define DEFAULT_PLAYER_SKIN "default"
#endif

/**
 * @brief The directory, with no trailing slash, that a level's playlist is listed from when the
 * level names no music of its own: all of `music`, by default.
 */
#ifndef DEFAULT_MUSIC_DIR
#define DEFAULT_MUSIC_DIR "music"
#endif

/**
 * @brief The prefix of an AI player's name, `g_aiNamePrefix`'s default. In team play, its red takes
 * the color of the AI player's team.
 */
#ifndef DEFAULT_AI_NAME_PREFIX
#define DEFAULT_AI_NAME_PREFIX "^0[^1BOT^0] ^7"
#endif

/**
 * @brief The image that the HUD's blend flashes over the view as the player takes damage, or `NULL`
 * for none.
 */
#ifndef DEFAULT_DAMAGE_BLEND
#define DEFAULT_DAMAGE_BLEND "pics/damage"
#endif

/** @} */

/**
 * @defgroup module_features Module features
 * @brief The features that a module has unless its `g_types.h`, which is read first, defines the
 * macro to 0. Each is independent of the others. Such a feature is checked as `#if G_NAME`, never as
 * `#if defined(G_NAME)`. The features that a module opts in to, `G_CTF`, `G_HOOK` and `G_TECH`, are
 * the other way around: its `Makefile.am` defines them, and they are checked as `#if defined`.
 * @{
 */

/**
 * @brief The hand-held weapons: firing, projectiles and their balance, muzzle flashes, weapon
 * pickups and `g_weaponStay`, weapon selection and its binds, the view weapon, `hand` and
 * `autoSwitch`, and the bots' choice of weapon.
 */
#ifndef G_WEAPONS
#define G_WEAPONS 1
#endif

/**
 * @brief The items that a level spawns and respawns: armor, health, powerups, ammo respawn, item
 * timers, backpacks, and the blends for picking up an item and holding a powerup.
 */
#ifndef G_PICKUPS
#define G_PICKUPS 1
#endif

/**
 * @brief The player on foot: `g_movement` and the ground, air, water and ladder cvars, `cg_run`,
 * `+speed`, `cg_bob` and fall damage.
 */
#ifndef G_WALKING
#define G_WALKING 1
#endif

/**
 * @brief The gameplay modes, `g_gameplay`, and their match rules: the frag limit, spawn selection and
 * protection, self knockback, the death camera, gibs, and the Play and Teams menus.
 */
#ifndef G_GAMEPLAY
#define G_GAMEPLAY 1
#endif

/**
 * @brief The bots' navigation, and its debugging in the client game.
 */
#ifndef G_NAV
#define G_NAV 1
#endif

/**
 * @brief A team's players wear its colors, whatever their own: its effect color, and its shirt, pants
 * and helmet; and its spawn points are ringed in its color.
 */
#ifndef G_TEAM_COLORS
#define G_TEAM_COLORS 1
#endif

/** @} */

/**
 * @brief Canonical names of the item conversion modes.
 */
static inline const char *GameItems_Name(GameItems items) {
  static const char *names[] = { "default", "quake", "quake2", "quetoo" };
  return names[items];
}

static inline bool GameItems_ByName(const char *name, GameItems *items) {
  for (GameItems i = ITEMS_DEFAULT; i <= ITEMS_QUETOO; i++) {
    if (!Str_CaseCompare(name, GameItems_Name(i))) {
      *items = i;
      return true;
    }
  }
  return false;
}

/**
 * @brief Converts an item tag by role. Missing equivalents are suppressed; shared items survive.
 */
static inline GameItemTag GameItems_MapTag(GameItems items, GameItemTag tag) {
  if (items == ITEMS_DEFAULT || tag == ITEM_NONE) {
    return tag;
  }

  // Columns are Quetoo, Quake and Quake II. Earlier rows resolve merged Quake roles.
  static const GameItemTag table[][3] = {
    { WEAPON_SHOTGUN, WEAPON_QUAKE_SHOTGUN, WEAPON_QUAKE2_SHOTGUN },
    { WEAPON_BLASTER, WEAPON_QUAKE_SHOTGUN, WEAPON_QUAKE2_BLASTER },
    { WEAPON_SUPER_SHOTGUN, WEAPON_QUAKE_SUPER_SHOTGUN, WEAPON_QUAKE2_SUPER_SHOTGUN },
    { WEAPON_MACHINEGUN, WEAPON_QUAKE_NAILGUN, WEAPON_QUAKE2_MACHINEGUN },
    { WEAPON_HAND_GRENADE, ITEM_NONE, WEAPON_QUAKE2_HAND_GRENADE },
    { WEAPON_GRENADE_LAUNCHER, WEAPON_QUAKE_GRENADE_LAUNCHER, WEAPON_QUAKE2_GRENADE_LAUNCHER },
    { WEAPON_ROCKET_LAUNCHER, WEAPON_QUAKE_ROCKET_LAUNCHER, WEAPON_QUAKE2_ROCKET_LAUNCHER },
    { WEAPON_HYPERBLASTER, WEAPON_QUAKE_SUPER_NAILGUN, WEAPON_QUAKE2_HYPERBLASTER },
    { WEAPON_LIGHTNING, WEAPON_QUAKE_THUNDERBOLT, WEAPON_QUAKE2_CHAINGUN },
    { WEAPON_RAILGUN, WEAPON_QUAKE_THUNDERBOLT, WEAPON_QUAKE2_RAILGUN },
    { WEAPON_BFG10K, ITEM_NONE, WEAPON_QUAKE2_BFG },
    { AMMO_SHELLS, AMMO_QUAKE_SHELLS, AMMO_QUAKE2_SHELLS },
    { AMMO_BULLETS, AMMO_QUAKE_NAILS, AMMO_QUAKE2_BULLETS },
    { AMMO_GRENADES, ITEM_NONE, AMMO_QUAKE2_GRENADES },
    { AMMO_ROCKETS, AMMO_QUAKE_ROCKETS, AMMO_QUAKE2_ROCKETS },
    { AMMO_BOLTS, AMMO_QUAKE_BOLTS, AMMO_QUAKE2_BULLETS },
    { AMMO_CELLS, AMMO_QUAKE_BOLTS, AMMO_QUAKE2_CELLS },
    { AMMO_SLUGS, AMMO_QUAKE_BOLTS, AMMO_QUAKE2_SLUGS },
    { AMMO_NUKES, ITEM_NONE, AMMO_QUAKE2_CELLS },
    { ARMOR_SHARD, ITEM_NONE, ARMOR_QUAKE2_SHARD },
    { ARMOR_JACKET, ARMOR_QUAKE_JACKET, ARMOR_QUAKE2_JACKET },
    { ARMOR_COMBAT, ARMOR_QUAKE_COMBAT, ARMOR_QUAKE2_COMBAT },
    { ARMOR_BODY, ARMOR_QUAKE_BODY, ARMOR_QUAKE2_BODY },
    { HEALTH_SMALL, ITEM_NONE, HEALTH_QUAKE2_SMALL },
    { HEALTH_MEDIUM, HEALTH_QUAKE_MEDIUM, HEALTH_QUAKE2_MEDIUM },
    { HEALTH_LARGE, HEALTH_QUAKE_LARGE, HEALTH_QUAKE2_LARGE },
    { HEALTH_MEGA, HEALTH_QUAKE_MEGA, HEALTH_QUAKE2_MEGA },
    { POWERUP_ADRENALINE, ITEM_NONE, POWERUP_QUAKE2_ADRENALINE },
    { POWERUP_INVULNERABILITY, POWERUP_INVULNERABILITY, POWERUP_QUAKE2_INVULNERABILITY },
  };
  const size_t column = items == ITEMS_QUETOO ? 0 : items == ITEMS_QUAKE ? 1 : 2;
  // A same-roster item must not be converted through another row sharing its tag.
  for (size_t i = 0; i < lengthof(table); i++) {
    if (table[i][column] == tag) {
      return tag;
    }
  }
  for (size_t i = 0; i < lengthof(table); i++) {
    for (size_t j = 0; j < 3; j++) {
      if (table[i][j] == tag) {
        return table[i][column];
      }
    }
  }
  return tag;
}

/**
 * @brief A game's `game.lst`: one entity of keys, in the map list format, that describes the game
 * for the menu and declares what it supports. Every key is optional.
 */
typedef struct {
  /**
   * @brief The title, or the game's directory name if unset.
   */
  char name[MAX_QPATH];

  /**
   * @brief The text on the game's card, with each `\n` made a line break.
   */
  char description[MAX_STRING_CHARS];

  /**
   * @brief A PNG or JPG, relative to the game's directory, or empty.
   */
  char image[MAX_QPATH];

  /**
   * @brief The gameplay modes, as canonical `g_gameplay` names separated by spaces, or empty for
   * all of them.
   */
  char gameplay[MAX_STRING_CHARS];

  /**
   * @brief The tokens of a map's `games` key that Create Server lists, separated by spaces.
   */
  char maps[MAX_STRING_CHARS];

  /**
   * @brief False if the game offers no Practice.
   */
  bool practice;
} GameInfo;

/**
 * @brief The `EntityValue` import of the game or the client game.
 */
typedef const Entity *(*GameInfoEntityValueFunc)(const Entity *entity, const char *key);

/**
 * @brief Fills `info` from the first entity of a game's `game.lst`.
 * @param info The info.
 * @param game The game's directory name, the fallback for `name` and `maps`.
 * @param entity The entity, or `NULL` if the game has no `game.lst`.
 * @param value The `EntityValue` import.
 */
static inline void GameInfo_Load(GameInfo *info, const char *game, const Entity *entity, GameInfoEntityValueFunc value) {

  *info = (GameInfo) {
    .practice = true
  };

  Str_Copy(info->name, game, sizeof(info->name));
  Str_Copy(info->maps, game, sizeof(info->maps));

  if (entity == NULL) {
    return;
  }

  const Entity *pair;

  if ((pair = value(entity, "name"))->nullableString) {
    Str_Copy(info->name, pair->string, sizeof(info->name));
  }

  if ((pair = value(entity, "description"))->nullableString) {
    char *out = info->description;
    for (const char *in = pair->string; *in && out < info->description + sizeof(info->description) - 1; in++) {
      if (in[0] == '\\' && in[1] == 'n') {
        *out++ = '\n';
        in++;
      } else {
        *out++ = *in;
      }
    }
    *out = '\0';
  }

  if ((pair = value(entity, "image"))->nullableString) {
    Str_Copy(info->image, pair->string, sizeof(info->image));
  }

  if ((pair = value(entity, "gameplay"))->nullableString) {
    Str_Copy(info->gameplay, pair->string, sizeof(info->gameplay));
  }

  if ((pair = value(entity, "maps"))->nullableString) {
    Str_Copy(info->maps, pair->string, sizeof(info->maps));
  }

  if ((pair = value(entity, "practice"))->nullableString) {
    info->practice = pair->integer != 0;
  }
}

/**
 * @return The first name in `gameplay` that is not a canonical `g_gameplay` name, or `NULL`.
 * @param info The info.
 * @param token A buffer for the name.
 * @param size The size of `token`.
 */
static inline const char *GameInfo_UnknownGamePlay(const GameInfo *info, char *token, size_t size) {

  char names[MAX_STRING_CHARS];
  Str_Copy(names, info->gameplay, sizeof(names));

  char *savePtr;
  for (const char *name = Str_Tokenize(names, " ", &savePtr); name; name = Str_Tokenize(NULL, " ", &savePtr)) {

    bool known = false;
    for (size_t i = 0; i < lengthof(gameplays) && !known; i++) {
      known = !Str_Compare(name, gameplays[i].name);
    }

    if (!known) {
      Str_Copy(token, name, size);
      return token;
    }
  }

  return NULL;
}

/**
 * @return True if the game supports the gameplay mode `id`.
 */
static inline bool GameInfo_HasGamePlay(const GameInfo *info, GamePlayId id) {

  if (*info->gameplay == '\0') {
    return true;
  }

  for (size_t i = 0; i < lengthof(gameplays); i++) {
    if (gameplays[i].id == id) {
      return Str_HasToken(info->gameplay, gameplays[i].name);
    }
  }

  return false;
}

/**
 * @return The mode the game runs for a request of `id`: `id` if the game supports it, else `id`
 * with team play switched, else the first mode the game lists.
 */
static inline GamePlayId GameInfo_ClampGamePlay(const GameInfo *info, GamePlayId id) {

  if (GameInfo_HasGamePlay(info, id)) {
    return id;
  }

  if (GameInfo_HasGamePlay(info, id ^ GAMEPLAY_TEAMS)) {
    return id ^ GAMEPLAY_TEAMS;
  }

  for (size_t i = 0; i < lengthof(gameplays); i++) {
    if (GameInfo_HasGamePlay(info, gameplays[i].id)) {
      return gameplays[i].id;
    }
  }

  return id;
}

/**
 * @return True if a map whose `games` key is `games` is made for this game.
 */
static inline bool GameInfo_HasMap(const GameInfo *info, const char *games) {

  char maps[MAX_STRING_CHARS];
  Str_Copy(maps, info->maps, sizeof(maps));

  char *savePtr;
  for (const char *token = Str_Tokenize(maps, " ", &savePtr); token; token = Str_Tokenize(NULL, " ", &savePtr)) {
    if (Str_HasToken(games, token)) {
      return true;
    }
  }

  return false;
}
