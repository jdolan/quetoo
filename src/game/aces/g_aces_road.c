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
 * `scenarios/<map>/_roads.ent` and `_rails.ent`, which the maps tool writes, and of its scenario's, which an author
 * places by hand. They are read into one table, and never spawned: a road net is thousands of them, and none is an
 * entity.
 */

/**
 * @brief The names that a corner's `target`s name, which are resolved to the corners' indices once they have all been
 * read, and are of no use after.
 */
static char targets[G_MAX_CORNERS][G_CORNER_NAME];

/**
 * @brief The first corner of each name, by a hash of it: open addressing, over twice the corners, each slot a corner's
 * index plus one, or 0 for none. The first corner of a name is the place that all of that name are.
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
  memset(slots, 0, sizeof(slots));
  gameNumCorners = 0;
}

/**
 * @brief Adds a corner, which the entity defines: its `targetname`, `target`, `origin`, `speed`, `wait` and `net`.
 * @param where What it was read from, which a warning names.
 * @return False if the table is full.
 */
static bool G_Corner_Add(const Entity *def, const char *where) {

  if (gameNumCorners == G_MAX_CORNERS) {
    return false;
  }

  const int32_t i = gameNumCorners++;
  GameCorner *c = &gameCorners[i];

  *c = (GameCorner) { 0 };

  const char *name = gi.EntityValue(def, "targetname")->string;
  if (Str_Length(name) >= G_CORNER_NAME) {
    G_Warn("%s: the corner %s has a name of %d or more characters, which is cut short\n", where, name, G_CORNER_NAME);
  }

  Str_Copy(c->name, name, sizeof(c->name));
  Str_Copy(targets[i], gi.EntityValue(def, "target")->string, sizeof(targets[i]));

  const Entity *origin = gi.EntityValue(def, "origin");
  if (origin->parsed & ENTITY_VEC3) {
    c->origin = origin->vec3;
  } else {
    G_Warn("%s: the corner %s has no origin\n", where, c->name);
  }

  const Entity *speed = gi.EntityValue(def, "speed"), *wait = gi.EntityValue(def, "wait"), *width = gi.EntityValue(def, "width");
  c->speed = speed->parsed & ENTITY_FLOAT ? Maxf(speed->value, 0.f) : 0.f;
  c->width = width->parsed & ENTITY_FLOAT ? Maxf(width->value, 0.f) : 0.f;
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
 * @brief Adds the corners of one of the map's files, if it has the file.
 */
static void G_LoadRoads_load(const char *path) {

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

/**
 * @see g_aces.h
 */
void G_LoadRoads(void) {

  G_LoadRoads_load(va("scenarios/%s/_roads.ent", gameLevel.name));
  G_LoadRoads_load(va("scenarios/%s/_rails.ent", gameLevel.name));
}

/*QUAKED path_corner (.3 .7 .3) (-8 -8 -8) (8 8 8)
 Aces: a corner of a route that a vehicle drives: a point on the middle of a road, a railway or a river, which nothing draws, and which the level reads into a table and frees as it spawns. A map's own corners are in scenarios/<map>/_roads.ent and _rails.ent, which the maps tool writes; a scenario adds its own, for a convoy's route. The corners are chained by `target`, and a vehicle drives the chain either way: it drives to the corner that its own `target` names, and on along the chain, from each corner to the one that it leads to, the one that targets it, or at a junction either of the others. The corners that share a targetname are one place, as the roads that start at a junction do; they should be at the same origin. A road is one chain, and a vehicle drives on its right, a quarter of the width that the corners name for the road, two and a half metres where they name none, from the corners, and comes about, at the front and where a road ends, on its own.
 -------- KEYS --------
 targetname : Its name, which the corner before it, and a vehicle's `target`, chain to it. Up to 31 characters. The corners that share one are one place, a junction.
 target : The targetname of the corner that it leads to, which leads back to it; unset, the chain ends here, or is only led to.
 speed : How fast the legs that meet it are driven, in metres a second, where that is slower than the vehicle's own (default the vehicle's).
 wait : How long a vehicle stops here, in seconds, whichever way it comes (default none).
 net : Which kind of vehicle drives it: road, river or rail (default road).
 width : The width that its road is painted, in metres, the maps tool's: a vehicle on a road drives a quarter of it to the right of the corner, which is its lane, and its line runs from one corner's lane to the next's. A main road is wider than a back road. The widest of the corners that share a name sets it for the place; unset, the lane is two and a half metres.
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
 * @brief Links two places, both ways.
 * @return False if either has no room for another.
 */
static bool G_Corner_Link(int32_t a, int32_t b) {

  if (a == b) {
    return true;
  }

  GameCorner *ca = &gameCorners[a], *cb = &gameCorners[b];

  for (int32_t i = 0; i < ca->numLinks; i++) {
    if (ca->links[i] == b) {
      return true;
    }
  }

  if (ca->numLinks == G_CORNER_LINKS || cb->numLinks == G_CORNER_LINKS) {
    return false;
  }

  ca->links[ca->numLinks++] = b;
  cb->links[cb->numLinks++] = a;

  return true;
}

/**
 * @see g_aces.h
 */
void G_InitRoads(void) {

  memset(slots, 0, sizeof(slots));

  // the first corner of each name is its place
  for (int32_t i = 0; i < gameNumCorners; i++) {
    GameCorner *c = &gameCorners[i];
    c->numLinks = 0;

    if (!*c->name) {
      continue;
    }

    uint32_t slot = G_Corner_Hash(c->name);
    while (slots[slot] && Str_Compare(gameCorners[slots[slot] - 1].name, c->name)) {
      slot = (slot + 1) & (G_CORNER_SLOTS - 1);
    }

    if (!slots[slot]) {
      slots[slot] = i + 1;
    }
  }

  // a corner leads to the one that it targets, and the one that it targets leads back: a road is one chain, driven in
  // either direction, and the corners of one name, which is a junction, are one place that each road joins
  int32_t lost = 0, full = 0;
  for (int32_t i = 0; i < gameNumCorners; i++) {

    GameCorner *c = &gameCorners[i];
    const int32_t place = G_Corner(c->name) != -1 ? G_Corner(c->name) : i;

    // a place is as slow, and waits as long, as the slowest of its corners, and as wide as the widest of the roads that meet it
    if (place != i) {
      GameCorner *p = &gameCorners[place];
      p->width = Maxf(p->width, c->width);
      if (c->speed > 0.f && (p->speed <= 0.f || c->speed < p->speed)) {
        p->speed = c->speed;
      }
      if (c->wait > p->wait) {
        p->wait = c->wait;
      }
    }

    if (!*targets[i]) {
      continue;
    }

    const int32_t to = G_Corner(targets[i]);
    if (to == -1) {
      if (lost++ < 4) {
        G_Warn("The corner %s @ %s targets %s, which no corner is named\n", c->name, vtos(c->origin), targets[i]);
      }
    } else if (!G_Corner_Link(place, to)) {
      if (full++ < 4) {
        G_Warn("The corner %s @ %s is one of more than %d that meet at %s\n", c->name, vtos(c->origin), G_CORNER_LINKS,
               gameCorners[to].name);
      }
    }
  }

  if (lost > 4) {
    G_Warn("%d corners' links name no corner\n", lost);
  }

  G_Debug("%d corners\n", gameNumCorners);

  // `g_vehicleLog` is told whose ground each place is, which the roads of a team's vehicles are limited by
  for (int32_t i = 0; g_vehicleLog->integer > 0 && i < gameNumCorners; i++) {
    if (G_Corner(gameCorners[i].name) == i) {
      gi.Print("CORNER %s %d\n", gameCorners[i].name, G_GroundTeam(gameCorners[i].origin));
    }
  }
}
