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

#include "g_aces.h"

/**
 * @file
 * @brief The corners that vehicles, trains and vessels drive between: a level's `path_corner`s, of the map's own
 * `scenarios/<map>/_roads.ent`, which the maps tool writes, and of its scenario's, which an author places by hand.
 * They are read into one table, and never spawned: a road net is thousands of them, and none is an entity.
 */

/**
 * @brief The names that a corner's links name, which are resolved to the corners' indices once they have all been
 * read, and are of no use after.
 */
static char targets[G_MAX_CORNERS][G_CORNER_NAME];
static char reverses[G_MAX_CORNERS][G_CORNER_NAME];

/**
 * @brief The first corner of each name, by a hash of it: open addressing, over twice the corners, each slot a corner's
 * index plus one, or 0 for none. Corners of one name are chained by `same`, in the order they were read.
 */
#define G_CORNER_SLOTS (G_MAX_CORNERS * 2)
static int32_t slots[G_CORNER_SLOTS];

/**
 * @see g_aces.h
 */
GameCorner gameCorners[G_MAX_CORNERS];
int32_t gameNumCorners;

/**
 * @brief The slot that a name hashes to.
 */
static uint32_t G_Corner_Hash(const char *name) {

  uint32_t hash = 2166136261u;

  for (const char *c = name; *c; c++) {
    hash = (hash ^ (uint8_t) *c) * 16777619u;
  }

  return hash & (G_CORNER_SLOTS - 1);
}

/**
 * @see g_aces.h
 */
int32_t G_Corner(const char *name) {

  if (!name || !*name) {
    return -1;
  }

  for (uint32_t i = G_Corner_Hash(name); slots[i]; i = (i + 1) & (G_CORNER_SLOTS - 1)) {
    if (!Str_Compare(gameCorners[slots[i] - 1].name, name)) {
      return slots[i] - 1;
    }
  }

  return -1;
}

/**
 * @see g_aces.h
 */
void G_ClearRoads(void) {

  memset(gameCorners, 0, sizeof(gameCorners));
  memset(targets, 0, sizeof(targets));
  memset(reverses, 0, sizeof(reverses));
  memset(slots, 0, sizeof(slots));
  gameNumCorners = 0;
}

/**
 * @brief Adds a corner, which the entity defines: its `targetname`, `target`, `reverse`, `origin`, `speed`, `wait` and
 * `net`.
 * @param where What it was read from, which a warning names.
 * @return False if the table is full.
 */
static bool G_Corner_Add(const Entity *def, const char *where) {

  if (gameNumCorners == G_MAX_CORNERS) {
    return false;
  }

  const int32_t i = gameNumCorners++;
  GameCorner *c = &gameCorners[i];

  *c = (GameCorner) { .next = -1, .same = -1, .reverse = -1 };

  const char *name = gi.EntityValue(def, "targetname")->string;
  if (Str_Length(name) >= G_CORNER_NAME) {
    G_Warn("%s: the corner %s has a name of %d or more characters, which is cut short\n", where, name, G_CORNER_NAME);
  }

  Str_Copy(c->name, name, sizeof(c->name));
  Str_Copy(targets[i], gi.EntityValue(def, "target")->string, sizeof(targets[i]));
  Str_Copy(reverses[i], gi.EntityValue(def, "reverse")->string, sizeof(reverses[i]));

  const Entity *origin = gi.EntityValue(def, "origin");
  if (origin->parsed & ENTITY_VEC3) {
    c->origin = origin->vec3;
  } else {
    G_Warn("%s: the corner %s has no origin\n", where, c->name);
  }

  const Entity *speed = gi.EntityValue(def, "speed"), *wait = gi.EntityValue(def, "wait");
  c->speed = speed->parsed & ENTITY_FLOAT ? Maxf(speed->value, 0.f) : 0.f;
  c->wait = wait->parsed & ENTITY_FLOAT ? (uint32_t) (Maxf(wait->value, 0.f) * 1000.f) : 0;

  const char *net = gi.EntityValue(def, "net")->string;
  if (!Str_Compare(net, "river")) {
    c->net = G_NET_RIVER;
  } else if (!Str_Compare(net, "rail")) {
    c->net = G_NET_RAIL;
  } else {
    c->net = G_NET_ROAD;
  }

  return true;
}

/**
 * @see g_aces.h
 */
void G_LoadRoads(void) {

  const char *path = va("scenarios/%s/_roads.ent", gameLevel.name);

  void *buffer = NULL;
  if (gi.LoadFile(path, &buffer) <= 0) {
    return;
  }

  List *defs = gi.LoadEntities(buffer);
  gi.FreeFile(buffer);

  int32_t dropped = 0;
  for (const ListNode *node = defs->head; node; node = node->next) {

    const Entity *def = node->element;
    if (!Str_Compare(gi.EntityValue(def, "classname")->string, "path_corner") && !G_Corner_Add(def, path)) {
      dropped++;
    }
  }

  for (const ListNode *node = defs->head; node; node = node->next) {
    gi.FreeEntity(node->element);
  }

  release(defs);

  if (dropped) {
    G_Warn("%s has %d corners more than the %d that a level holds, which are dropped\n", path, dropped, G_MAX_CORNERS);
  }
}

/*QUAKED path_corner (.3 .7 .3) (-8 -8 -8) (8 8 8)
 Aces: a corner of a route that a vehicle drives: a point, which nothing draws, and which the level reads into a table and frees as it spawns. A map's own corners are in scenarios/<map>/_roads.ent, which the maps tool writes; a scenario adds its own, for a convoy's route. The corners are chained by `target`: a vehicle drives to the corner that its own `target` names, and from each to the one that that corner's names. Where several corners share a targetname, as the lanes that leave a junction do, it takes one of them, and never the one whose `reverse` is the corner it comes from, which is the lane back. A road is two chains, one a lane each way, a metre and a half from the road's middle on the right, and a vehicle turns round, at the front and where a road ends, by a corner's `reverse`.
 -------- KEYS --------
 targetname : Its name, which the corner before it, and a vehicle's `target`, chain to it. Up to 31 characters. A name that several corners share is a fork's.
 target : The targetname of the corner that it leads to; unset, the road ends here.
 reverse : The targetname of the corner beside it in the other lane, by which a vehicle turns round: at a dead end, the other lane's first corner; at the last corner before a junction, the corner after the junction's in the lane back.
 speed : How fast the leg that leaves it is driven, in metres a second, where that is slower than the vehicle's own (default the vehicle's).
 wait : How long a vehicle stops here, in seconds (default none).
 net : Which kind of vehicle drives it: road, river or rail (default road).
 hub : The maps tool's: the nearest hub of the road net. The game does not read it.
*/
/**
 * @see g_aces.h
 */
void G_path_corner(GameEntity *ent) {

  if (!G_Corner_Add(ent->def, ent->classname ? va("%s @ %s", ent->classname, vtos(ent->s.origin)) : "path_corner")) {
    G_Warn("%s is one more than the %d corners that a level holds, and is dropped\n", etos(ent), G_MAX_CORNERS);
  } else {
    // an entity's origin is its own, and the key's is the string that it read it from
    gameCorners[gameNumCorners - 1].origin = ent->s.origin;
  }

  G_FreeEntity(ent);
}

/**
 * @see g_aces.h
 */
void G_InitRoads(void) {

  memset(slots, 0, sizeof(slots));

  // last to first, so that each name's corners chain from its first, in the order they were read
  for (int32_t i = gameNumCorners - 1; i >= 0; i--) {
    GameCorner *c = &gameCorners[i];
    if (!*c->name) {
      continue;
    }

    uint32_t slot = G_Corner_Hash(c->name);
    while (slots[slot] && Str_Compare(gameCorners[slots[slot] - 1].name, c->name)) {
      slot = (slot + 1) & (G_CORNER_SLOTS - 1);
    }

    c->same = slots[slot] ? slots[slot] - 1 : -1;
    slots[slot] = i + 1;
  }

  int32_t lost = 0;
  for (int32_t i = 0; i < gameNumCorners; i++) {
    GameCorner *c = &gameCorners[i];

    if (*targets[i]) {
      c->next = G_Corner(targets[i]);
      if (c->next == -1 && lost++ < 4) {
        G_Warn("The corner %s @ %s targets %s, which no corner is named\n", c->name, vtos(c->origin), targets[i]);
      }
    }

    if (*reverses[i]) {
      c->reverse = G_Corner(reverses[i]);
      if (c->reverse == -1 && lost++ < 4) {
        G_Warn("The corner %s @ %s reverses to %s, which no corner is named\n", c->name, vtos(c->origin), reverses[i]);
      }
    }
  }

  if (lost > 4) {
    G_Warn("%d corners' links name no corner\n", lost);
  }

  G_Debug("%d corners\n", gameNumCorners);
}
