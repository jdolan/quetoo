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

#include "shared/shared.h"

/**
 * @file
 * @brief The windsock's physics: how it swings to the wind, fills and droops, and flutters. It uses
 * nothing of the client game's, so that `check_aces` links it.
 */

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
