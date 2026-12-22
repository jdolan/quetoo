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
 * @file
 * @brief The turf, and how an aircraft rides over it. The world's ground is too coarse to hold the
 * bumps of a grass field, so the turf has bumps of its own, the same for every client; and an
 * aircraft rolling over them rocks and bounces on its gear, a wooden airframe on bungee and tyres,
 * which springs back and rings a cycle or two before it settles. It is how an aircraft is drawn, and
 * not how it moves: the movement rolls it over the world's smooth ground, and the client game jolts
 * what it draws, our own aircraft and our view from it, and every other. It uses nothing of the
 * client game's, so that `check_aces` links it.
 */

/**
 * @return The height of the turf's bumps at the point, in metres above the world's ground or below it.
 */
float Cg_TurfHeight(float x, float y);

/**
 * @brief A damped spring that a part of an aircraft rides on, over the turf: where it is, in metres or
 * degrees from where the movement has the aircraft, and how fast it moves.
 */
typedef struct {
  float position;
  float speed;
} CGameSpring;

/**
 * @brief Moves the spring through `seconds`: it holds the aircraft where the movement has it, at its
 * natural frequency, in hertz, and its damper, at its damping, a fraction of critical, ties it to the
 * turf beneath it, which `kick` moves at, per second. A bump that the turf lifts it over kicks it, and
 * it rings back through where it moves, and settles there. It is moved by the semi-implicit Euler
 * method, which is stable in a step well short of its period.
 */
void Cg_SpringUpdate(CGameSpring *spring, float kick, float frequency, float damping, float seconds);

/**
 * @brief How an aircraft rides over the turf: the springs that its height, its pitch and its roll ride on;
 * and how the turf last lifted its wheels and skid, and where the aircraft was, so that each frame's ride
 * is sought along the way that it rolled.
 */
typedef struct {

  /**
   * @brief How far, in metres, the aircraft's middle is jolted above where it moves, and how far, in
   * degrees, its nose down and its right wing down.
   */
  CGameSpring height, pitch, roll;

  /**
   * @brief How the turf beneath its wheels and skid last lifted its middle, in metres, and pitched and
   * rolled it, in degrees.
   */
  Vec3 turf;

  /**
   * @brief Where the aircraft's middle was, and its heading, in degrees, when it last rode.
   */
  Vec3 origin;
  float yaw;
} CGameRide;

/**
 * @brief Sets the aircraft at rest, unjolted, at the origin and the heading, as it is when it first
 * comes into view, or comes into the world.
 */
void Cg_RideReset(CGameRide *ride, const PMoveAircraft *a, const Vec3 origin, float yaw);

/**
 * @return The share of the turf's bumps that jolt an aircraft rolling at its velocity: none at rest;
 * more as it rolls faster, the whole in a fast taxi; and less as its wing takes its weight off its
 * wheels, about half at its stalling speed through the air, and none at a quarter over it.
 */
float Cg_RideShare(const PMoveAircraft *a, const Vec3 velocity);

/**
 * @brief Rides the aircraft through `seconds` over the turf, from where it last rode to the origin and
 * the heading, in degrees, where the movement has it now: its gear meets the turf beneath each of its
 * main wheels and its tail skid along the way, and the bumps jolt their springs as it rolls at its
 * velocity, by `contact`, from 0 with its wheels clear of the ground to 1 on it. Clear of the ground,
 * the springs settle back to where it moves.
 */
void Cg_RideUpdate(CGameRide *ride, const PMoveAircraft *a, const Vec3 origin, float yaw, const Vec3 velocity, float contact, float seconds);
