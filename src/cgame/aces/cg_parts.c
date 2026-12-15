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
 * @brief Reads the numbers in the text, which are separated by spaces.
 * @return The count read, or -1 if the text holds anything else, or more than `max`.
 */
static int32_t Cg_ParseFloats(const char *text, float *out, int32_t max) {

  int32_t count = 0;
  while (*text) {
    char *end;
    const float f = strtof(text, &end);
    if (end == text) {
      if (*text == ' ') {
        text++;
        continue;
      }
      return -1;
    }
    if (count == max) {
      return -1;
    }
    out[count++] = f;
    text = end;
  }
  return count;
}

/**
 * @brief Gives the reason, and where, that parsing stopped.
 */
static bool Cg_ParsePartsError(char *error, size_t size, uint32_t row, const char *format, const char *a) {
  snprintf(error, size, "line %u: ", row);
  const size_t length = strlen(error);
  snprintf(error + length, size - length, format, a);
  return false;
}

/**
 * @see cg_parts.h
 */
bool Cg_ParseParts(const char *text, CGameParts *parts, char *error, size_t size) {

  memset(parts, 0, sizeof(*parts));
  snprintf(error, size, "%s", "");

  Parser parser = Parse_Init(text, PARSER_ALL_COMMENTS);
  char token[MAX_STRING_CHARS];

  while (Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {

    if (Str_Compare(token, "{")) {
      return Cg_ParsePartsError(error, size, parser.position.row, "expected {, read %s", token);
    }

    if (parts->numParts == CG_MAX_PARTS) {
      return Cg_ParsePartsError(error, size, parser.position.row, "%s", "more parts than an aircraft has");
    }

    CGamePart *part = &parts->parts[parts->numParts];
    part->parent = -1;

    bool named = false, driven = false, pivoted = false, axised = false, tabled = false, radiused = false, rested = false, closed = false;

    char key[MAX_STRING_CHARS];
    while (Parse_Token(&parser, PARSE_DEFAULT, key, sizeof(key))) {

      if (!Str_Compare(key, "}")) {
        closed = true;
        break;
      }

      if (!Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {
        return Cg_ParsePartsError(error, size, parser.position.row, "%s has no value", key);
      }

      float f[2 * CG_MAX_PART_TABLE];

      if (!Str_Compare(key, "part")) {
        if (!*token || strlen(token) >= sizeof(part->name)) {
          return Cg_ParsePartsError(error, size, parser.position.row, "bad part name %s", token);
        }
        for (int32_t i = 0; i < parts->numParts; i++) {
          if (!Str_Compare(parts->parts[i].name, token)) {
            return Cg_ParsePartsError(error, size, parser.position.row, "part %s is given twice", token);
          }
        }
        snprintf(part->name, sizeof(part->name), "%s", token);
        named = true;
      } else if (!Str_Compare(key, "model")) {
        if (!*token || strlen(token) >= sizeof(part->model)) {
          return Cg_ParsePartsError(error, size, parser.position.row, "bad model %s", token);
        }
        snprintf(part->model, sizeof(part->model), "%s", token);
      } else if (!Str_Compare(key, "driver")) {
        const char *names[CG_NUM_DEFLECTIONS] = {
          [CG_DEFLECTION_ELEVATOR] = "elevator",
          [CG_DEFLECTION_AILERON] = "aileron",
          [CG_DEFLECTION_RUDDER] = "rudder",
        };
        int32_t i;
        for (i = 0; i < CG_NUM_DEFLECTIONS; i++) {
          if (!Str_Compare(names[i], token)) {
            part->driver = (CGameDeflection) i;
            break;
          }
        }
        part->wheels = i == CG_NUM_DEFLECTIONS && !Str_Compare(token, "wheels");
        if (i == CG_NUM_DEFLECTIONS && !part->wheels) {
          return Cg_ParsePartsError(error, size, parser.position.row, "unknown driver %s", token);
        }
        driven = true;
      } else if (!Str_Compare(key, "pivot")) {
        if (Cg_ParseFloats(token, f, 3) != 3) {
          return Cg_ParsePartsError(error, size, parser.position.row, "pivot is not three numbers: %s", token);
        }
        part->pivot = MakeVec3(f[0], f[1], f[2]);
        pivoted = true;
      } else if (!Str_Compare(key, "axis")) {
        if (Cg_ParseFloats(token, f, 3) != 3 || Vec3_Length(MakeVec3(f[0], f[1], f[2])) < 1e-6f) {
          return Cg_ParsePartsError(error, size, parser.position.row, "axis is not three numbers, not all zero: %s", token);
        }
        part->axis = Vec3_Normalize(MakeVec3(f[0], f[1], f[2]));
        axised = true;
      } else if (!Str_Compare(key, "table")) {
        const int32_t n = Cg_ParseFloats(token, f, 2 * CG_MAX_PART_TABLE);
        if (n < 2 || (n & 1)) {
          return Cg_ParsePartsError(error, size, parser.position.row, "table is not pairs of deflection and degrees: %s", token);
        }
        part->numTable = n / 2;
        for (int32_t i = 0; i < part->numTable; i++) {
          part->input[i] = f[2 * i];
          part->degrees[i] = f[2 * i + 1];
          if (i && part->input[i] <= part->input[i - 1]) {
            return Cg_ParsePartsError(error, size, parser.position.row, "table's deflections do not rise: %s", token);
          }
        }
        tabled = true;
      } else if (!Str_Compare(key, "radius")) {
        if (Cg_ParseFloats(token, f, 1) != 1 || !(f[0] >= CG_WHEELS_RADIUS_MIN && f[0] <= CG_STRUCTURE_RADIUS_MAX)) {
          return Cg_ParsePartsError(error, size, parser.position.row, "radius is not a number of metres, from .05 to 50: %s", token);
        }
        part->radius = f[0];
        radiused = true;
      } else if (!Str_Compare(key, "break")) {
        const char *names[] = { [CG_BREAK_LEFT] = "left", [CG_BREAK_RIGHT] = "right", [CG_BREAK_TAIL] = "tail" };
        for (int32_t i = CG_BREAK_LEFT; i <= CG_BREAK_TAIL; i++) {
          if (!Str_Compare(names[i], token)) {
            part->structure = (CGameBreak) i;
          }
        }
        if (part->structure == CG_BREAK_NONE) {
          return Cg_ParsePartsError(error, size, parser.position.row, "unknown structure %s", token);
        }
      } else if (!Str_Compare(key, "rest")) {
        if (Cg_ParseFloats(token, f, 1) != 1 || !(f[0] >= 0.f && f[0] <= CG_STRUCTURE_RADIUS_MAX)) {
          return Cg_ParsePartsError(error, size, parser.position.row, "rest is not a number of metres, from 0 to 50: %s", token);
        }
        part->rest = f[0];
        rested = true;
      } else if (!Str_Compare(key, "fixed")) {
        if (Str_Compare(token, "0") && Str_Compare(token, "1")) {
          return Cg_ParsePartsError(error, size, parser.position.row, "fixed is not 0 or 1: %s", token);
        }
        part->fixed = !Str_Compare(token, "1");
      } else if (!Str_Compare(key, "parent")) {
        for (int32_t i = 0; i < parts->numParts; i++) {
          if (!Str_Compare(parts->parts[i].name, token)) {
            part->parent = i;
          }
        }
        if (part->parent == -1) {
          return Cg_ParsePartsError(error, size, parser.position.row, "parent %s is not a part given before it", token);
        }
      } else {
        return Cg_ParsePartsError(error, size, parser.position.row, "unknown key %s", key);
      }
    }

    if (!closed) {
      return Cg_ParsePartsError(error, size, parser.position.row, "%s", "a block that is not closed");
    }

    if (part->structure) {
      if (!named || !pivoted || !radiused || !rested || !*part->model || driven || axised || tabled || part->wheels || part->parent != -1) {
        return Cg_ParsePartsError(error, size, parser.position.row, "part %s is a structure, which has a model, a pivot, a rest and a radius, and no driver, axis, table or parent", part->name);
      }
      for (int32_t i = 0; i < parts->numParts; i++) {
        if (parts->parts[i].structure == part->structure) {
          return Cg_ParsePartsError(error, size, parser.position.row, "part %s is a structure that is given twice", part->name);
        }
      }
      parts->numParts++;
      continue;
    }

    if (rested) {
      return Cg_ParsePartsError(error, size, parser.position.row, "part %s has a rest, which only a structure has", part->name);
    }

    if (!named || !driven || !pivoted || !axised || (!tabled && !part->wheels)) {
      return Cg_ParsePartsError(error, size, parser.position.row, "part %s lacks its part, driver, pivot, axis or table", part->name);
    }

    if (part->wheels) {
      if (tabled) {
        return Cg_ParsePartsError(error, size, parser.position.row, "part %s is the wheels, which have a radius and no table", part->name);
      }
      if (!radiused) {
        return Cg_ParsePartsError(error, size, parser.position.row, "part %s is the wheels, and lacks its radius", part->name);
      }
      if (part->axis.y <= 0.f) {
        return Cg_ParsePartsError(error, size, parser.position.row, "part %s is the wheels, whose axis must point toward the left wing", part->name);
      }
      if (part->radius > CG_WHEELS_RADIUS_MAX) {
        return Cg_ParsePartsError(error, size, parser.position.row, "part %s has a radius that is not of a tyre, from .05 to 2 metres", part->name);
      }
    } else if (radiused) {
      return Cg_ParsePartsError(error, size, parser.position.row, "part %s has a radius, which only the wheels have", part->name);
    }

    parts->numParts++;
  }

  return true;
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
Vec3 Cg_TurnVector(const Vec3 v, const Vec3 axis, float radians) {

  const float s = sinf(radians), c = cosf(radians);

  return Vec3_Add(Vec3_Add(Vec3_Scale(v, c), Vec3_Scale(Vec3_Cross(axis, v), s)),
                  Vec3_Scale(axis, Vec3_Dot(axis, v) * (1.f - c)));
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
      axes[j] = Cg_TurnVector(axes[j], part->axis, radians);
    }
    *translation = Vec3_Add(part->pivot, Cg_TurnVector(Vec3_Subtract(*translation, part->pivot), part->axis, radians));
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
