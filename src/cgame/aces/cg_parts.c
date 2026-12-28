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
    *partAngles = MakeVec3(pitch, Degrees(atan2f(partForward.y, partForward.x)), Pm_Roll(partRight, partUp));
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
 * @brief How a fragment moves: the longest step, in seconds, through which it is moved at once; the
 * share of its speed into the ground that a blow gives back, and the speed into it, in metres per
 * second, below which it gives none back; the friction of wood and fabric skidding on turf; how
 * fast, of each second, the turf takes its speed along the ground and its spin as it ploughs and
 * rolls through it; and the fastest it spins, in radians per second.
 */
#define CG_FRAGMENT_STEP .008f
#define CG_FRAGMENT_RESTITUTION .3f
#define CG_FRAGMENT_BOUNCE 1.5f
#define CG_FRAGMENT_FRICTION .55f
#define CG_FRAGMENT_PLOUGH .5f
#define CG_FRAGMENT_ROLL 2.f
#define CG_FRAGMENT_SPIN_MAX 14.f

/**
 * @brief How near the ground, in metres, a corner is on it; how slow, in metres per second, and how
 * slowly turning, in radians per second, a fragment on the ground is still; how long, in seconds, it
 * is still before it rests, and the longest it skids or rolls before it rests regardless; and how
 * long it takes to settle flat.
 */
#define CG_FRAGMENT_CONTACT .02f
#define CG_FRAGMENT_STILL_SPEED .6f
#define CG_FRAGMENT_STILL_SPIN 1.2f
#define CG_FRAGMENT_STILL_TIME .15f
#define CG_FRAGMENT_GROUND_TIME 8.f
#define CG_FRAGMENT_SETTLE .35f

/**
 * @brief How far below a fragment, in metres, the ground is sought when none is near it; how far it
 * drifts from where it was sought before it is sought again; how fast, in metres per second, a
 * fragment whose middle is in the world climbs out of it; and how long, in seconds, it tries.
 */
#define CG_FRAGMENT_SOUNDING 256.f
#define CG_FRAGMENT_SOUNDING_DRIFT 16.f
#define CG_FRAGMENT_CLIMB 10.f
#define CG_FRAGMENT_BURIED 1.f

/**
 * @brief The share of a model's surface that the box it lies on leaves out at each end of each axis: more than
 * any aircraft's wires and fittings are of its wing's, and an eighth of what the skin of a biplane's lower wing is,
 * so that a wing lies within a few centimetres of its skin.
 */
#define CG_SOLID_SHARE .03f

/**
 * @see cg_parts.h
 */
void Cg_SolidTriangle(CGameSolid *solid, const Vec3 a, const Vec3 b, const Vec3 c) {

  const float area = .5f * Vec3_Length(Vec3_Cross(Vec3_Subtract(b, a), Vec3_Subtract(c, a)));
  const Vec3 size = Box3_Size(solid->bounds);
  const Vec3 corners[] = { a, b, c };

  for (size_t i = 0; i < lengthof(corners); i++) {
    for (int32_t j = 0; j < 3; j++) {
      const float f = size.xyz[j] > 0.f ? (corners[i].xyz[j] - solid->bounds.mins.xyz[j]) / size.xyz[j] : 0.f;
      solid->area[j][Mini(Maxi((int32_t) (f * CG_SOLID_SLABS), 0), CG_SOLID_SLABS - 1)] += area / 3.f;
    }
  }
}

/**
 * @see cg_parts.h
 */
Box3 Cg_SolidBounds(const CGameSolid *solid) {

  Box3 box = solid->bounds;
  const Vec3 size = Box3_Size(box);

  for (int32_t j = 0; j < 3; j++) {

    float total = 0.f;
    for (int32_t i = 0; i < CG_SOLID_SLABS; i++) {
      total += solid->area[j][i];
    }

    if (total <= 0.f) {
      continue;
    }

    const float least = CG_SOLID_SHARE * total;

    int32_t first = 0, last = CG_SOLID_SLABS - 1;
    for (float area = solid->area[j][first]; area < least; area += solid->area[j][first]) {
      first++;
    }
    for (float area = solid->area[j][last]; area < least; area += solid->area[j][last]) {
      last--;
    }

    box.mins.xyz[j] = solid->bounds.mins.xyz[j] + size.xyz[j] * first / CG_SOLID_SLABS;
    box.maxs.xyz[j] = solid->bounds.mins.xyz[j] + size.xyz[j] * (last + 1) / CG_SOLID_SLABS;
  }

  return box;
}

/**
 * @return The offset from the fragment's middle, in the world, of the corner of its box at the axes
 * that reaches farthest along `dir`.
 */
static Vec3 Cg_FragmentCorner(const Box3 bounds, const Vec3 axes[3], const Vec3 dir) {

  Vec3 corner = Vec3_Zero();

  for (int32_t j = 0; j < 3; j++) {
    const float d = Vec3_Dot(axes[j], dir);
    corner = Vec3_Fmaf(corner, d > 0.f ? bounds.maxs.xyz[j] : bounds.mins.xyz[j], axes[j]);
  }

  return corner;
}

/**
 * @see cg_parts.h
 */
float Cg_FragmentDepth(const Box3 bounds, const Vec3 axes[3], const Vec3 normal) {
  return Vec3_Dot(Cg_FragmentCorner(bounds, axes, Vec3_Negate(normal)), Vec3_Negate(normal));
}

/**
 * @return The fragment's moment of inertia per unit of its mass, in square metres, about any axis
 * through its middle: a solid's of its reach, as near as one number gives it.
 */
static float Cg_FragmentInertia(const CGameFragment *f) {
  const float reach = Box3_Radius(f->bounds);
  return Maxf(reach * reach / 3.f, .01f);
}

/**
 * @brief Strikes the fragment against the ground, of the normal, at the point of it `r` from its middle:
 * the blow takes its speed into the ground there, and gives some back, and friction takes its slide
 * along it, as far as the blow allows; struck off its middle, each turns it as well.
 */
static void Cg_FragmentStrike(CGameFragment *f, const Vec3 r, const Vec3 n) {

  const float inertia = Cg_FragmentInertia(f);

  const Vec3 contact = Vec3_Add(f->velocity, Vec3_Cross(f->spin, r));
  const float into = -Vec3_Dot(contact, n);
  if (into <= 0.f) {
    return;
  }

  if (into > f->impactSpeed) {
    f->impactSpeed = into;
    f->impact = Vec3_Add(f->origin, r);
  }

  const float restitution = into > CG_FRAGMENT_BOUNCE ? CG_FRAGMENT_RESTITUTION : 0.f;

  const Vec3 rn = Vec3_Cross(r, n);
  const float blow = (1.f + restitution) * into / (1.f + Vec3_Dot(rn, rn) / inertia);

  f->velocity = Vec3_Fmaf(f->velocity, blow, n);
  f->spin = Vec3_Fmaf(f->spin, blow / inertia, rn);

  // the point slides along the ground, which the friction of the blow holds back
  const Vec3 sliding = Vec3_Add(f->velocity, Vec3_Cross(f->spin, r));
  float slide;
  const Vec3 t = Vec3_NormalizeLength(Vec3_Fmaf(sliding, -Vec3_Dot(sliding, n), n), &slide);

  if (slide > 0.f) {
    const Vec3 rt = Vec3_Cross(r, t);
    const float friction = Minf(CG_FRAGMENT_FRICTION * blow, slide / (1.f + Vec3_Dot(rt, rt) / inertia));

    f->velocity = Vec3_Fmaf(f->velocity, -friction, t);
    f->spin = Vec3_Fmaf(f->spin, -friction / inertia, rt);
  }
}

/**
 * @brief How many times as high as its box is wide, on the face that it came down on, a fragment is that does not
 * stand on it, as a wing on its tip and a propeller on its rim, but topples; and how long, in seconds, it takes to
 * topple through a right angle.
 */
#define CG_FRAGMENT_SLENDER 2.f
#define CG_FRAGMENT_TOPPLE .9f

/**
 * @brief Brings the fragment to rest where it lies on the ground of the normal, beneath its middle at
 * `ground`, and readies the turn that lays it flat: the face of its box that is most nearly down, of those
 * that it can stand on, turns down onto the ground, the least way.
 */
static void Cg_FragmentRest(CGameFragment *f, const Vec3 ground, const Vec3 n) {

  f->resting = true;
  f->velocity = Vec3_Zero();
  f->spin = Vec3_Zero();
  f->ground = ground;
  f->normal = n;
  f->settled = 0.f;

  memcpy(f->restAxes, f->axes, sizeof(f->restAxes));

  const Vec3 down = Vec3_Negate(n);

  Vec3 face = f->axes[0];
  float best = -FLT_MAX;
  const Vec3 size = Box3_Size(f->bounds);

  for (int32_t j = 0; j < 3; j++) {

    // it topples from a face that is narrow for how high it stands on it
    if (size.xyz[j] > CG_FRAGMENT_SLENDER * Minf(size.xyz[(j + 1) % 3], size.xyz[(j + 2) % 3])) {
      continue;
    }

    const float d = Vec3_Dot(f->axes[j], down);
    if (fabsf(d) > best) {
      best = fabsf(d);
      face = d < 0.f ? Vec3_Negate(f->axes[j]) : f->axes[j];
    }
  }

  float sine;
  const Vec3 axis = Vec3_NormalizeLength(Vec3_Cross(face, down), &sine);

  f->settleAxis = sine > 1e-6f ? axis : Vec3_Up();
  f->settleAngle = sine > 1e-6f ? atan2f(sine, Vec3_Dot(face, down)) : 0.f;
}

/**
 * @brief Lays the resting fragment toward flat on the ground, by the share it has settled, with its
 * lowest corner on the ground as it turns.
 */
static void Cg_FragmentSettle(CGameFragment *f, float seconds) {

  if (f->settled >= 1.f) {
    return;
  }

  f->settled = Minf(1.f, f->settled + seconds / Maxf(CG_FRAGMENT_SETTLE, CG_FRAGMENT_TOPPLE * f->settleAngle / Radians(90.f)));

  const float t = 1.f - (1.f - f->settled) * (1.f - f->settled);
  for (int32_t j = 0; j < 3; j++) {
    f->axes[j] = Vec3_RotateAxis(f->restAxes[j], f->settleAxis, f->settleAngle * t);
  }

  const Vec3 n = f->normal;
  const Vec3 along = Vec3_Fmaf(f->origin, -Vec3_Dot(Vec3_Subtract(f->origin, f->ground), n), n);

  f->origin = Vec3_Fmaf(along, Cg_FragmentDepth(f->bounds, f->axes, n), n);
}

/**
 * @brief Turns the axes by the spin through `seconds`, and squares them again.
 */
static void Cg_FragmentTumble(CGameFragment *f, float seconds) {

  float rate;
  const Vec3 axis = Vec3_NormalizeLength(f->spin, &rate);

  if (rate > CG_FRAGMENT_SPIN_MAX) {
    f->spin = Vec3_Scale(axis, CG_FRAGMENT_SPIN_MAX);
    rate = CG_FRAGMENT_SPIN_MAX;
  }

  if (rate <= 0.f) {
    return;
  }

  for (int32_t j = 0; j < 3; j++) {
    f->axes[j] = Vec3_RotateAxis(f->axes[j], axis, rate * seconds);
  }

  f->axes[0] = Vec3_Normalize(f->axes[0]);
  f->axes[2] = Vec3_Normalize(Vec3_Cross(f->axes[0], f->axes[1]));
  f->axes[1] = Vec3_Cross(f->axes[2], f->axes[0]);
}

/**
 * @brief Moves the fragment through one step.
 */
static void Cg_MoveFragment_step(CGameFragment *f, const Vec3 wind, float dt, CGameFragmentTracer Trace) {

  // gravity, and the drag of the air, which moves at the wind
  f->velocity.z -= PM_GRAVITY * dt;

  const Vec3 air = Vec3_Subtract(f->velocity, wind);
  const float drag = PM_GRAVITY * Vec3_Length(air) / (f->descent * f->descent);
  f->velocity = Vec3_Add(Vec3_Scale(air, Maxf(0.f, 1.f - drag * dt)), wind);

  Cg_FragmentTumble(f, dt);

  // its middle meets the world as a point: a wall, or the ground that it falls onto too fast for
  // a corner to have met it first. A middle that is in the world, as one thrown from where an
  // aircraft dug in may begin, or one that a solid entity has come down on, climbs out of it
  const CollisionTrace tr = Trace(f->origin, Vec3_Fmaf(f->origin, dt, f->velocity));
  if (tr.startSolid) {
    f->buried += dt;
    if (f->buried > CG_FRAGMENT_BURIED) {
      Cg_FragmentRest(f, f->origin, Vec3_Up());
      f->settled = 1.f;
    } else {
      f->origin.z += CG_FRAGMENT_CLIMB * dt;
      f->velocity.z = Maxf(0.f, f->velocity.z);
      f->sounded = false;
    }
    return;
  }

  f->buried = 0.f;
  f->origin = tr.end;

  if (tr.fraction < 1.f) {
    Cg_FragmentStrike(f, Vec3_Zero(), tr.plane.normal);
    f->sounded = false;
  }

  // high above the ground, only its middle meets the world, until it nears the ground, or drifts far
  // from where the ground was sought
  const float reach = Box3_Radius(f->bounds);
  const float probe = 1.5f * reach + CG_FRAGMENT_CONTACT;

  const Vec2 drift = Vec2_Subtract(Vec3_XY(f->origin), Vec3_XY(f->sounding));
  if (f->sounded && f->origin.z - probe > f->floor + 1.f && Vec2_Length(drift) < CG_FRAGMENT_SOUNDING_DRIFT) {
    f->still = 0.f;
    return;
  }

  // its corners meet the ground beneath its middle, each that is in it struck in turn, and the
  // fragment lifted out of it by the deepest
  const CollisionTrace below = Trace(f->origin, Vec3_Fmaf(f->origin, -probe, Vec3_Up()));
  if (below.startSolid || below.fraction == 1.f) {
    const CollisionTrace deeper = Trace(f->origin, Vec3_Fmaf(f->origin, -CG_FRAGMENT_SOUNDING, Vec3_Up()));

    f->sounded = true;
    f->sounding = f->origin;
    f->floor = deeper.fraction < 1.f && !deeper.startSolid ? deeper.end.z : f->origin.z - CG_FRAGMENT_SOUNDING;
    f->still = 0.f;
    return;
  }

  const Vec3 n = below.plane.normal;
  const float height = Vec3_Dot(Vec3_Subtract(f->origin, below.end), n);

  Vec3 corners[8];
  Box3_ToPoints(f->bounds, corners);

  float deepest = -FLT_MAX;
  bool grounded = false;

  for (size_t i = 0; i < lengthof(corners); i++) {
    const Vec3 c = corners[i];
    const Vec3 r = Vec3_Add(Vec3_Add(Vec3_Scale(f->axes[0], c.x), Vec3_Scale(f->axes[1], c.y)), Vec3_Scale(f->axes[2], c.z));

    const float gap = height + Vec3_Dot(r, n);
    if (gap < CG_FRAGMENT_CONTACT) {
      grounded = true;
      deepest = Maxf(deepest, -gap);
      Cg_FragmentStrike(f, r, n);
    }
  }

  if (!grounded) {
    f->still = 0.f;
    return;
  }

  f->origin = Vec3_Fmaf(f->origin, Maxf(0.f, deepest), n);

  // the turf takes its speed along the ground, and its spin, as it ploughs and rolls through it
  const Vec3 normal = Vec3_Scale(n, Vec3_Dot(f->velocity, n));
  const Vec3 along = Vec3_Subtract(f->velocity, normal);
  f->velocity = Vec3_Add(normal, Vec3_Scale(along, Maxf(0.f, 1.f - CG_FRAGMENT_PLOUGH * dt)));
  f->spin = Vec3_Scale(f->spin, Maxf(0.f, 1.f - CG_FRAGMENT_ROLL * dt));

  f->grounded += dt;

  if (Vec3_Length(f->velocity) < CG_FRAGMENT_STILL_SPEED && Vec3_Length(f->spin) < CG_FRAGMENT_STILL_SPIN) {
    f->still += dt;
  } else {
    f->still = 0.f;
  }

  if (f->still > CG_FRAGMENT_STILL_TIME || f->grounded > CG_FRAGMENT_GROUND_TIME) {
    Cg_FragmentRest(f, below.end, n);
  }
}

/**
 * @see cg_parts.h
 */
void Cg_MoveFragment(CGameFragment *f, const Vec3 wind, float seconds, CGameFragmentTracer Trace) {

  f->impactSpeed = 0.f;

  if (seconds <= 0.f) {
    return;
  }

  const int32_t steps = Maxi(1, (int32_t) ceilf(seconds / CG_FRAGMENT_STEP));
  const float dt = seconds / steps;

  for (int32_t i = 0; i < steps && !f->resting; i++) {
    Cg_MoveFragment_step(f, wind, dt, Trace);
  }

  if (f->resting) {
    Cg_FragmentSettle(f, seconds);
  }
}
