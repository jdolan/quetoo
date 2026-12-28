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

#include "bg_aircraft.h"
#include "bg_flight.h"

/**
 * @brief The most parts an aircraft has, and the most entries in the table of one's travel.
 */
#define CG_MAX_PARTS 24
#define CG_MAX_PART_TABLE 8

/**
 * @brief What turns a part: the elevator, the ailerons and the rudder, each a deflection from -1 to 1.
 */
typedef enum {
  CG_DEFLECTION_ELEVATOR,
  CG_DEFLECTION_AILERON,
  CG_DEFLECTION_RUDDER,
  CG_NUM_DEFLECTIONS
} CGameDeflection;

/**
 * @brief The structures an aircraft breaks up into, which a part may be: the left wings, the right
 * wings and the tail.
 */
typedef enum {
  CG_BREAK_NONE,
  CG_BREAK_LEFT,
  CG_BREAK_RIGHT,
  CG_BREAK_TAIL,
} CGameBreak;

/**
 * @brief A part of an aircraft that turns, as its model's `aircraft.json` describes it: a control
 * surface, drawn as an entity of its own, turned about its hinge by a degree of travel that its
 * deflection gives; or its wheels, which no control turns, but the ground, as the aircraft rolls over
 * it; or a structure, the wings of a side or its tail, which turns nothing but is drawn as a part of
 * its own so that it can separate, with the parts that are nested in it.
 */
typedef struct {

  /**
   * @brief The part's name, which its model's is, as `<name>.obj` in the aircraft's directory.
   */
  char name[32];

  /**
   * @brief The part's model, relative to the aircraft's directory, or empty for a part that turns
   * only the parts nested in it.
   */
  char model[64];

  /**
   * @brief What turns the part, unless it is the aircraft's wheels.
   */
  CGameDeflection driver;

  /**
   * @brief True for the aircraft's wheels, which have no driver or travel: they turn about their axle
   * by the distance the aircraft rolls, divided by their radius.
   */
  bool wheels;

  /**
   * @brief Which structure the part is, if it is one: it has no driver, axis or travel, and its pivot is
   * its centre of mass, which it tumbles about when it separates.
   */
  CGameBreak structure;

  /**
   * @brief The radius of the wheels' tyres, in metres, of a part that is the aircraft's wheels; or the
   * distance from a structure's pivot to its farthest point.
   */
  float radius;

  /**
   * @brief How far, in metres, a structure's pivot is above its lowest point, as the aircraft is level:
   * how high the pivot is when it lies flat on the ground.
   */
  float rest;

  /**
   * @brief A point on the part's hinge line, or the wheels' axle, and its direction, a unit vector, in
   * the airframe's coordinates: x toward the nose, y toward the left wing and z up. A wheels' axle
   * points toward the left wing, so that wheels that roll forward turn right-handed about it.
   */
  Vec3 pivot, axis;

  /**
   * @brief The part's travel: the degrees, about the axis and by the right-hand rule, that each
   * deflection turns it, piecewise linear between the entries and held beyond them. The wheels have
   * none.
   */
  int32_t numTable;
  float input[CG_MAX_PART_TABLE], degrees[CG_MAX_PART_TABLE];

  /**
   * @brief The index of the part this one is nested in, which turns it about its own pivot as well,
   * or -1.
   */
  int32_t parent;

  /**
   * @brief True if the part stays on when its control is shot away, and goes slack, as a warping
   * wing's, which is the wing itself. Any other is shed.
   */
  bool fixed;
} CGamePart;

/**
 * @brief An aircraft's parts, parents before the parts nested in them.
 */
typedef struct {
  CGamePart parts[CG_MAX_PARTS];
  int32_t numParts;
} CGameParts;

/**
 * @brief Reads an aircraft's parts: the `parts` of its model's `aircraft.json`, each an object that
 * may nest `parts` of its own, which it turns about its own pivot as well. Each names its `name`,
 * optionally its `model`, its `driver` (elevator, aileron, rudder or wheels), its `pivot` and
 * `axis`, its `travel`, pairs of deflection and degrees, and optionally whether it is `fixed`. The
 * wheels have no `travel`, but a `radius`, in metres, and an `axis` that points toward the left
 * wing. A structure has a `break` (left, right or tail) in place of a driver, axis and travel, a
 * `pivot` at its centre of mass, a `rest` height and a `radius`, and nests in no part. A part's
 * `hitBoxes` are the game's.
 * @return True if the parts were read in full; else the reader's error says where they were not.
 */
bool Cg_ReadParts(PMoveReader *reader, const Dictionary *root, CGameParts *parts);

/**
 * @return The degrees the part turns by at the deflection.
 */
float Cg_PartDegrees(const CGamePart *part, float deflection);

/**
 * @return The degrees that the part, the aircraft's wheels, turns by as the aircraft rolls the distance,
 * in metres, along its heading: forward, they turn right-handed about their axle, which points toward
 * the left wing.
 */
float Cg_WheelDegrees(const CGamePart *part, float distance);

/**
 * @brief Where a part is, and how it is turned, in the airframe's coordinates: the model's axes as they
 * are turned, and where its origin goes, by the deflections, and the parts it is nested in.
 * @param axes Receives the part's axes, in the airframe's.
 * @param translation Receives where the part's model origin is, in the airframe's.
 */
void Cg_PartFrame(const CGameParts *parts, int32_t index, const float deflections[CG_NUM_DEFLECTIONS],
                  const float rolls[CG_MAX_PARTS], Vec3 axes[3], Vec3 *translation);

/**
 * @brief Places a part that has a frame, as `Cg_PartFrame` gives, in the world: for a body whose
 * forward, left and up are given, at `origin`, the part's entity's origin and angles.
 * @param translation Where the part's model origin is, from the body's origin, in the airframe's axes.
 */
void Cg_PartPlace(const Vec3 axes[3], const Vec3 translation, const Vec3 forward, const Vec3 left, const Vec3 up,
                  const Vec3 origin, Vec3 *partOrigin, Vec3 *partAngles);

/**
 * @brief Poses a part: where an entity must be, and at what angles, to draw the part's model, which
 * is in the airframe's coordinates, as it is turned by the deflections, in an aircraft at the
 * origin and the angles. The part is turned about its own pivot, and then by each part it is
 * nested in about that part's.
 * @param deflections The deflection of each driver, from -1 to 1.
 * @param rolls The degrees that each of the parts that are the aircraft's wheels has turned, by part, or
 * `NULL` for wheels that stand still.
 * @param partOrigin Receives the entity's origin.
 * @param partAngles Receives the entity's angles.
 */
void Cg_PartPose(const CGameParts *parts, int32_t index, const float deflections[CG_NUM_DEFLECTIONS],
                 const float rolls[CG_MAX_PARTS], const Vec3 origin, const Vec3 angles, Vec3 *partOrigin,
                 Vec3 *partAngles);

/**
 * @return The deflection of a surface, as it is drawn, that has been drawn at `current` and is
 * flown at `target`, after `seconds`: the surface does not jump to a deflection that arrives in
 * 25 ms steps, or leap from one stop to the other, as a stick that is worked does not.
 */
float Cg_SmoothDeflection(float current, float target, float seconds);

/**
 * @brief A fragment of an aircraft: a structure that came away with what is nested in it, or a part
 * shed from it, as a rigid body of wood and fabric, which tumbles through the air, strikes the ground,
 * bounces and cartwheels, skids along it, comes to rest, and settles flat on it, its lowest point on
 * the ground. It is the client game's alone: no entity of the server's is one.
 */
typedef struct {

  /**
   * @brief Its middle, the middle of its box, which it tumbles about, in the world; and its velocity.
   */
  Vec3 origin, velocity;

  /**
   * @brief Its forward, left and up, which turn as it tumbles.
   */
  Vec3 axes[3];

  /**
   * @brief Its angular velocity, in radians per second, about the world's axes.
   */
  Vec3 spin;

  /**
   * @brief Its extent about its middle, in its own axes: the box of its models, which a corner of
   * meets the ground.
   */
  Box3 bounds;

  /**
   * @brief The speed, in metres per second, at which it falls steadily through still air.
   */
  float descent;

  /**
   * @brief The seconds it has spent on the ground, as it skids and rolls, and whether it has come
   * to rest.
   */
  float grounded;
  bool resting;

  /**
   * @brief Where it came to rest: the ground beneath its middle and the ground's normal; its axes as
   * it came to rest; the turn that lays the face of its box that is most nearly down flat on the
   * ground, about an axis, in radians; and how far it has settled, from 0 to 1.
   */
  Vec3 ground, normal;
  Vec3 restAxes[3];
  Vec3 settleAxis;
  float settleAngle, settled;

  /**
   * @brief How long, in seconds, it has been still on the ground, and how long its middle has been
   * in the world, which it climbs out of.
   */
  float still, buried;

  /**
   * @brief Whether the ground far beneath it has been sought, from where, and its height: high above
   * it, only its middle meets the world, until it is near the ground, or has drifted far from where
   * the ground was sought.
   */
  bool sounded;
  Vec3 sounding;
  float floor;

  /**
   * @brief Where it last struck the ground, and how hard, in metres per second into it, by the last
   * `Cg_MoveFragment`, or 0.
   */
  Vec3 impact;
  float impactSpeed;
} CGameFragment;

/**
 * @brief The slabs that a model's box is cut into along each of its axes, to find where its surface is.
 */
#define CG_SOLID_SLABS 128

/**
 * @brief How much of a model's surface, in square metres, is in each slab of its box, along each axis.
 */
typedef struct {
  Box3 bounds;
  float area[3][CG_SOLID_SLABS];
} CGameSolid;

/**
 * @brief Adds a triangle of the model's surface, which is within its box, to the slabs that its corners are in.
 */
void Cg_SolidTriangle(CGameSolid *solid, const Vec3 a, const Vec3 b, const Vec3 c);

/**
 * @return The box that the model lies on: its own, less the ends of each axis that hold next to none of its
 * surface, as its rigging's wires do, which reach nearly a metre below a biplane's wing, and would hold it up.
 */
Box3 Cg_SolidBounds(const CGameSolid *solid);

/**
 * @brief Traces a point through the world, as a fragment meets it.
 */
typedef CollisionTrace (*CGameFragmentTracer)(const Vec3 start, const Vec3 end);

/**
 * @return How far the fragment's box reaches below its middle along the normal, at the axes: the
 * depth of its lowest corner.
 */
float Cg_FragmentDepth(const Box3 bounds, const Vec3 axes[3], const Vec3 normal);

/**
 * @brief Moves the fragment through `seconds`, in steps short enough that a bounce is met: gravity
 * pulls it, drag that grows as the square of its speed through the air, which moves at the wind,
 * holds it to its descent, and it tumbles. Its middle meets the world as a point, and its lowest
 * corner the ground beneath it: it bounces off it, and the blow, struck at that corner, turns it, so
 * that a wing that strikes with its tip cartwheels; it skids, by its friction, and its spin dies on
 * the ground. Slow and still, or long enough on the ground, it comes to rest, and settles flat, its
 * lowest point on the ground, tilted to its slope.
 * @param wind The wind where it is, in metres per second.
 * @param Trace Traces a point through the world.
 */
void Cg_MoveFragment(CGameFragment *f, const Vec3 wind, float seconds, CGameFragmentTracer Trace);
