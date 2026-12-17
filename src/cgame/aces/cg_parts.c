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

#include <stdlib.h>

#include "cg_parts.h"

/**
 * @brief The fastest a surface is drawn to move, in full deflections per second, and the time, in
 * seconds, in which it closes most of the way to a deflection that it is flown at.
 */
#define CG_DEFLECTION_RATE 6.f
#define CG_DEFLECTION_TIME .05f

/**
 * @brief The radii, in metres, that a tyre of the aircraft's wheels may have.
 */
#define CG_WHEELS_RADIUS_MIN .05f
#define CG_WHEELS_RADIUS_MAX 2.f

/**
 * @brief The most, in metres, that a structure's radius or rest height may be.
 */
#define CG_STRUCTURE_RADIUS_MAX 50.f

/**
 * @brief The deepest that parts nest.
 */
#define CG_MAX_PART_DEPTH 8

/**
 * @brief Records an error in a part, by its place in the file.
 */
static void Cg_ReadPartError(PMoveReader *reader, const char *where, const CGamePart *part, const char *what) {
  Pm_ReadError(reader, "%s (%s): %s", where, *part->name ? part->name : "unnamed", what);
}

/**
 * @brief Checks a part as it is read, by the rules that `Cg_ReadParts` gives.
 */
static void Cg_ReadPart_check(PMoveReader *reader, const char *where, const CGameParts *parts, const CGamePart *part,
                              bool driven, bool axised, bool travelled, bool radiused, bool rested) {

  for (int32_t i = 0; i < parts->numParts; i++) {
    if (!Str_Compare(parts->parts[i].name, part->name)) {
      Cg_ReadPartError(reader, where, part, "its name is given twice");
    }
  }

  if (part->structure) {
    if (!radiused || !rested || !*part->model || driven || axised || travelled || part->parent != -1) {
      Cg_ReadPartError(reader, where, part, "a structure has a model, a pivot, a rest and a radius, no driver, axis or travel, and nests in no part");
    }
    for (int32_t i = 0; i < parts->numParts; i++) {
      if (parts->parts[i].structure == part->structure) {
        Cg_ReadPartError(reader, where, part, "its structure is given twice");
      }
    }
    return;
  }

  if (rested) {
    Cg_ReadPartError(reader, where, part, "it has a rest, which only a structure has");
  }

  if (!driven || !axised || (!travelled && !part->wheels)) {
    Cg_ReadPartError(reader, where, part, "it lacks its driver, axis or travel");
  }

  if (part->wheels) {
    if (travelled) {
      Cg_ReadPartError(reader, where, part, "the wheels have a radius and no travel");
    }
    if (!radiused) {
      Cg_ReadPartError(reader, where, part, "the wheels lack their radius");
    }
    if (part->axis.y <= 0.f) {
      Cg_ReadPartError(reader, where, part, "the wheels' axis must point toward the left wing");
    }
    if (part->radius > CG_WHEELS_RADIUS_MAX) {
      Cg_ReadPartError(reader, where, part, "the wheels' radius is not a tyre's, from .05 to 2 metres");
    }
  } else if (radiused) {
    Cg_ReadPartError(reader, where, part, "it has a radius, which only the wheels and structures have");
  }
}

/**
 * @brief Reads a part's travel: pairs of deflection and degrees, the deflections rising.
 * @return True if it has one.
 */
static bool Cg_ReadPart_travel(PMoveReader *reader, const Dictionary *object, const char *where, CGamePart *part) {

  char place[MAX_QPATH];
  Str_Format(place, sizeof(place), "%s.travel", where);

  const Array *travel = Pm_ReadArray(reader, object, where, "travel", CG_MAX_PART_TABLE, false);
  if (travel == NULL) {
    return false;
  }

  if (travel->count == 0) {
    Cg_ReadPartError(reader, where, part, "its travel is empty");
    return false;
  }

  for (size_t i = 0; i < travel->count; i++) {
    float pair[2];
    if (!Pm_ReadNumbersAt(reader, travel, place, i, pair, 2)) {
      return false;
    }
    part->input[i] = pair[0];
    part->degrees[i] = pair[1];
    if (i && part->input[i] <= part->input[i - 1]) {
      Cg_ReadPartError(reader, where, part, "its travel's deflections do not rise");
    }
  }

  part->numTable = (int32_t) travel->count;
  return true;
}

/**
 * @brief Reads the parts of `object`, the aircraft or a part, each before those nested in it.
 */
static void Cg_ReadParts_(PMoveReader *reader, const Dictionary *object, const char *where, int32_t parent, int32_t depth, CGameParts *parts) {

  char place[MAX_QPATH];
  if (where) {
    Str_Format(place, sizeof(place), "%s.parts", where);
  } else {
    Str_Copy(place, "parts", sizeof(place));
  }

  const Array *array = Pm_ReadArray(reader, object, where, "parts", CG_MAX_PARTS, false);
  if (array == NULL) {
    return;
  }

  if (depth == CG_MAX_PART_DEPTH) {
    Pm_ReadError(reader, "%s: parts nest more than %d deep", place, CG_MAX_PART_DEPTH);
    return;
  }

  for (size_t i = 0; i < array->count && !*reader->error; i++) {

    const Dictionary *element = Pm_ReadElement(reader, array, place, i);
    if (element == NULL) {
      return;
    }

    char partPlace[MAX_QPATH];
    Str_Format(partPlace, sizeof(partPlace), "%s[%zu]", place, i);

    if (parts->numParts == CG_MAX_PARTS) {
      Pm_ReadError(reader, "%s: more than %d parts", partPlace, CG_MAX_PARTS);
      return;
    }

    CGamePart *part = &parts->parts[parts->numParts];
    memset(part, 0, sizeof(*part));
    part->parent = parent;

    Pm_ReadKeys(reader, element, partPlace, (const char *[]) {
      "name", "model", "driver", "break", "pivot", "axis", "travel", "radius", "rest", "fixed", "parts", "hitBoxes", NULL
    });

    Pm_ReadString(reader, element, partPlace, "name", part->name, sizeof(part->name), true);
    Pm_ReadString(reader, element, partPlace, "model", part->model, sizeof(part->model), false);

    int32_t driver = -1;
    const bool driven = Pm_ReadEnum(reader, element, partPlace, "driver",
                                    (const char *[]) { "elevator", "aileron", "rudder", "wheels" }, 4, &driver, false);
    if (driven) {
      part->wheels = driver == 3;
      part->driver = part->wheels ? CG_DEFLECTION_ELEVATOR : (CGameDeflection) driver;
    }

    int32_t structure = -1;
    if (Pm_ReadEnum(reader, element, partPlace, "break", (const char *[]) { "left", "right", "tail" }, 3, &structure, false)) {
      part->structure = (CGameBreak) (CG_BREAK_LEFT + structure);
    }

    Pm_ReadVec3(reader, element, partPlace, "pivot", &part->pivot, true);

    const bool axised = Pm_ReadVec3(reader, element, partPlace, "axis", &part->axis, false);
    if (axised) {
      if (Vec3_Length(part->axis) < 1e-6f) {
        Cg_ReadPartError(reader, partPlace, part, "its axis is zero");
      } else {
        part->axis = Vec3_Normalize(part->axis);
      }
    }

    const bool travelled = Cg_ReadPart_travel(reader, element, partPlace, part);

    const bool radiused = Pm_ReadFloat(reader, element, partPlace, "radius", &part->radius, false);
    if (radiused && !(part->radius >= CG_WHEELS_RADIUS_MIN && part->radius <= CG_STRUCTURE_RADIUS_MAX)) {
      Cg_ReadPartError(reader, partPlace, part, "its radius is not from .05 to 50 metres");
    }

    const bool rested = Pm_ReadFloat(reader, element, partPlace, "rest", &part->rest, false);
    if (rested && !(part->rest >= 0.f && part->rest <= CG_STRUCTURE_RADIUS_MAX)) {
      Cg_ReadPartError(reader, partPlace, part, "its rest is not from 0 to 50 metres");
    }

    Pm_ReadBool(reader, element, partPlace, "fixed", &part->fixed, false);

    Cg_ReadPart_check(reader, partPlace, parts, part, driven, axised, travelled, radiused, rested);

    const int32_t index = parts->numParts++;
    Cg_ReadParts_(reader, element, partPlace, index, depth + 1, parts);
  }
}

/**
 * @see cg_parts.h
 */
bool Cg_ReadParts(PMoveReader *reader, const Dictionary *root, CGameParts *parts) {

  memset(parts, 0, sizeof(*parts));

  Cg_ReadParts_(reader, root, NULL, -1, 0, parts);

  return *reader->error == '\0';
}

/**
 * @see cg_parts.h
 */
float Cg_PartDegrees(const CGamePart *part, float deflection) {

  assert(part->numTable > 0);

  if (deflection <= part->input[0]) {
    return part->degrees[0];
  }

  for (int32_t i = 1; i < part->numTable; i++) {
    if (deflection <= part->input[i]) {
      const float t = (deflection - part->input[i - 1]) / (part->input[i] - part->input[i - 1]);
      return part->degrees[i - 1] + t * (part->degrees[i] - part->degrees[i - 1]);
    }
  }

  return part->degrees[part->numTable - 1];
}

/**
 * @see cg_parts.h
 */
float Cg_WheelDegrees(const CGamePart *part, float distance) {

  assert(part->wheels && part->radius > 0.f);

  return Degrees(distance / part->radius);
}

/**
 * @see cg_parts.h
 */
void Cg_PartFrame(const CGameParts *parts, int32_t index, const float deflections[CG_NUM_DEFLECTIONS],
                  const float rolls[CG_MAX_PARTS], Vec3 axes[3], Vec3 *translation) {

  assert(index >= 0 && index < parts->numParts);

  // the part's own turn first, and then each part it is nested in: the model's axes as they are
  // turned, and where its origin goes, both in the airframe's coordinates
  axes[0] = MakeVec3(1.f, 0.f, 0.f);
  axes[1] = MakeVec3(0.f, 1.f, 0.f);
  axes[2] = MakeVec3(0.f, 0.f, 1.f);
  *translation = Vec3_Zero();

  for (int32_t i = index; i != -1; i = parts->parts[i].parent) {
    const CGamePart *part = &parts->parts[i];

    // a structure turns nothing: it is the frame that its surfaces and wheels are nested in
    if (part->structure) {
      continue;
    }

    const float degrees = part->wheels ? (rolls ? rolls[i] : 0.f) : Cg_PartDegrees(part, deflections[part->driver]);
    const float radians = Radians(degrees);

    for (int32_t j = 0; j < 3; j++) {
      axes[j] = Vec3_RotateAxis(axes[j], part->axis, radians);
    }
    *translation = Vec3_Add(part->pivot, Vec3_RotateAxis(Vec3_Subtract(*translation, part->pivot), part->axis, radians));
  }
}

/**
 * @see cg_parts.h
 */
void Cg_PartPlace(const Vec3 axes[3], const Vec3 translation, const Vec3 forward, const Vec3 left, const Vec3 up,
                  const Vec3 origin, Vec3 *partOrigin, Vec3 *partAngles) {

  // the body's own: its model's x toward the nose, y toward the left wing and z up
  const Vec3 world[3] = {
    Vec3_Add(Vec3_Add(Vec3_Scale(forward, axes[0].x), Vec3_Scale(left, axes[0].y)), Vec3_Scale(up, axes[0].z)),
    Vec3_Add(Vec3_Add(Vec3_Scale(forward, axes[1].x), Vec3_Scale(left, axes[1].y)), Vec3_Scale(up, axes[1].z)),
    Vec3_Add(Vec3_Add(Vec3_Scale(forward, axes[2].x), Vec3_Scale(left, axes[2].y)), Vec3_Scale(up, axes[2].z)),
  };

  *partOrigin = Vec3_Add(Vec3_Add(Vec3_Add(origin, Vec3_Scale(forward, translation.x)), Vec3_Scale(left, translation.y)),
                         Vec3_Scale(up, translation.z));

  // the angles, as `Pm_Angles` makes them of axes that may be turned through any angle
  const Vec3 partForward = world[0], partRight = Vec3_Negate(world[1]), partUp = world[2];
  const float horizontal = sqrtf(partForward.x * partForward.x + partForward.y * partForward.y);
  const float pitch = -Degrees(atan2f(partForward.z, horizontal));

  if (horizontal < 1e-5f) {
    *partAngles = MakeVec3(pitch, Degrees(atan2f(partRight.x, -partRight.y)), 0.f);
  } else {
    *partAngles = MakeVec3(pitch, Degrees(atan2f(partForward.y, partForward.x)), Degrees(atan2f(-partRight.z, partUp.z)));
  }
}

/**
 * @see cg_parts.h
 */
void Cg_PartPose(const CGameParts *parts, int32_t index, const float deflections[CG_NUM_DEFLECTIONS],
                 const float rolls[CG_MAX_PARTS], const Vec3 origin, const Vec3 angles, Vec3 *partOrigin,
                 Vec3 *partAngles) {

  Vec3 axes[3], translation;
  Cg_PartFrame(parts, index, deflections, rolls, axes, &translation);

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  Cg_PartPlace(axes, translation, forward, Vec3_Negate(right), up, origin, partOrigin, partAngles);
}

/**
 * @see cg_parts.h
 */
float Cg_SmoothDeflection(float current, float target, float seconds) {

  const float step = (target - current) * (1.f - expf(-seconds / CG_DEFLECTION_TIME));
  const float limit = CG_DEFLECTION_RATE * seconds;

  return current + Clampf(step, -limit, limit);
}
