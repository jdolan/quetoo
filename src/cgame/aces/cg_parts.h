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
#define CG_MAX_PARTS 16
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
 * @brief A part of an aircraft that turns, as its `parts.cfg` describes it: a control surface, drawn
 * as an entity of its own, turned about its hinge by a degree of travel that its deflection gives.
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
   * @brief What turns the part.
   */
  CGameDeflection driver;

  /**
   * @brief A point on the part's hinge line, and the line's direction, a unit vector, in the
   * airframe's coordinates: x toward the nose, y toward the left wing and z up.
   */
  Vec3 pivot, axis;

  /**
   * @brief The part's travel: the degrees, about the axis and by the right-hand rule, that each
   * deflection turns it, piecewise linear between the entries and held beyond them.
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
 * name its `part`, optionally its `model`, its `driver` (elevator, aileron or rudder), its `pivot`
 * and `axis`, its `table` of deflections and degrees, optionally the `parent` part, which must be
 * one given before it, and optionally whether it is `fixed`, 0 or 1.
 * @param error Receives the reason, and where, if the text is not valid.
 * @return True if the text was parsed in full.
 */
bool Cg_ParseParts(const char *text, CGameParts *parts, char *error, size_t size);

/**
 * @return The degrees the part turns by at the deflection.
 */
float Cg_PartDegrees(const CGamePart *part, float deflection);

/**
 * @brief Poses a part: where an entity must be, and at what angles, to draw the part's model, which
 * is in the airframe's coordinates, as it is turned by the deflections, in an aircraft at the
 * origin and the angles. The part is turned about its own pivot, and then by each part it is
 * nested in about that part's.
 * @param deflections The deflection of each driver, from -1 to 1.
 * @param partOrigin Receives the entity's origin.
 * @param partAngles Receives the entity's angles.
 */
void Cg_PartPose(const CGameParts *parts, int32_t index, const float deflections[CG_NUM_DEFLECTIONS],
                 const Vec3 origin, const Vec3 angles, Vec3 *partOrigin, Vec3 *partAngles);

/**
 * @return The deflection of a surface, as it is drawn, that has been drawn at `current` and is
 * flown at `target`, after `seconds`: the surface does not jump to a deflection that arrives in
 * 25 ms steps, or leap from one stop to the other, as a stick that is worked does not.
 */
float Cg_SmoothDeflection(float current, float target, float seconds);
