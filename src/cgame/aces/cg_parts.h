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
 * @brief A part of an aircraft that turns, as its `parts.cfg` describes it: a control surface, drawn
 * as an entity of its own, turned about its hinge by a degree of travel that its deflection gives; or
 * its wheels, which no control turns, but the ground, as the aircraft rolls over it; or a structure,
 * the wings of a side or its tail, which turns nothing but is drawn as a part of its own so that it
 * can separate, with the parts that are nested in it.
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
 * @brief Parses an aircraft's `parts.cfg`: blocks of quoted keys and values, one for each part, which
 * name its `part`, optionally its `model`, its `driver` (elevator, aileron, rudder or wheels), its
 * `pivot` and `axis`, its `table` of deflections and degrees, optionally the `parent` part, which
 * must be one given before it, and optionally whether it is `fixed`, 0 or 1. The wheels have no
 * `table`, but a `radius`, in metres, and an `axis` that points toward the left wing. A structure
 * has a `break` (left, right or tail) in place of a driver, axis and table, a `pivot` at its centre
 * of mass, a `rest` height and a `radius`, and no `parent`.
 * @param error Receives the reason, and where, if the text is not valid.
 * @return True if the text was parsed in full.
 */
bool Cg_ParseParts(const char *text, CGameParts *parts, char *error, size_t size);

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
 * @return The vector turned about the unit axis, by the right-hand rule, through the angle in radians.
 */
Vec3 Cg_TurnVector(const Vec3 v, const Vec3 axis, float radians);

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
 * @brief The windsock that stands at an aerodrome's edge, a `misc_windsock`: FlightGear's airport
 * windsock, as quetoo-data's `scripts/aces/windsock.py` converts it into models/mapobjects/windsock/.
 * Its parts are in its own coordinates: the origin is the foot of its pole, on the ground, z is up,
 * and its sock streams along x, straight out. The frame that holds the sock's mouth turns about the
 * pole to stream it downwind. The sock is six segments, from the mouth, which the frame holds open, to
 * the tail; each of the five joints between them bends down, about a hinge at the top of the ring the
 * two segments share, as the air in the sock fails to hold it up, and turns a little to either side as
 * the tail flutters.
 */
#define CG_WINDSOCK_SEGMENTS 6
#define CG_WINDSOCK_JOINTS (CG_WINDSOCK_SEGMENTS - 1)

/**
 * @brief The joints' hinges, x along the sock and z up, in metres, as the script prints them.
 */
#define CG_WINDSOCK_HINGES { \
  { 1.1620f, 6.0949f }, \
  { 1.6910f, 6.0392f }, \
  { 2.2190f, 5.9863f }, \
  { 2.7480f, 5.9355f }, \
  { 3.2760f, 5.8824f }, \
}

/**
 * @brief The height, in metres above the foot of its pole, of the sock's axis, where it feels the wind;
 * and the sock's tail, in metres along it.
 */
#define CG_WINDSOCK_HEIGHT 5.72f
#define CG_WINDSOCK_TAIL 4.f

/**
 * @brief The speed of the wind, in metres per second, in which the sock stands straight out: 15 knots.
 */
#define CG_WINDSOCK_FULL 7.7f

/**
 * @brief A windsock as it is drawn: which way it points, and how it hangs. It is moved through the
 * wind by `Cg_WindsockUpdate`, as fabric is, not as a needle: it swings round to the wind and a
 * little past it, fills as the air in it rises, and empties and falls more slowly as it drops.
 */
typedef struct {

  /**
   * @brief The yaw, in degrees, that the frame points and the sock streams, which is downwind; and
   * how fast it turns, in degrees per second.
   */
  float yaw, yawSpeed;

  /**
   * @brief The speed, in metres per second, of the air that the sock is filled with: the wind's, as
   * the sock fills and empties.
   */
  float fill;

  /**
   * @brief How far each joint bends down, in degrees, and how fast, in degrees per second.
   */
  float droop[CG_WINDSOCK_JOINTS], droopSpeed[CG_WINDSOCK_JOINTS];

  /**
   * @brief The phase of the tail's flutter, in radians, which runs faster in a stronger wind; and the
   * sock's own offset to it, so that two socks do not flutter together.
   */
  float flutter, phase;
} CGameWindsock;

/**
 * @return The degrees that the joint, from 0 at the mouth to CG_WINDSOCK_JOINTS - 1 at the tail, bends
 * down in a steady wind of the speed, in metres per second. In calm air every joint hangs limp, and the
 * sock hangs nearly straight down from its frame; as the wind rises the joints fill one after another,
 * each straight at its own speed, 5 knots for the first to 15 knots, CG_WINDSOCK_FULL, for the last.
 */
float Cg_WindsockDroop(int32_t joint, float speed);

/**
 * @brief Poses the sock as it hangs in a steady wind: its velocity, in metres per second, at the sock.
 * In calm air it points the yaw it is given, as a calm leaves it.
 * @param phase The sock's own, in radians, so that two socks do not flutter together.
 */
void Cg_WindsockInit(CGameWindsock *sock, const Vec3 wind, float yaw, float phase);

/**
 * @brief Moves the sock through `seconds` of the wind, its velocity, in metres per second, at the
 * sock: the wind turns it, as a weathervane, by the pressure of the air, so that a breeze turns it
 * slowly and a gale smartly, and the frame's swivel damps it; the air fills it and its joints rise,
 * each eased, and fall back as the air goes. In calm air nothing moves it.
 */
void Cg_WindsockUpdate(CGameWindsock *sock, const Vec3 wind, float seconds);

/**
 * @brief Where a segment of the sock is, from 0 at the mouth to CG_WINDSOCK_SEGMENTS - 1 at the tail,
 * in the coordinates of a frame that points along x: its model's axes as its joints turn them, and
 * where its model's origin goes, which `Cg_PartPlace` places, with the frame's axes, in the world.
 * The mouth's is the frame's own.
 */
void Cg_WindsockFrame(const CGameWindsock *sock, int32_t segment, Vec3 axes[3], Vec3 *translation);
