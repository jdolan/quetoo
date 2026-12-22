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

#include "cg_aces_turf.h"

/**
 * @brief The bumps in the turf: the height, in metres, of its tallest tussock, where the field is
 * roughest; the sizes, in metres, of the lattices of the long rolls across a field and of the swells
 * across a few metres, and their heights, from the lowest to the highest, as shares of a tussock's;
 * the size, in metres, of the cells that each hold a tussock or a dip, or none, the share of them that
 * hold one, the least and the most of their radii, in metres, and a dip's depth as a share of a
 * tussock's height; and the size, in metres, of the patches over which a field is rougher or
 * smoother, and the share of its bumps that the smoothest keeps.
 */
#define CG_TURF_HEIGHT .06f
#define CG_TURF_ROLLING 11.f
#define CG_TURF_SWELL 4.f
#define CG_TURF_ROLLINGS 1.5f
#define CG_TURF_SWELLS .5f
#define CG_TURF_TUSSOCK 3.f
#define CG_TURF_TUSSOCKS .4f
#define CG_TURF_TUSSOCK_MIN .4f
#define CG_TURF_TUSSOCK_MAX .8f
#define CG_TURF_DIP .6f
#define CG_TURF_PATCH 25.f
#define CG_TURF_SMOOTH .25f

/**
 * @brief The natural frequencies, in hertz, at which a fighter bounces on its gear, pitches on its
 * wheels and its tail skid, and rocks from wheel to wheel; and the damping of each, a fraction of
 * critical, so light that a jolt rings for a cycle or two and settles within a second or two, as a
 * wooden airframe on bungee and tyres does. Raise the damping for a stiffer ride that settles sooner,
 * and lower it for one that rings on.
 */
#define CG_RIDE_HEIGHT_FREQUENCY 1.8f
#define CG_RIDE_PITCH_FREQUENCY 1.5f
#define CG_RIDE_ROLL_FREQUENCY 2.f
#define CG_RIDE_DAMPING .18f

/**
 * @brief How hard the turf's bumps kick the springs, as a multiple of what their damping alone would
 * pass of the rate at which the turf lifts the wheels and the skid: the tyres and the airframe's wood
 * pass a bump's jolt more sharply than the bungee. Raise it for a rougher ride, and lower it for a
 * gentler one: every jolt grows and shrinks with it.
 */
#define CG_RIDE_KICK 4.5f

/**
 * @brief The mass, in kilograms, of the fighter whose gear rings at those frequencies. A heavier aircraft
 * rides more slowly, by the fourth root of its mass to that, as far as CG_RIDE_SLOWEST of them, and a
 * lighter one a little more quickly, to CG_RIDE_QUICKEST.
 */
#define CG_RIDE_MASS 700.f
#define CG_RIDE_SLOWEST .6f
#define CG_RIDE_QUICKEST 1.15f

/**
 * @brief The ground speed, in metres per second, at which an aircraft's wheels meet the whole of the
 * turf's bumps: at a walk they hardly stir it. And the share of its stalling speed, through the air, at
 * which its wing has taken its weight off its wheels, and the bumps no longer jolt it.
 */
#define CG_RIDE_SPEED 8.f
#define CG_RIDE_LIFT 1.25f

/**
 * @brief The longest step, in seconds, that the springs are moved by, along the way that the aircraft
 * rolled through the frame; and the most of a frame that they are moved through, after a hitch.
 */
#define CG_RIDE_STEP (1.f / 240.f)
#define CG_RIDE_MAX_TIME .1f

/**
 * @return The smooth step of `t` from 0 to 1, level at both ends.
 */
static float Cg_TurfSmooth(float t) {
  t = Clampf01(t);
  return t * t * (3.f - 2.f * t);
}

/**
 * @return The value, from 0 to 1, of a corner of a lattice of the turf, hashed from the corner and
 * the lattice's seed in integers alone, so that every client finds the same.
 */
static float Cg_TurfCorner(int32_t x, int32_t y, uint32_t seed) {

  uint32_t hash = ((uint32_t) x * 0x8da6b343u) ^ ((uint32_t) y * 0xd8163841u) ^ (seed * 0xcb1ab31fu);
  hash ^= hash >> 13;
  hash *= 0x5bd1e995u;
  hash ^= hash >> 15;

  return (hash & 0xffffu) / 65535.f;
}

/**
 * @return The turf's noise, from -.5 to .5, at the point: the values of the corners of the lattice of
 * the size, in metres, about it, blended smoothly between them.
 */
static float Cg_TurfNoise(float x, float y, float size, uint32_t seed) {

  const float u = x / size, v = y / size;
  const float floorU = floorf(u), floorV = floorf(v);
  const int32_t i = (int32_t) floorU, j = (int32_t) floorV;

  const float s = Cg_TurfSmooth(u - floorU), t = Cg_TurfSmooth(v - floorV);

  return Mixf(Mixf(Cg_TurfCorner(i, j, seed), Cg_TurfCorner(i + 1, j, seed), s),
              Mixf(Cg_TurfCorner(i, j + 1, seed), Cg_TurfCorner(i + 1, j + 1, seed), s), t) - .5f;
}

/**
 * @return The noise, from -.5 to .5, gathered into lumps: what is near the middle is flattened, and
 * what is far from it kept, so that the turf is mostly level, with bumps standing out of it here and
 * there.
 */
static float Cg_TurfLump(float noise) {
  return 2.f * noise * fabsf(noise);
}

/**
 * @return The height, from -CG_TURF_DIP to 1, of the tussock or the dip at the point, if there is one
 * there: some of the cells of a lattice of CG_TURF_TUSSOCK metres hold one, a round hump or hollow of its
 * own breadth, at its own place within the cell, wholly within it.
 */
static float Cg_TurfTussock(float x, float y) {

  const float u = x / CG_TURF_TUSSOCK, v = y / CG_TURF_TUSSOCK;
  const float floorU = floorf(u), floorV = floorf(v);
  const int32_t i = (int32_t) floorU, j = (int32_t) floorV;

  if (Cg_TurfCorner(i, j, 5) > CG_TURF_TUSSOCKS) {
    return 0.f;
  }

  const float radius = Mixf(CG_TURF_TUSSOCK_MIN, CG_TURF_TUSSOCK_MAX, Cg_TurfCorner(i, j, 6)) / CG_TURF_TUSSOCK;
  const float cu = Mixf(radius, 1.f - radius, Cg_TurfCorner(i, j, 7));
  const float cv = Mixf(radius, 1.f - radius, Cg_TurfCorner(i, j, 8));

  const float du = u - floorU - cu, dv = v - floorV - cv;
  const float closeness = 1.f - (du * du + dv * dv) / (radius * radius);
  if (closeness <= 0.f) {
    return 0.f;
  }

  return Mixf(-CG_TURF_DIP, 1.f, Cg_TurfCorner(i, j, 9)) * closeness * closeness;
}

/**
 * @see cg_aces_turf.h
 * @details Long rolls across a field, and swells across a few metres, and tussocks and dips scattered
 * over them, in patches that are rougher and smoother. Their lattices are turned from the world's axes,
 * and from each other, so that a run along an axis does not meet their corners in step: they are
 * noise, without a rhythm, so that the turf reads as grass and not as a washboard.
 */
float Cg_TurfHeight(float x, float y) {

  const float rolling = Cg_TurfNoise((4.f * x + 3.f * y) / 5.f, (4.f * y - 3.f * x) / 5.f, CG_TURF_ROLLING, 4);
  const float swell = Cg_TurfLump(Cg_TurfNoise((12.f * x - 5.f * y) / 13.f, (5.f * x + 12.f * y) / 13.f, CG_TURF_SWELL, 1));
  const float tussock = Cg_TurfTussock(.8f * x + .6f * y, .8f * y - .6f * x);
  const float patch = Mixf(CG_TURF_SMOOTH, 1.f, Cg_TurfSmooth(Cg_TurfNoise(x, y, CG_TURF_PATCH, 3) + .5f));

  return CG_TURF_HEIGHT * patch * (CG_TURF_ROLLINGS * rolling + CG_TURF_SWELLS * swell + tussock);
}

/**
 * @see cg_aces_turf.h
 */
void Cg_SpringUpdate(CGameSpring *spring, float kick, float frequency, float damping, float seconds) {

  const float omega = 2.f * (float) M_PI * frequency;

  spring->speed += seconds * (2.f * damping * omega * (kick - spring->speed) - omega * omega * spring->position);
  spring->position += seconds * spring->speed;
}

/**
 * @return Where the turf beneath the aircraft's main wheels and its tail skid lifts them, at the origin
 * and the heading, in degrees: the height of the plane through the three at the aircraft's middle, in
 * metres, and the degrees by which it pitches the aircraft's nose down and rolls its right wing down.
 */
static Vec3 Cg_RideTurf(const PMoveAircraft *a, const Vec3 origin, float yaw) {

  float sy, cy;
  SinCosf(Radians(yaw), &sy, &cy);

  const float half = .5f * a->track;

  const float left = Cg_TurfHeight(origin.x + cy * a->wheels.x - sy * half, origin.y + sy * a->wheels.x + cy * half);
  const float right = Cg_TurfHeight(origin.x + cy * a->wheels.x + sy * half, origin.y + sy * a->wheels.x - cy * half);
  const float skid = Cg_TurfHeight(origin.x + cy * a->skid.x, origin.y + sy * a->skid.x);

  const float wheels = .5f * (left + right);
  const float base = Maxf(a->wheels.x - a->skid.x, 1.f);

  return MakeVec3(wheels + (skid - wheels) * a->wheels.x / base,
                  -Degrees(atan2f(wheels - skid, base)),
                  Degrees(atan2f(left - right, Maxf(a->track, .5f))));
}

/**
 * @see cg_aces_turf.h
 */
void Cg_RideReset(CGameRide *ride, const PMoveAircraft *a, const Vec3 origin, float yaw) {

  *ride = (CGameRide) {
    .turf = Cg_RideTurf(a, origin, yaw),
    .origin = origin,
    .yaw = yaw,
  };
}

/**
 * @see cg_aces_turf.h
 */
float Cg_RideShare(const PMoveAircraft *a, const Vec3 velocity) {

  const Vec2 ground = MakeVec2(velocity.x, velocity.y);

  // the air over its wing is its velocity less the level's mean wind, at about the height of its wing
  const PMoveWind *wind = Pm_GetWind();
  Vec2 air = ground;
  if (wind->speed > 0.f) {
    float sy, cy;
    SinCosf(Radians(wind->angle), &sy, &cy);

    const float mean = wind->speed * Pm_WindProfile(-a->wheels.z);
    air = MakeVec2(ground.x - mean * cy, ground.y - mean * sy);
  }

  const float rolling = Cg_TurfSmooth(Vec2_Length(ground) / CG_RIDE_SPEED);

  const float stall = CG_RIDE_LIFT * a->stallSpeed;
  const float lift = Clampf01(Vec2_LengthSquared(air) / (stall * stall));

  return rolling * (1.f - lift * lift);
}

/**
 * @see cg_aces_turf.h
 */
void Cg_RideUpdate(CGameRide *ride, const PMoveAircraft *a, const Vec3 origin, float yaw, const Vec3 velocity, float contact, float seconds) {

  seconds = Minf(seconds, CG_RIDE_MAX_TIME);
  if (seconds <= 0.f) {
    return;
  }

  const float share = Clampf01(contact) * Cg_RideShare(a, velocity);

  const float pace = Clampf(powf(CG_RIDE_MASS / Maxf(a->mass, 1.f), .25f), CG_RIDE_SLOWEST, CG_RIDE_QUICKEST);
  const float turn = ClampEuler(yaw - ride->yaw + 180.f) - 180.f;

  const int32_t steps = (int32_t) ceilf(seconds / CG_RIDE_STEP);
  const float dt = seconds / steps;

  for (int32_t step = 1; step <= steps; step++) {
    const float t = (float) step / steps;

    // the turf lifts its wheels and skid as fast as they roll over its bumps, and kicks its springs as
    // far as they bear on it; clear of the ground, it does not, and they settle where it moves
    Vec3 kicks = Vec3_Zero();
    if (share > 0.f) {
      const Vec3 turf = Cg_RideTurf(a, Vec3_Mix(ride->origin, origin, t), ride->yaw + t * turn);
      kicks = Vec3_Scale(Vec3_Subtract(turf, ride->turf), CG_RIDE_KICK * share / dt);
      ride->turf = turf;
    }

    Cg_SpringUpdate(&ride->height, kicks.x, pace * CG_RIDE_HEIGHT_FREQUENCY, CG_RIDE_DAMPING, dt);
    Cg_SpringUpdate(&ride->pitch, kicks.y, pace * CG_RIDE_PITCH_FREQUENCY, CG_RIDE_DAMPING, dt);
    Cg_SpringUpdate(&ride->roll, kicks.z, pace * CG_RIDE_ROLL_FREQUENCY, CG_RIDE_DAMPING, dt);
  }

  if (share <= 0.f) {
    ride->turf = Cg_RideTurf(a, origin, yaw);
  }

  ride->origin = origin;
  ride->yaw = yaw;
}
