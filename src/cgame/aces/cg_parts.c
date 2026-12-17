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

/**
 * @brief Each joint's droop, in degrees, in calm air, from the mouth to the tail: together they hang the
 * tail a little past straight down. And the speeds, in metres per second, at which each begins to rise
 * and stands straight out: 5, 7.5, 10, 12.5 and 15 knots, as FlightGear's windsock fills.
 */
static const float windsockLimp[CG_WINDSOCK_JOINTS] = { 40.f, 26.f, 18.f, 9.f, 5.f };
static const float windsockRise[CG_WINDSOCK_JOINTS] = { .4f, 1.4f, 2.6f, 3.9f, 5.1f };
static const float windsockStraight[CG_WINDSOCK_JOINTS] = { 2.57f, 3.86f, 5.14f, 6.43f, CG_WINDSOCK_FULL };

/**
 * @brief How quickly each joint follows the air in the sock, its natural frequency in radians per
 * second, slower toward the tail, which lags the rest; and how much less than critically it is damped,
 * so that a joint rises past where it settles, a little, and falls back.
 */
static const float windsockStiffness[CG_WINDSOCK_JOINTS] = { 5.5f, 4.8f, 4.2f, 3.7f, 3.3f };
#define CG_WINDSOCK_DAMPING .6f

/**
 * @brief The time, in seconds, in which the sock fills most of the way to a rising wind, and empties
 * to a falling one, which is slower: the fabric falls, and the air in it has to go out of its tail.
 */
#define CG_WINDSOCK_FILL_TIME .35f
#define CG_WINDSOCK_EMPTY_TIME 1.1f

/**
 * @brief The weathervane: the square of the frame's natural frequency, in radians per second, per
 * square metre per second of the wind, up to CG_WINDSOCK_VANE_WIND; its damping, a fraction of
 * critical, so that it swings a little past the wind; and the friction of its swivel, per second,
 * which stops it in calm air.
 */
#define CG_WINDSOCK_VANE .25f
#define CG_WINDSOCK_VANE_WIND 10.f
#define CG_WINDSOCK_VANE_DAMPING .35f
#define CG_WINDSOCK_SWIVEL .4f

/**
 * @brief The most of a frame that the sock is moved through, in seconds, after a hitch, and the
 * longest step it is moved by.
 */
#define CG_WINDSOCK_MAX_TIME .5f
#define CG_WINDSOCK_STEP (1.f / 60.f)

/**
 * @brief The tail's flutter: how often it wags, in hertz, in calm air and per metre per second of the
 * fill; how far its first and its last joint turn to either side, in degrees, at its most; and how far
 * each joint's wag lags the one before it's, in radians, so that the wag runs down the sock.
 */
#define CG_WINDSOCK_FLUTTER_RATE .8f
#define CG_WINDSOCK_FLUTTER_RATE_PER_SPEED .12f
#define CG_WINDSOCK_FLUTTER_FIRST .4f
#define CG_WINDSOCK_FLUTTER_LAST 2.4f
#define CG_WINDSOCK_FLUTTER_LAG .9f

/**
 * @return The smooth step of `x` from 0, at or below `edge0`, to 1, at or above `edge1`.
 */
static float Cg_WindsockStep(float edge0, float edge1, float x) {
  const float t = Clampf01((x - edge0) / (edge1 - edge0));
  return t * t * (3.f - 2.f * t);
}

/**
 * @see cg_parts.h
 */
float Cg_WindsockDroop(int32_t joint, float speed) {

  assert(joint >= 0 && joint < CG_WINDSOCK_JOINTS);

  return windsockLimp[joint] * (1.f - Cg_WindsockStep(windsockRise[joint], windsockStraight[joint], speed));
}

/**
 * @return The wind's speed across the ground, in metres per second, which fills the sock and turns it.
 */
static float Cg_WindsockSpeed(const Vec3 wind) {
  return sqrtf(wind.x * wind.x + wind.y * wind.y);
}

/**
 * @see cg_parts.h
 */
void Cg_WindsockInit(CGameWindsock *sock, const Vec3 wind, float yaw, float phase) {

  memset(sock, 0, sizeof(*sock));

  sock->fill = Cg_WindsockSpeed(wind);
  sock->yaw = sock->fill > .1f ? Degrees(atan2f(wind.y, wind.x)) : yaw;
  sock->phase = phase;

  for (int32_t i = 0; i < CG_WINDSOCK_JOINTS; i++) {
    sock->droop[i] = Cg_WindsockDroop(i, sock->fill);
  }
}

/**
 * @return The angle, in degrees, wrapped to [-180, 180).
 */
static float Cg_WindsockWrap(float degrees) {
  return ClampEuler(degrees + 180.f) - 180.f;
}

/**
 * @see cg_parts.h
 */
void Cg_WindsockUpdate(CGameWindsock *sock, const Vec3 wind, float seconds) {

  seconds = Clampf(seconds, 0.f, CG_WINDSOCK_MAX_TIME);
  if (seconds <= 0.f) {
    return;
  }

  const float speed = Cg_WindsockSpeed(wind);
  const float heading = speed > 0.f ? Degrees(atan2f(wind.y, wind.x)) : sock->yaw;

  // the weathervane's stiffness grows with the pressure of the air, and its damping with its stiffness
  const float stiffness = CG_WINDSOCK_VANE * Minf(speed * speed, CG_WINDSOCK_VANE_WIND * CG_WINDSOCK_VANE_WIND);
  const float damping = 2.f * CG_WINDSOCK_VANE_DAMPING * sqrtf(stiffness) + CG_WINDSOCK_SWIVEL;

  const int32_t steps = (int32_t) ceilf(seconds / CG_WINDSOCK_STEP);
  const float dt = seconds / steps;

  for (int32_t step = 0; step < steps; step++) {

    // the air in it: it fills quickly, and empties more slowly
    const float time = speed > sock->fill ? CG_WINDSOCK_FILL_TIME : CG_WINDSOCK_EMPTY_TIME;
    sock->fill += (speed - sock->fill) * (1.f - expf(-dt / time));

    // it turns toward the wind by the sine of half the angle between, which is greatest with the wind
    // behind it, so that it never balances there, as it would by the sine of the angle
    const float error = Cg_WindsockWrap(heading - sock->yaw);
    const float torque = stiffness * Degrees(2.f * sinf(Radians(error) * .5f));
    sock->yawSpeed += (torque - damping * sock->yawSpeed) * dt;
    sock->yaw += sock->yawSpeed * dt;

    // each joint rises toward the droop of the air in it, and settles, and no higher than straight
    for (int32_t i = 0; i < CG_WINDSOCK_JOINTS; i++) {
      const float omega = windsockStiffness[i];
      const float target = Cg_WindsockDroop(i, sock->fill);
      const float accel = omega * omega * (target - sock->droop[i]) - 2.f * CG_WINDSOCK_DAMPING * omega * sock->droopSpeed[i];
      sock->droopSpeed[i] += accel * dt;
      sock->droop[i] += sock->droopSpeed[i] * dt;
      if (sock->droop[i] < 0.f) {
        sock->droop[i] = 0.f;
        sock->droopSpeed[i] = Maxf(0.f, sock->droopSpeed[i]);
      }
    }

    sock->flutter += 2.f * (float) M_PI * (CG_WINDSOCK_FLUTTER_RATE + CG_WINDSOCK_FLUTTER_RATE_PER_SPEED * sock->fill) * dt;
  }

  sock->yaw = Cg_WindsockWrap(sock->yaw);
  sock->flutter = fmodf(sock->flutter, 2.f * (float) M_PI);
}

/**
 * @return The degrees that the joint turns to the left, by the right-hand rule about the sock's up,
 * as the tail flutters: nothing in calm air, and more toward the tail and the stronger the fill.
 */
static float Cg_WindsockSwing(const CGameWindsock *sock, int32_t joint) {

  const float strength = Cg_WindsockStep(1.5f, 9.f, sock->fill);
  const float reach = CG_WINDSOCK_FLUTTER_FIRST + (CG_WINDSOCK_FLUTTER_LAST - CG_WINDSOCK_FLUTTER_FIRST) * joint / (CG_WINDSOCK_JOINTS - 1);

  return strength * reach * sinf(sock->flutter + sock->phase - CG_WINDSOCK_FLUTTER_LAG * joint);
}

/**
 * @see cg_parts.h
 */
void Cg_WindsockFrame(const CGameWindsock *sock, int32_t segment, Vec3 axes[3], Vec3 *translation) {

  assert(segment >= 0 && segment < CG_WINDSOCK_SEGMENTS);

  static const float hinges[CG_WINDSOCK_JOINTS][2] = CG_WINDSOCK_HINGES;

  axes[0] = MakeVec3(1.f, 0.f, 0.f);
  axes[1] = MakeVec3(0.f, 1.f, 0.f);
  axes[2] = MakeVec3(0.f, 0.f, 1.f);
  *translation = Vec3_Zero();

  // the segment's own joint first, and then each joint nearer the mouth: each turns the segment to
  // either side about the sock's up, and then down about its left, at its hinge
  for (int32_t i = segment - 1; i >= 0; i--) {
    const Vec3 hinge = MakeVec3(hinges[i][0], 0.f, hinges[i][1]);

    const struct {
      Vec3 axis;
      float radians;
    } turns[] = {
      { MakeVec3(0.f, 0.f, 1.f), Radians(Cg_WindsockSwing(sock, i)) },
      { MakeVec3(0.f, 1.f, 0.f), Radians(sock->droop[i]) },
    };

    for (size_t j = 0; j < lengthof(turns); j++) {
      for (int32_t k = 0; k < 3; k++) {
        axes[k] = Vec3_RotateAxis(axes[k], turns[j].axis, turns[j].radians);
      }
      *translation = Vec3_Add(hinge, Vec3_RotateAxis(Vec3_Subtract(*translation, hinge), turns[j].axis, turns[j].radians));
    }
  }
}
