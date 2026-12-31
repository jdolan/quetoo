/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or(at your option) any later version.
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

/**
 * @file
 * @brief The ground vehicles, trains and vessels of a level: each a type, `models/vehicles/<name>/vehicle.json`,
 * which the `vehicle` key of a `func_vehicle`, a `func_train` or a `func_vessel` names.
 */

/**
 * @brief The most types that a level loads.
 */
#define PM_MAX_VEHICLE_TYPES 32

/**
 * @brief The most vehicles, cars and vessels that a level stands, which the game's table of them and the client game's markers hold.
 */
#define PM_MAX_VEHICLES 128

/**
 * @brief The most bodies, apart from its team's, that a type may come in.
 */
#define PM_MAX_VEHICLE_VARIANTS 8

/**
 * @brief How often a driving vehicle thinks, moves and is sent to the clients, in milliseconds: a quarter of the
 * frames, each vehicle on its own, staggered by its index, so that each frame carries a quarter of them. The server's
 * frames are 25 ms, and a vehicle that moves and turns costs 22 bytes each time it is sent: 40 of them at 10 Hz, 8.8 KB/s
 * a client wherever the pilots are, where at 40 Hz they cost 35. The client game draws one smoothly between its states,
 * as `Pm_VehicleSmooth` does, so that it is drawn a little behind the server's.
 */
#define PM_VEHICLE_INTERVAL 100

/**
 * @brief How far behind the server's time a vehicle is drawn, in milliseconds: an interval, which the client holds each
 * state for before it is at the next, and a frame more, which the client's time lags the latest frame's by at the most,
 * so that the states on either side of the time drawn are always known.
 */
#define PM_VEHICLE_DELAY (PM_VEHICLE_INTERVAL + PM_VEHICLE_INTERVAL / 4)

/**
 * @brief The distance, in metres, that a vehicle's state may jump by and be drawn as moved: further than any of them
 * drives in a second, and it has been put elsewhere, which is drawn at once.
 */
#define PM_VEHICLE_SNAP 30.f

/**
 * @brief The turn, in degrees, that a vehicle's state may make and be drawn as turned: further than any comes about in an
 * interval, and it has been put to face the other way, as a train is that goes back, which is drawn at once.
 */
#define PM_VEHICLE_SNAP_YAW 90.f

/**
 * @brief What a type stands on, which is the class of entity that it may be: a road for a `func_vehicle`, a rail
 * for a `func_train` and the water for a `func_vessel`.
 */
typedef enum {
  PM_VEHICLE_ROAD,
  PM_VEHICLE_RAIL,
  PM_VEHICLE_WATER,
} PMoveVehicleKind;

/**
 * @brief Who used a type, by the bit of the team's id, the Entente's `TEAM_RED` and the Central Powers' `TEAM_BLUE`,
 * and one that no team did: a civilian's.
 */
#define PM_VEHICLE_CIVILIAN (1 << 2)

/**
 * @brief A type of vehicle, train car or vessel, as its `vehicle.json` describes it.
 */
typedef struct {
  /**
   * @brief Its directory's name, which names its model, `models/vehicles/<name>/<name>.obj`, too.
   */
  char name[MAX_QPATH];

  /**
   * @brief What it is called in the news.
   */
  char title[MAX_QPATH];

  PMoveVehicleKind kind;

  /**
   * @brief The years that it served, its first and its last, which a scenario's date is held to.
   */
  int32_t from, until;

  /**
   * @brief Who used it, by `1 << team` and `PM_VEHICLE_CIVILIAN`.
   */
  uint32_t teams;

  /**
   * @brief The damage that destroys it, and the points that destroying one of a team's scores.
   */
  int32_t health, points;

  /**
   * @brief Its box about its origin as it faces east, which shots and blasts meet it by.
   */
  Box3 bounds;

  /**
   * @brief The distance between its axles, and between its wheels, in metres: the ground it stands on is read at
   * each wheel. Zero for a vessel.
   */
  float wheelbase, track;

  /**
   * @brief Its length, bumper to bumper, in metres, which sets the gap to the one before it in a convoy.
   */
  float length;

  /**
   * @brief How fast it drives on its way, in metres a second.
   */
  float speed;

  /**
   * @brief How it handles, in metres and seconds, as its kind does unless the file says: the radius that it rounds a
   * corner by, the gap that it leaves between its bumper and the one before it in a convoy, and how fast it speeds up
   * and slows down. A lorry rounds a corner in five metres, a train in eighty, and a barge in forty; a lorry
   * leaves three metres, a car of a train under one and a barge under tow six.
   */
  float radius, gap, accel, brake;

  /**
   * @brief How many bodies it comes in besides its team's, `variant1.skin` to `variant<n>.skin`: a hue of its paint, which
   * the client draws each vehicle in by its entity's number, in place of its team's or the civilian's, so that a train's cars
   * are not all of a colour. None for most.
   */
  int32_t variants;

  /**
   * @brief The sound that it makes as it runs, a loop that is played at one pitch whatever its speed: a path under `sounds/`,
   * without its extension, e.g. `vehicles/lorry`. Empty for one that has no engine, as a horse wagon, or a car of a train.
   */
  char sound[MAX_QPATH];
} PMoveVehicle;

/**
 * @brief How far, in metres, a vehicle of the type is heard from, as its kind's engine carries: a lorry's idle a few hundred
 * metres, a locomotive's chuffs and a ship's engine, which are louder, more.
 */
float Pm_VehicleSoundRange(const PMoveVehicle *v);

/**
 * @brief How loud the sound of a vehicle of the type is at a distance, from 0 to 1: the kind's own level at its side, and as
 * the square of what is left of its range with each metre, so that it dies away quickly, to nothing at the range, and past it.
 * The sound stage's own attenuation, which is linear to its far distance, is applied to it.
 * @param distance The distance from the vehicle, in metres.
 */
float Pm_VehicleSoundGain(const PMoveVehicle *v, float distance);

/**
 * @brief Loads the type of that name, once a level: the files' `models/vehicles/<name>/vehicle.json`.
 * @return The type, or `NULL`, which `files->Warn` has told of.
 */
const PMoveVehicle *Pm_LoadVehicle(const char *name, const PMoveFiles *files);

/**
 * @brief Forgets the loaded types, as a level's are not the next's.
 */
void Pm_ClearVehicles(void);

/**
 * @return True if the team, a `TEAM_*` or `TEAM_NONE` for none, used the type.
 */
bool Pm_VehicleServes(const PMoveVehicle *v, int32_t team);

/**
 * @return The path of the type's model.
 */
const char *Pm_VehicleModel(const PMoveVehicle *v);

/**
 * @brief Whether the type has the skin that a vehicle of it may wear: those of the teams that used it, `team1.skin` for the
 * Entente's and `team2.skin` for the Central Powers', and a wreck's, `wreck.skin`, which every type has. The civilian's is
 * the model as it stands, and has none.
 * @param skin 1 for the Entente's, 2 for the Central Powers' and 3 for the wreck's, as the game tells an entity.
 */
bool Pm_VehicleHasSkin(const PMoveVehicle *v, int32_t skin);

/**
 * @brief What the client game keeps of a vehicle that it draws smoothly, by its entity's number: the last states that
 * the game sent it, oldest first, each with the time of the server's frame that it came in.
 */
#define PM_VEHICLE_HISTORY 4

typedef struct {
  struct {
    Vec3 origin, angles;
    uint32_t stamp;
  } states[PM_VEHICLE_HISTORY];
  int32_t count;
} PMoveVehicleSmooth;

/**
 * @brief Where a vehicle is drawn, and how it is turned: on the line through the states that the game has sent it, each at
 * the time of the frame it came in, a `PM_VEHICLE_DELAY` before now, the angles the short way round. The states come every
 * `PM_VEHICLE_INTERVAL`, and the engine's own interpolation, which is between two frames only, would hold the vehicle
 * for three and jump it on the fourth. A new state is one that differs from the newest. One that jumps by more than
 * `PM_VEHICLE_SNAP`, or turns by more than `PM_VEHICLE_SNAP_YAW`, or the first, or one of an entity that is not the one drawn before, or has been out of the frame and
 * is come back, which `fresh` says, is taken as it stands, so that a demo that seeks does not smear a vehicle across the
 * map.
 * @param s The vehicle's own state, which holds nothing until it is first called.
 * @param origin The origin that the last frame gave the entity.
 * @param angles The angles that the last frame gave it.
 * @param stamp The time of that frame, the server's, in milliseconds: the states of a vehicle are one interval apart to
 * the millisecond, however they came by the network, and the line through them is as even.
 * @param now The time that it is drawn at, in milliseconds: the client's, which runs smoothly between the frames'.
 * @param fresh True if it is a new entity, or has not been drawn for a while.
 * @param drawOrigin Receives where it is drawn.
 * @param drawAngles Receives how it is turned.
 */
void Pm_VehicleSmooth(PMoveVehicleSmooth *s, Vec3 origin, Vec3 angles, uint32_t stamp, uint32_t now, bool fresh,
                      Vec3 *drawOrigin, Vec3 *drawAngles);

/**
 * @brief How near, in metres, one car of a train stands to the next for them to be one train, and one vehicle of a convoy to
 * the next for them to be one convoy: a coupling's gap and a car's length are 8 metres at the most, a lorry's and its gap 10,
 * and a convoy that is held at a junction stretches to the half of this. Cars that are cut off from their train and stand
 * where they were left are a train of their own once they are this far from the rest.
 */
#define PM_VEHICLE_TRAIN_REACH 30.f
#define PM_VEHICLE_CONVOY_REACH 50.f

/**
 * @brief Groups vehicles that stand together: those of one `kind`, which an entity's `model1` says, and one team, whose
 * vehicles are no more than `reach` apart, or are joined by others that are, as a train's cars are and a convoy's lorries.
 * It is what a marker is for: one for a train, and not for each car.
 * @param origins Where the vehicles are.
 * @param keys What they are: a kind and a team, as one number, which only equals are grouped by.
 * @param count The number of vehicles.
 * @param reach The most that two of a group may be apart, in metres, that are next to each other in it.
 * @param groups Receives each vehicle's group: the index of the first of its group, so that `groups[i] == i` for a
 * group's first and only that one.
 * @return The number of groups.
 */
int32_t Pm_VehicleGroups(const Vec3 *origins, const int32_t *keys, int32_t count, float reach, int32_t *groups);
