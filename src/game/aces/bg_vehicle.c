/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or(at your option) any later version.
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

#include "bg_vehicle.h"

#include <Objectively/Dictionary.h>

static PMoveVehicle types[PM_MAX_VEHICLE_TYPES];
static int32_t numTypes;

/**
 * @return True if the name is a directory's: letters, digits, dashes and underscores, and no longer than a path.
 */
static bool Pm_ValidVehicleName(const char *name) {

  if (!*name || strlen(name) >= MAX_QPATH) {
    return false;
  }

  for (const char *c = name; *c; c++) {
    if (!isalnum((unsigned char) *c) && *c != '-' && *c != '_') {
      return false;
    }
  }

  return true;
}

/**
 * @brief Reads the `teams` string, a list of `civilian`, `entente` and `central`, as the mask of who used it.
 */
static void Pm_ReadVehicleTeams(PMoveReader *reader, const Dictionary *root, PMoveVehicle *v) {

  char teams[MAX_QPATH] = "";
  if (!Pm_ReadString(reader, root, NULL, "teams", teams, sizeof(teams), true)) {
    return;
  }

  char *save = NULL;
  for (const char *word = Str_Tokenize(teams, " ", &save); word; word = Str_Tokenize(NULL, " ", &save)) {
    if (!strcmp(word, "civilian")) {
      v->teams |= PM_VEHICLE_CIVILIAN;
    } else if (!strcmp(word, "entente")) {
      v->teams |= 1 << TEAM_RED;
    } else if (!strcmp(word, "central")) {
      v->teams |= 1 << TEAM_BLUE;
    } else {
      Pm_ReadError(reader, "teams: \"%s\" is none of civilian, entente or central", word);
      return;
    }
  }

  if (!v->teams) {
    Pm_ReadError(reader, "teams: it has none");
  }
}

/**
 * @brief Reads a type's file, `models/vehicles/<name>/vehicle.json`.
 */
static void Pm_ReadVehicle(PMoveReader *reader, const PMoveFiles *files, PMoveVehicle *v) {

  Dictionary *root = Pm_ReadFile(reader, files, va("models/vehicles/%s/vehicle.json", v->name));
  if (root == NULL) {
    return;
  }

  Pm_ReadKeys(reader, root, NULL, (const char *[]) {
    "title", "kind", "served", "teams", "health", "points", "mins", "maxs", "wheelbase", "track", "length", "speed",
    "radius", "gap", "accel", "brake", "variants", "sound", "hull", "parts", NULL
  });

  Pm_ReadString(reader, root, NULL, "title", v->title, sizeof(v->title), true);

  static const char *kinds[] = { "road", "rail", "water" };
  int32_t kind = 0;
  Pm_ReadEnum(reader, root, NULL, "kind", kinds, lengthof(kinds), &kind, true);
  v->kind = (PMoveVehicleKind) kind;

  float from = 0.f, until = 0.f;
  if (Pm_ReadPair(reader, root, NULL, "served", &from, &until, true)) {
    v->from = (int32_t) from;
    v->until = (int32_t) until;
    if (v->from > v->until) {
      Pm_ReadError(reader, "served: from %d is after until %d", v->from, v->until);
    }
  }

  Pm_ReadVehicleTeams(reader, root, v);

  Pm_ReadInt(reader, root, NULL, "health", &v->health, true);
  Pm_ReadInt(reader, root, NULL, "points", &v->points, true);

  if (v->health < 1) {
    Pm_ReadError(reader, "health: %d is less than 1", v->health);
  }

  if (v->points < 0) {
    Pm_ReadError(reader, "points: %d is less than 0", v->points);
  }

  Pm_ReadVec3(reader, root, NULL, "mins", &v->bounds.mins, true);
  Pm_ReadVec3(reader, root, NULL, "maxs", &v->bounds.maxs, true);

  if (v->bounds.mins.x >= v->bounds.maxs.x || v->bounds.mins.y >= v->bounds.maxs.y || v->bounds.mins.z >= v->bounds.maxs.z) {
    Pm_ReadError(reader, "mins and maxs: the box has no volume");
  }

  const bool wheels = v->kind != PM_VEHICLE_WATER;
  Pm_ReadFloat(reader, root, NULL, "wheelbase", &v->wheelbase, wheels);
  Pm_ReadFloat(reader, root, NULL, "track", &v->track, wheels);
  Pm_ReadFloat(reader, root, NULL, "length", &v->length, true);
  Pm_ReadFloat(reader, root, NULL, "speed", &v->speed, true);

  if (wheels && (v->wheelbase <= 0.f || v->track <= 0.f)) {
    Pm_ReadError(reader, "wheelbase and track: a vehicle on wheels has both");
  }

  if (v->length <= 0.f) {
    Pm_ReadError(reader, "length: %g is not more than 0", v->length);
  }

  if (v->speed < 0.f) {
    Pm_ReadError(reader, "speed: %g is less than 0", v->speed);
  }

  // how it handles is its kind's, unless the file says
  static const struct {
    float radius, gap, accel, brake;
  } handling[] = {
    [PM_VEHICLE_ROAD] = { 5.f, 3.f, 2.5f, 4.f },
    [PM_VEHICLE_RAIL] = { 80.f, .8f, .8f, 1.5f },
    [PM_VEHICLE_WATER] = { 40.f, 6.f, .25f, .5f },
  };

  v->radius = handling[v->kind].radius;
  v->gap = handling[v->kind].gap;
  v->accel = handling[v->kind].accel;
  v->brake = handling[v->kind].brake;

  Pm_ReadFloat(reader, root, NULL, "radius", &v->radius, false);
  Pm_ReadFloat(reader, root, NULL, "gap", &v->gap, false);
  Pm_ReadFloat(reader, root, NULL, "accel", &v->accel, false);
  Pm_ReadFloat(reader, root, NULL, "brake", &v->brake, false);

  if (v->radius <= 0.f || v->gap < 0.f || v->accel <= 0.f || v->brake <= 0.f) {
    Pm_ReadError(reader, "radius, accel and brake are more than 0, and gap is not less");
  }

  // its wheels, in `parts`, and the hull that they are drawn with, are the client game's to read
  Pm_ReadInt(reader, root, NULL, "variants", &v->variants, false);

  if (v->variants < 0 || v->variants > PM_MAX_VEHICLE_VARIANTS) {
    Pm_ReadError(reader, "variants: %d is not from 0 to %d", v->variants, PM_MAX_VEHICLE_VARIANTS);
  }

  Pm_ReadString(reader, root, NULL, "sound", v->sound, sizeof(v->sound), false);

  release(root);
}

/**
 * @brief What each kind's sound is heard from, and how loud it is beside it.
 */
static const struct {
  float range, gain;
} sounds[] = {
  [PM_VEHICLE_ROAD] = { 400.f, .7f },
  [PM_VEHICLE_RAIL] = { 800.f, .9f },
  [PM_VEHICLE_WATER] = { 600.f, .8f },
};

/**
 * @see bg_vehicle.h
 */
float Pm_VehicleSoundRange(const PMoveVehicle *v) {
  return sounds[v->kind].range;
}

/**
 * @see bg_vehicle.h
 */
float Pm_VehicleSoundGain(const PMoveVehicle *v, float distance) {

  const float left = 1.f - Maxf(distance, 0.f) / sounds[v->kind].range;

  return left > 0.f ? sounds[v->kind].gain * left * left : 0.f;
}

/**
 * @see bg_vehicle.h
 */
const PMoveVehicle *Pm_LoadVehicle(const char *name, const PMoveFiles *files) {

  for (int32_t i = 0; i < numTypes; i++) {
    if (!strcmp(types[i].name, name)) {
      return &types[i];
    }
  }

  PMoveReader reader = { 0 };

  if (numTypes == PM_MAX_VEHICLE_TYPES) {
    Pm_ReadError(&reader, "\"%s\" is more types than a level may load, %d", name, PM_MAX_VEHICLE_TYPES);
  } else if (!Pm_ValidVehicleName(name)) {
    Pm_ReadError(&reader, "\"%s\" may not name a vehicle", name);
  }

  PMoveVehicle v = { 0 };

  if (!*reader.error) {
    Str_Copy(v.name, name, sizeof(v.name));
    Pm_ReadVehicle(&reader, files, &v);
  }

  if (*reader.error) {
    files->Warn(__func__, "%s\n", reader.error);
    return NULL;
  }

  types[numTypes] = v;
  return &types[numTypes++];
}

/**
 * @see bg_vehicle.h
 */
void Pm_ClearVehicles(void) {

  memset(types, 0, sizeof(types));
  numTypes = 0;
}

/**
 * @see bg_vehicle.h
 */
bool Pm_VehicleServes(const PMoveVehicle *v, int32_t team) {
  return (v->teams & (team == TEAM_NONE ? PM_VEHICLE_CIVILIAN : 1 << team)) != 0;
}

/**
 * @see bg_vehicle.h
 */
int32_t Pm_VehicleGroups(const Vec3 *origins, const int32_t *keys, int32_t count, float reach, int32_t *groups) {

  for (int32_t i = 0; i < count; i++) {
    groups[i] = i;
  }

  // each vehicle joins the groups of those it stands within reach of, so that a chain of them is one: the index of a group
  // is that of its first, and the groups that meet are folded into the lower
  for (int32_t i = 0; i < count; i++) {
    for (int32_t j = i + 1; j < count; j++) {
      if (keys[i] != keys[j] || Vec3_Distance(origins[i], origins[j]) > reach) {
        continue;
      }

      const int32_t a = groups[i], b = groups[j];
      if (a == b) {
        continue;
      }

      const int32_t low = Mini(a, b), high = Maxi(a, b);
      for (int32_t k = 0; k < count; k++) {
        if (groups[k] == high) {
          groups[k] = low;
        }
      }
    }
  }

  int32_t numGroups = 0;
  for (int32_t i = 0; i < count; i++) {
    numGroups += groups[i] == i;
  }

  return numGroups;
}

/**
 * @see bg_vehicle.h
 */
bool Pm_VehicleHasSkin(const PMoveVehicle *v, int32_t skin) {

  switch (skin) {
    case 1:
      return v->teams & (1 << TEAM_RED);
    case 2:
      return v->teams & (1 << TEAM_BLUE);
    case 3:
      return true;
    default:
      return false;
  }
}

/**
 * @see bg_vehicle.h
 */
const char *Pm_VehicleModel(const PMoveVehicle *v) {
  return va("models/vehicles/%s/%s.obj", v->name, v->name);
}

/**
 * @return The angles that are `fraction` of the way from one to another, each the short way round.
 */
static Vec3 Pm_VehicleSmooth_angles(Vec3 from, Vec3 to, float fraction) {

  return MakeVec3(from.x + AngleDelta(from.x, to.x) * fraction,
                  from.y + AngleDelta(from.y, to.y) * fraction,
                  from.z + AngleDelta(from.z, to.z) * fraction);
}

/**
 * @see bg_vehicle.h
 */
void Pm_VehicleSmooth(PMoveVehicleSmooth *s, Vec3 origin, Vec3 angles, uint32_t stamp, uint32_t now, bool fresh,
                      Vec3 *drawOrigin, Vec3 *drawAngles) {

  // a first state, a new entity or one come back, a jump, and one that faces the other way are taken as they stand
  if (fresh || (s->count && (Vec3_Distance(origin, s->states[s->count - 1].origin) > PM_VEHICLE_SNAP ||
                             fabsf(AngleDelta(s->states[s->count - 1].angles.y, angles.y)) > PM_VEHICLE_SNAP_YAW))) {
    s->count = 0;
  }

  const bool known = s->count && Vec3_Equal(origin, s->states[s->count - 1].origin) &&
                     Vec3_Equal(angles, s->states[s->count - 1].angles);

  if (!known) {
    if (s->count && (int32_t) (stamp - s->states[s->count - 1].stamp) <= 0) {
      // a frame that is not later than the last takes the place of the state that it follows
      s->count--;
    } else if (s->count == PM_VEHICLE_HISTORY) {
      memmove(&s->states[0], &s->states[1], sizeof(s->states[0]) * (PM_VEHICLE_HISTORY - 1));
      s->count--;
    }

    s->states[s->count].origin = origin;
    s->states[s->count].angles = angles;
    s->states[s->count].stamp = stamp;
    s->count++;
  }

  // it is drawn where the states had it a delay ago: before the first that it knows, or after the last, where that was;
  // between two, on the line through them
  const uint32_t time = now - PM_VEHICLE_DELAY;

  int32_t i = 0;
  while (i + 1 < s->count && (int32_t) (s->states[i + 1].stamp - time) <= 0) {
    i++;
  }

  const int32_t late = (int32_t) (time - s->states[i].stamp);

  if (i + 1 == s->count || late <= 0) {
    *drawOrigin = s->states[i].origin;
    *drawAngles = s->states[i].angles;
    return;
  }

  const float span = (float) (int32_t) (s->states[i + 1].stamp - s->states[i].stamp);
  const float fraction = Clampf((float) late / span, 0.f, 1.f);

  *drawOrigin = Vec3_Mix(s->states[i].origin, s->states[i + 1].origin, fraction);
  *drawAngles = Pm_VehicleSmooth_angles(s->states[i].angles, s->states[i + 1].angles, fraction);
}
