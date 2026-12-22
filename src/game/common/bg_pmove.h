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
#include "collision/cm_types.h"

/**
 * @brief Acceleration constants.
 */
#define PM_ACCEL_AIR            2.f
#define PM_ACCEL_AIR_MOD_DUCKED 0.125f
#define PM_ACCEL_GROUND         10.f
#define PM_ACCEL_GROUND_SLICK   4.375f
#define PM_ACCEL_LADDER         16.f
#define PM_ACCEL_SPECTATOR      2.5f
#define PM_ACCEL_WATER          3.f

/**
 * @brief Bounce constant when clipping against solids.
 */
#define PM_CLIP_BOUNCE 1.0125f

/**
 * @brief Friction constants.
 */
#define PM_FRICT_AIR          0.125f
#define PM_FRICT_GROUND       6.f
#define PM_FRICT_GROUND_SLICK 2.f
#define PM_FRICT_LADDER       5.f
#define PM_FRICT_SPECTATOR    2.5f
#define PM_FRICT_WATER        2.f

/**
 * @brief Water gravity constant.
 */
#define PM_GRAVITY_WATER 0.33f

/**
 * @brief Distances traced when seeking ground.
 */
#define PM_GROUND_DIST        1.f
#define PM_GROUND_DIST_TRICK 16.f

/**
 * @brief Speed constants; intended velocities are clipped to these.
 */
#define PM_SPEED_AIR         350.f
#define PM_SPEED_CURRENT     100.f
#define PM_SPEED_DUCK_STAND  200.f
#define PM_SPEED_DUCKED      140.f
#define PM_SPEED_FALL       -700.f
#define PM_SPEED_FALL_FAR   -900.f
#define PM_SPEED_JUMP        270.f
#define PM_SPEED_LADDER      125.f
#define PM_SPEED_LAND       -280.f
#define PM_SPEED_RUN         300.f
#define PM_SPEED_SPECTATOR   500.f
#define PM_SPEED_STOP        100.f
#define PM_SPEED_UP          0.1f
#define PM_SPEED_TRICK_JUMP  0.f
#define PM_SPEED_WATER       140.f
#define PM_SPEED_WATER_JUMP  420.f
#define PM_SPEED_WATER_SINK -16.f
#define PM_SPEED_STEP        150.f
#define PM_SPEED_HOOK_PULL   800.f

/**
 * @brief The walk modifier slows all user-controlled speeds.
 */
#define PM_SPEED_MOD_WALK 0.66f

/**
 * @brief Water reduces jumping ability.
 */
#define PM_SPEED_JUMP_MOD_WATER 0.66f

/**
 * @brief The vertical distance afforded in step climbing.
 */
#define PM_STEP_HEIGHT 16.f

/**
 * @brief The smallest step that will be interpolated by the client.
 */
#define PM_STEP_HEIGHT_MIN 4.f

/**
 * @brief The minimum Z plane normal component required for standing.
 */
#define PM_STEP_NORMAL 0.7f

/**
 * @brief Velocity is cleared when less than this.
 */
#define PM_STOP_EPSILON 0.1f

/**
 * @brief Valid player positions are snapped a small distance away from planes.
 */
#define PM_SNAP_DISTANCE PM_GROUND_DIST

/**
 * @brief The default player bounding boxes: what `PMoveParams.bounds`,
 * `.boundsDucked` and `.boundsDead` default to, and what code with no
 * parameters to hand may use. `Pm_Bounds` gives the live box for a set of
 * parameters; the dead box is read straight from them, by `Pm_Init`.
 */
extern const Box3 PM_BOUNDS, PM_CROUCHED_BOUNDS, PM_DEAD_BOUNDS;

/**
 * @brief Resolves the player bounding box for the given movement parameters.
 */
Box3 Pm_Bounds(const PMoveParams *params, bool ducked);

/**
 * @brief Button hits. Attack and the scores are every game's, and the others each game's own: walk
 * and the grapple's hook are Quetoo's movement's, and a game that moves otherwise gives their bits
 * a meaning of its own, as aces does its bombs and flares.
 */
#define BUTTON_ATTACK (1 << 0)
#define BUTTON_WALK   (1 << 1)
#define BUTTON_HOOK   (1 << 2)
#define BUTTON_SCORE  (1 << 3)

/**
 * @brief Game-specific flags for `PMoveState`.flags`.
 */
#define PMF_DUCKED           (PMF_GAME << 0) // player is ducked
#define PMF_JUMPED           (PMF_GAME << 1) // player jumped
#define PMF_JUMP_HELD        (PMF_GAME << 2) // player's jump key is down
#define PMF_ON_GROUND        (PMF_GAME << 3) // player is on ground
#define PMF_ON_LADDER        (PMF_GAME << 4) // player is on ladder
#define PMF_UNDER_WATER      (PMF_GAME << 5) // player is under water
#define PMF_TIME_PUSHED      (PMF_GAME << 6) // time before can seek ground
#define PMF_TIME_TRICK_JUMP  (PMF_GAME << 7) // time eligible for trick jump
#define PMF_TIME_WATER_JUMP  (PMF_GAME << 8) // time before control
#define PMF_TIME_LAND        (PMF_GAME << 9) // time before jump eligible
#define PMF_TIME_TELEPORT    (PMF_GAME << 10) // time frozen in place
#define PMF_GIBLET           (PMF_GAME << 11) // player is a giblet
#define PMF_HOOK_RELEASED    (PMF_GAME << 12) // player's hook key was released
#define PMF_TIME_TRICK_START (PMF_GAME << 13) // time until we can initiate a trick jump
#define PMF_DEATH_CAM        (PMF_GAME << 14) // view is detached, watching the corpse

/**
 * @brief The mask of `PMoveState`.flags` affecting `PMoveState`.time`.
 */
#define PMF_TIME_MASK ( \
  PMF_TIME_PUSHED | \
  PMF_TIME_TRICK_JUMP | \
  PMF_TIME_WATER_JUMP | \
  PMF_TIME_LAND | \
  PMF_TIME_TELEPORT | \
  PMF_TIME_TRICK_START \
)

/**
 * @brief The time in milliseconds for which a `trigger_push` sets `PMF_TIME_PUSHED` on a player
 * that it throws.
 */
#define PM_PUSH_MILLIS 240

/**
 * @brief The maximum number of entities any single player movement can impact.
 */
#define PM_MAX_TOUCHS 32

/**
 * @brief The player movement structure provides context management between the
 * game modules and the player movement code.
 */
typedef struct {
  PMoveCmd cmd; // movement command (in)

  PMoveState s; // movement state (in / out)

  float hookPullSpeed; // hook pull speed (in)

  CollisionTrace touched[PM_MAX_TOUCHS]; // entities touched (out)
  int32_t numTouched;

  Vec3 angles; // clamped, and including kick and delta (out)
  Box3 bounds; // bounding box size (out)

  CollisionTrace ground; // (in / out)

  // the player's statistics, which a module's movement may read, such as an aircraft's engine,
  // or NULL (in)
  const int16_t *stats;

  int32_t waterType; // water type and level (out)
  PMoveWaterLevel waterLevel;

  float step; // traversed step height (out)

  // contents checks with the world
  int32_t (*PointContents)(const Vec3 point);
  int32_t (*BoxContents)(const Box3 box);

  // collision with the world and solid entities
  CollisionTrace (*Trace)(const Vec3 start, const Vec3 end, const Box3 bounds);

  // print debug messages for development
  DebugFlags (*DebugMask)(void);
  void (*Debug)(const DebugFlags debug, const char *func, const char *fmt, ...);
  DebugFlags debugMask;
} PMove;

/**
 * @brief The movements `Pm_Move` can run, selected per-player through
 * `PMoveParams.movement`, which carries one of these as a byte.
 * @details One of these owns everything about how a player moves once the move
 * is initialized: the ground, water and duck checks, the slide and the step, and
 * the parameters it moves by. Each lives in its own `bg_pmove_*.c` and is
 * finished rather than maintained, so that a movement a record was set under
 * cannot drift. This changes how a player moves, not how the world behaves.
 *
 * These values are networked. The list is append-only: an id names a movement
 * forever, and reordering it would silently put every client on a different
 * one. It is the name `g_movement`, the worldspawn `movement` key and the menu
 * all use. Every movement is in this tree and available to every module, so
 * there is no module-defined range: unlike `CS_GAME` or `EF_GAME`, which the
 * engine forwards without interpreting, an id has to resolve to code that
 * both the game and the client game hold.
 */
typedef enum {
  PM_MOVEMENT_QUETOO,
  PM_MOVEMENT_RACE,
  PM_MOVEMENT_QUAKE,
  PM_MOVEMENT_QUAKE2,
  PM_MOVEMENT_QUAKE3,
} PMovement;

/**
 * @brief One movement: the name it answers to, and the parameters that define
 * it.
 */
typedef struct {
  /**
   * @brief The name used by `g_movement`, the worldspawn `movement` key and the
   * menu. Never "default", which those reserve to mean "whatever the level
   * asks for".
   */
  const char *name;

  /**
   * @brief What the menu shows, which may say more than the key does.
   */
  const char *label;

  /**
   * @brief The parameters this movement is defined by, or `NULL` for the one
   * that follows the server's own movement cvars. A movement that let a cvar
   * move it would not be a movement anyone could set a record under.
   */
  const PMoveParams *params;

  /**
   * @brief Whether this movement implements the `PM_HOOK_*` types and honours
   * `hookLength`, so that the grapple has something to swing on. A movement
   * ported from another game does not, and the hook feature stays out of it.
   */
  bool hook;
} PMovementInfo;

/**
 * @brief Resolves a movement by id.
 * @return `NULL` if `movement` names none.
 */
const PMovementInfo *Pm_Movement(PMovement movement);

/**
 * @brief The number of movements, for offering them all.
 */
size_t Pm_MovementCount(void);

/**
 * @brief Resolves a movement by name.
 * @return False if nothing answers to `name`, leaving `movement` alone.
 */
bool Pm_MovementByName(const char *name, PMovement *movement);

/**
 * @brief Performs one discrete movement of the player through the world.
 * @details Initializes the move, clamps the angles, handles the frozen,
 * spectator and dead cases, and hands the rest to the kernel that
 * `PMoveParams.kernel` names. The parameters travel with the player, so the
 * server and the client run the same kernel over the same numbers.
 */
void Pm_Move(PMove *move);
