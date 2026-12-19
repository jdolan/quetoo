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
 * @brief The flight model's server half: what the game alone works out of an aircraft's flight, and
 * the client game, which predicts and draws it, has no use for: its mass, a bot's steering and its
 * flight's formation, the laying of its guns and its gunners' aim, a killed pilot's slump, the
 * spool of its engine, and the kite balloons. Every function here is pure, without `gi`, so that the
 * tests link it.
 */

/**
 * @brief What the load weighs, in kilograms: each crewman, with his flying kit, which is an
 * estimate; a litre of fuel, as aviation petrol, which weighs 6 pounds to the US gallon; and each
 * rifle-calibre cartridge, 27.5 g, which the .303 British and the 7.92 mm Mauser both weigh to a
 * gram or two.
 */
#define PM_CREW_MASS 85.f
#define PM_FUEL_DENSITY .72f
#define PM_BULLET_MASS .0275f

/**
 * @brief How a pilot who is killed slumps on the stick of an aircraft that flies on without them.
 * The elevator goes forward, nose down, in this share of them, by an amount from the first limit to
 * the second, and back, nose up, in the rest, by a lesser amount; the ailerons and the rudder stray no
 * more than their limit. The stick then creeps toward nose down, at the rate in a second, no farther
 * than the floor, so that a wreck that climbed or glided steadily comes down. After the time limit, in
 * milliseconds, a wreck is flown no longer, and falls.
 */
#define PM_SLUMP_FORWARD .7f
#define PM_SLUMP_PUSH_MIN .15f
#define PM_SLUMP_PUSH_MAX .5f
#define PM_SLUMP_PULL_MIN .1f
#define PM_SLUMP_PULL_MAX .35f
#define PM_SLUMP_ROLL .2f
#define PM_SLUMP_YAW .2f
#define PM_SLUMP_CREEP .03f
#define PM_SLUMP_FLOOR -.6f
#define PM_SLUMP_LIMIT 90000

/**
 * @brief The distance, in metres, ahead of the aircraft along its nose at which every aircraft's
 * guns are harmonised to converge.
 */
#define PM_GUN_CONVERGENCE 100.f

/**
 * @return The aircraft's mass, in kilograms, with its crew, the fuel in litres, the bullets and the
 * bombs that it carries.
 */
float Pm_AircraftMass(const PMoveAircraft *a, float fuel, int32_t bullets, int32_t bombs);

/**
 * @brief Works the stick, as a pilot flying the aircraft in the state toward `direction` would: it
 * rolls its lift toward the side the direction lies, pulls toward it as the wings come round, short
 * of the stall, and pushes gently for a direction a little below the nose. Near the direction, it
 * holds the wings level. The rudder is left centred, and the levers to the caller. On the ground, it
 * holds the nose to the direction, as far as it lies along the ground, with the rudder, against the
 * propeller's swing, and the stick back, to fly off on its three-point attitude.
 */
void Pm_FlyToward(const PMoveAircraft *a, const PMoveState *s, const Vec3 direction, PMoveControls *controls);

/**
 * @brief As `Pm_FlyToward`, in a wind: the aerodynamics, the stall margin and the g limit read the
 * airspeed, the velocity less the wind, and on the ground the nose is held into the wind, whichever way
 * the aircraft was set down, if it blows at more than a breeze. The direction is where the nose should
 * point: for a course to be made good over the ground, see `Pm_CrabCourse`.
 */
void Pm_FlyTowardInWind(const PMoveAircraft *a, const PMoveState *s, const Vec3 direction, const Vec3 wind, PMoveControls *controls);

/**
 * @return The direction to point the nose, to make good the course over the ground, in a wind, at the
 * airspeed: the aircraft crabs, leaning into the wind's part across the course, rather than being
 * blown off it. In calm air, it is the course.
 */
Vec3 Pm_CrabCourse(const Vec3 direction, const Vec3 wind, float airspeed);

/**
 * @brief A wingman's memory of how to hold station: the throttle trim it has found, as a share of the
 * throttle, and the climb it has found that cancels the sink that Pm_FlyToward leaves, in metres per
 * second, which it learns as a pilot learns the power and the trim that match a leader.
 */
typedef struct {
  float trim;
  bool trimmed;
  float sink;
} PMoveFormation;

/**
 * @return The speed, in metres per second, at which a flight cruises, so that its slowest aircraft,
 * which tops out at `slowestTop`, keeps up at a throttle to spare, and its aircraft that stalls at the
 * highest speed, `highestStall`, keeps well clear of its stall; or zero if no such speed exists, and the
 * aircraft can not fly together.
 */
float Pm_FormationSpeed(float slowestTop, float highestStall);

/**
 * @return The unit direction `direction`, turned no more than `degrees` from the unit `heading`, so
 * that an aircraft flown toward it banks gently: a few degrees of error is a gentle turn, and the
 * aircraft's own rolling and pulling are never asked of it hard.
 */
Vec3 Pm_LimitTurn(const Vec3 heading, const Vec3 direction, float degrees);

/**
 * @return How hard to turn away from another aircraft, as a vector of at most unit length, or zero if
 * the two will pass the `keep` distance apart, in metres, within three seconds at their velocities.
 */
Vec3 Pm_Separation(const Vec3 origin, const Vec3 velocity, const Vec3 otherOrigin, const Vec3 otherVelocity, float keep);

/**
 * @brief Works out the course and throttle that hold the aircraft at a station off a leader, for
 * Pm_FlyToward to fly. It closes on the slot at a speed that grows with its distance, matching the
 * leader's velocity, and turns from the leader's heading by only a few degrees near the slot, so
 * that an aircraft that is unstable if it is pushed hard is never asked to roll hard beside another.
 * Far from the slot, it turns toward it freely. `avoid`, from Pm_Separation, pushes it clear of
 * another aircraft. It runs every `dt` seconds.
 * @details The course is over the ground, to be crabbed into the `wind` by Pm_CrabCourse; the throttle
 * holds the airspeed that makes it good, since the wind carries leader and wingman alike.
 */
void Pm_FormationCourse(const PMoveAircraft *a, const PMoveState *s, const Vec3 slot, const Vec3 slotVelocity, const Vec3 wind, const Vec3 avoid, float dt, PMoveFormation *f, Vec3 *direction, float *throttle);

/**
 * @return The rate, in metres per second, at which the aircraft climbs, flying steadily at the
 * altitude and the airspeed, its throttle at `throttle` and its engine at `condition` of its power,
 * its mixture right for the height and its radiator open: its power to spare, over its weight. Less
 * than nothing, it can not hold its height there.
 */
float Pm_ClimbRate(const PMoveAircraft *a, float altitude, float airspeed, float throttle, float condition);

/**
 * @return The throttle at which the aircraft climbs at `rate` metres per second, flying steadily at the
 * altitude and the airspeed with its engine at `condition` of its power: open, if it can climb no
 * faster, and closed, if it would climb faster even so.
 */
float Pm_ClimbThrottle(const PMoveAircraft *a, float altitude, float airspeed, float rate, float condition);

/**
 * @return The airspeed, in metres per second, at which the aircraft climbs at the altitude: its best
 * climbing speed, or a little more if that is near its stall, through the thinner air of the height,
 * where the wing is flown, and stalls, at the same pressure as below.
 */
float Pm_ClimbSpeed(const PMoveAircraft *a, float altitude);

/**
 * @return The altitude, in metres, above which the aircraft, at its climbing speed with its throttle
 * at `throttle`, climbs no faster than `climb` metres per second: a ceiling of its own, lower for a
 * heavy aircraft than for a light one.
 */
float Pm_Ceiling(const PMoveAircraft *a, float throttle, float climb);

/**
 * @return The angle of the flight path, in radians, at which the aircraft in the state climbs as a
 * pilot flies a climb, by the airspeed: at `rate` metres per second at its climbing speed, `speed`,
 * which Pm_ClimbRate and Pm_ClimbSpeed give; steeper as it flies faster, trading the speed for
 * height, and shallower as it flies slower, nosing down to win the speed back. So it never climbs
 * into a stall, however high what it climbs toward is.
 */
float Pm_ClimbLimit(const PMoveState *s, const Vec3 wind, float speed, float rate);

/**
 * @brief A pilot's memory of how to fly a climb: the angle, in radians, by which it flies the nose
 * above the flight path it wants, which the stick otherwise leaves short.
 */
typedef struct {
  float trim;
} PMoveClimb;

/**
 * @return The angle, in radians, by which the pilot flies the nose of the aircraft in the state above
 * its flight path, of what it has learned in `c`: all of it with its wings level at its climbing speed,
 * `speed`, and less of it banked, or slower, where a nose held high climbs it into a stall.
 */
float Pm_ClimbTrim(const PMoveState *s, const Vec3 wind, float speed, const PMoveClimb *c);

/**
 * @return The angle, in radians, toward which to fly the aircraft in the state, for it to climb to
 * the altitude and hold it: no steeper than Pm_ClimbLimit, levelling off as it nears it, and coming
 * down gently to one below, its flight path held there by what it learns in `c`. It runs every `dt`
 * seconds.
 */
float Pm_ClimbAngle(const PMoveState *s, const Vec3 wind, float altitude, float speed, float rate, float dt, PMoveClimb *c);

/**
 * @return The direction in which to point the guns of an aircraft at `origin`, moving at `velocity`,
 * to hit one at `target`, moving at `targetVelocity`: where the target will be when the bullets reach
 * it, leaving at their speed on top of the aircraft's own, slowed by their drag and falling as they
 * go. The target is taken to hold its velocity.
 */
Vec3 Pm_GunLead(const Vec3 origin, const Vec3 velocity, const Vec3 target, const Vec3 targetVelocity);

/**
 * @return The direction in which the aircraft's gun, of its guns, fires, at the attitude whose axes
 * are given: toward the point `PM_GUN_CONVERGENCE` ahead along its nose, where its guns converge.
 */
Vec3 Pm_GunDirection(const PMoveAircraft *a, int32_t gun, const Vec3 forward, const Vec3 right, const Vec3 up);

/**
 * @brief How far, in metres, a gunner engages an aircraft, at the most, and the least: he does not
 * open fire on one he can hardly hit, and he does not fire at one he is nearly on.
 */
#define PM_GUNNER_RANGE 400.f
#define PM_GUNNER_RANGE_MIN 20.f

/**
 * @brief How many rounds a gunner's burst may be, at the fewest and the most. The rounds in their
 * drum, the time between rounds and the time a fresh drum takes are their gun's.
 */
#define PM_GUNNER_BURST_MIN 6
#define PM_GUNNER_BURST_MAX 14

/**
 * @brief A gunner's health, which the bullets that strike him take, ten a bullet.
 */
#define PM_GUNNER_HEALTH 30.f

/**
 * @return True if the mount's gun can fire along the direction, which is in the aircraft's space,
 * and need not be a unit vector: within the mount's arcs, and so clear of its own aircraft.
 */
bool Pm_MountBears(const PMoveAircraft *a, int32_t mount, const Vec3 dir);

/**
 * @return The index of the nearest of the positions, which are in the aircraft's space, that the
 * mount's gun can bear on, beyond `PM_GUNNER_RANGE_MIN` and within `range` metres, or -1 if none.
 */
int32_t Pm_MountChoose(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count, float range);

/**
 * @return The half angle, in radians, of the cone about the aim that a gunner of the skill, from 0
 * to 1, puts his bursts in: his dispersion, from the bounce of his aircraft and the work of
 * following a target.
 */
float Pm_GunnerSpread(float skill);

/**
 * @return The time, in milliseconds, a gunner of the skill, from 0 to 1, takes to open fire on a
 * target that has come into his arcs.
 */
uint32_t Pm_GunnerReaction(float skill);

/**
 * @brief The stick as a killed pilot's slump leaves it: the levers as they held them, the elevator
 * thrown forward or back, and the ailerons and the rudder strayed, from the four `dice`, each in
 * [0, 1): which way and how far the elevator goes, and how far, and which way, each of the others.
 */
PMoveControls Pm_Slump(const PMoveControls *held, const float dice[4]);

/**
 * @brief Creeps a slumped stick toward nose down, for `dt` seconds.
 */
void Pm_SlumpCreep(PMoveControls *controls, float dt);

/**
 * @return The engine's speed, in revolutions per minute, after `dt` seconds of turning from `rpm`
 * toward the speed that Pm_EngineRpm settles it to. The engine, its propeller and a rotary's
 * spinning cylinders have their inertia, which the propeller's drag and the engine's friction turn:
 * an engine whose ignition is cut slows over seconds, a rotary the most gently, windmilling in
 * flight and running down on the ground, and catches again where it has slowed to.
 */
float Pm_EngineSpool(const PMoveAircraft *aircraft, float rpm, bool running, float output, float speed, float dt);

/**
 * @brief The half-extents of a balloon's hit box, in metres, about its origin: not the envelope's
 * length, which it swings about, but near it, and from just beneath the envelope to above it.
 */
#define PM_BALLOON_HALF_WIDTH 12.f
#define PM_BALLOON_BELOW 6.f
#define PM_BALLOON_ABOVE 5.2f

/**
 * @brief The fastest a burning balloon falls, in metres per second, and how much of gravity it falls
 * under: the envelope's gone, and a mass of burning fabric and cables drags in the air.
 */
#define PM_BALLOON_TERMINAL 24.f
#define PM_BALLOON_GRAVITY .4f

/**
 * @brief The balloon's sway at the time, in milliseconds, of a balloon whose phase is its own, so that
 * two balloons do not swing together: it heaves and rolls on its tether, and wanders slowly about it
 * with the wind's gusts.
 * @param angles Receives the angles the balloon is turned to from the heading it was placed at.
 * @return The offset, in metres, of the balloon from where it hangs at rest.
 */
Vec3 Pm_BalloonSway(uint32_t time, float phase, Vec3 *angles);

/**
 * @return The speed, in metres per second, of a burning balloon that falls at `speed` after `dt`
 * seconds, which gravity quickens, and the air holds to PM_BALLOON_TERMINAL.
 */
float Pm_BalloonFall(float speed, float dt);

/**
 * @brief A balloon's health: a bullet does 10 damage, so that 25 hits burn it. It catches fire when its
 * health is gone, and not before.
 */
#define PM_BALLOON_HEALTH 250

/**
 * @brief How fast the winch hauls a new balloon up, in metres per second, and how far above its
 * winch, in metres, it begins.
 */
#define PM_BALLOON_HAUL_SPEED 4.5f
#define PM_BALLOON_CLEARANCE 6.f

/**
 * @return How far above its winch a balloon hauled up for `elapsed` milliseconds is, in metres, and
 * never higher than `height`, where it hangs.
 */
float Pm_BalloonClimb(uint32_t elapsed, float height);

/**
 * @return The index of the greatest of the `count` harms, which is who is credited with downing the
 * balloon, or destroying the artillery piece, or -1 if none is above zero. The first wins a tie.
 */
int32_t Pm_BalloonCredit(const float *harm, int32_t count);

/**
 * @brief The closing speeds of a collision, in metres per second, at which what it does changes.
 * @details Below PM_COLLISION_TOUCH, two aircraft only touch, as a wingtip brushes a wing in
 * formation, or one taxis into another, and nothing breaks: a side's wing spar fails at about the
 * 18 kN of a fighter's limit load, over the 20 cm or so that it bends first, some 3.6 kJ, which the
 * hundred kilograms of airframe that a touch brings to bear carry at 8 m/s.
 *
 * From PM_COLLISION_CRUSH, two of the hard parts, the noses, the cockpits and the fuselage about
 * them, that meet crush into each other, and kill those in them, as 90 km/h kills a driver whom only
 * a lap belt holds.
 *
 * From PM_COLLISION_DESTROY, both are destroyed, whatever met: faster than two fighters close,
 * crossing at right angles at the 45 to 50 m/s that they fight at, so more nearly head on than
 * across, as in a joust, which tears them both apart.
 */
#define PM_COLLISION_TOUCH 8.f
#define PM_COLLISION_CRUSH 25.f
#define PM_COLLISION_DESTROY 75.f

/**
 * @brief The part of an aircraft that meets another in a collision.
 */
typedef enum {
  /**
   * @brief The engine and its propeller, which shatters on whatever it meets: the engine's zone,
   * wherever it is, a pusher's or a bomber's on its wing.
   */
  PM_PART_NOSE,

  /**
   * @brief The pilot's cockpit, and a gunner's.
   */
  PM_PART_PILOT,
  PM_PART_GUNNER,

  /**
   * @brief The fuselage abreast of the cockpits and ahead of them, about the crew, the tanks and the
   * engine's bearers, and a nacelle or a gun's position: stiff, and heavy behind.
   */
  PM_PART_FUSELAGE,

  /**
   * @brief A side's wings, with their ailerons; and the tail, with the rear fuselage or the booms
   * that carry it: wood, wire and fabric, which break.
   */
  PM_PART_WING,
  PM_PART_TAIL,
} PMoveCollisionPart;

/**
 * @brief What a collision costs an aircraft, as a mask.
 */
typedef enum {
  /**
   * @brief The structure struck, a side's wings or the tail, separates.
   */
  PM_LOSE_STRUCTURE = 1 << 0,

  /**
   * @brief The wings of both sides separate, folding about the fuselage.
   */
  PM_LOSE_WINGS = 1 << 1,

  /**
   * @brief The propeller shatters, and the engine stops for good.
   */
  PM_LOSE_ENGINE = 1 << 2,

  /**
   * @brief The pilot is killed, or the gunner in the cockpit struck.
   */
  PM_LOSE_PILOT = 1 << 3,
  PM_LOSE_GUNNER = 1 << 4,
} PMoveCollisionLoss;

/**
 * @brief What becomes of two aircraft's momentum as they collide.
 */
typedef enum {
  /**
   * @brief They meet and part, each turned back from the other, as nothing between them gives.
   */
  PM_CONTACT_REBOUND,

  /**
   * @brief What is soft breaks, and what struck it tears on through: each flies on, all but a little
   * of its momentum its own.
   */
  PM_CONTACT_TEAR,

  /**
   * @brief They are destroyed, and tangle, and fall together, sharing their momentum.
   */
  PM_CONTACT_TANGLE,
} PMoveCollisionContact;

/**
 * @return The part of the aircraft that a collision meets in its hit box `box`, at the point, in the
 * aircraft's own space. Its engine's box is its nose, and its pilot's and gunners' are their
 * cockpits; its elevator's and rudder's are the tail, and its ailerons' its wings, on their side. Its
 * airframe is the tail aft of where the elevator and the rudder begin; on the fuselage, the narrowest
 * of its boxes about the pilot, the tail aft of the rearmost crewman, whose rear fuselage carries it,
 * and the stiff fuselage abreast of the crew and ahead; and off the fuselage, the wings, on the side of
 * the point, or aft of them, on a boom or a tailplane, the tail.
 * @param structure Receives the structure that the part is, as `PMoveLostSurfaces`: a side's wings,
 * the tail, or 0 for a part that is no structure.
 */
PMoveCollisionPart Pm_CollisionPart(const PMoveAircraft *a, int32_t box, const Vec3 point, int32_t *structure);

/**
 * @return What a collision at the closing speed costs an aircraft that it meets in the part, met by
 * the other's part, as `PMoveCollisionLoss`. A touch costs nothing. Two hard parts that crush, or any
 * two that meet more nearly head on than across, are destroyed: the pilot is killed, the engine
 * stops, and the airframe breaks up, losing the structure struck, or about a hard part both wings.
 * Otherwise a nose loses its propeller; a cockpit, its pilot or its gunner; a wing or the tail breaks
 * away; and the fuselage holds.
 */
int32_t Pm_CollisionLosses(PMoveCollisionPart part, PMoveCollisionPart other, float speed);

/**
 * @return What becomes of two aircraft's momentum, colliding at the closing speed in the parts:
 * destroyed, they tangle; two hard parts that do not crush, or any two that only touch, rebound; and
 * otherwise, as a soft part breaks, they tear on through.
 */
PMoveCollisionContact Pm_CollisionContact(PMoveCollisionPart a, PMoveCollisionPart b, float speed);

/**
 * @brief The artillery pieces that `func_artillery` stands, each modelled on a real piece of the war,
 * whose figures it takes: the British pieces that fired the bombardment of the Somme, which each team's
 * batteries fire alike. Their models are aces-data's, scaled to the real pieces by their wheels.
 */
typedef enum {
  PM_ARTILLERY_LIGHT_GUN, // the QF 18-pounder field gun
  PM_ARTILLERY_FIELD_HOWITZER, // the QF 4.5-inch howitzer
  PM_ARTILLERY_HEAVY_HOWITZER, // the BL 6-inch 26 cwt howitzer
  PM_NUM_ARTILLERY
} PMoveArtilleryIndex;

/**
 * @brief An artillery piece, and the shell it fires.
 */
typedef struct {
  /**
   * @brief Its name, which is its model's directory's, its model, and what a marker calls it unnamed.
   */
  const char *name;
  const char *model;
  const char *title;

  /**
   * @brief Its hit box, in metres, about its origin, which is the middle of its footprint on the ground,
   * facing +x, as its model is; and its muzzle, the middle of its barrel's end, in the same axes.
   */
  Box3 bounds;
  Vec3 muzzle;

  /**
   * @brief Its calibre, in metres.
   */
  float calibre;

  /**
   * @brief Its shell's muzzle velocity, in metres per second, at its full charge; and its drag, per metre,
   * as `Pm_ProjectileMove` takes it, which lets the full charge reach the real piece's greatest range
   * at its greatest elevation.
   */
  float velocity;
  float drag;

  /**
   * @brief The most its barrel elevates, in degrees.
   */
  float elevation;

  /**
   * @brief The charges it fires: one, the full charge, for a gun, which fires its low arc; more for a
   * howitzer, whose crew chose the least charge that reached, so that its shell plunges, and fired its
   * high arc where its barrel elevated to it. They are spaced evenly in velocity from
   * PM_ARTILLERY_LEAST_CHARGE of the full charge's to the whole.
   */
  int32_t charges;

  /**
   * @brief Its sustained rate of fire, in rounds a minute; its health, against a bullet's 10 and a bomb's
   * 200; and its shell's burst: its damage at the point of it, which falls away to nothing at its radius,
   * in metres.
   */
  float rate;
  int16_t health;
  int16_t damage;
  float radius;
} PMoveArtillery;

/**
 * @brief How far a barrel is depressed, in degrees, at the most: a target below the gun and near it is
 * fired at no lower.
 */
#define PM_ARTILLERY_DEPRESSION -5.f

/**
 * @brief A howitzer's least charge, as a share of its full charge's velocity.
 */
#define PM_ARTILLERY_LEAST_CHARGE .5f

/**
 * @brief The longest, in seconds, that a shell is flown before it is given up.
 */
#define PM_SHELL_LIFE 120.f

/**
 * @return The artillery piece of the index, or NULL.
 */
const PMoveArtillery *Pm_Artillery(int32_t index);

/**
 * @return The index of the artillery piece of the model, by its path or its name, or -1.
 */
int32_t Pm_ArtilleryIndex(const char *model);

/**
 * @return The velocity, in metres per second, of the piece's charge, from 1 to its `charges`, the full.
 */
float Pm_ArtilleryCharge(const PMoveArtillery *piece, int32_t charge);

/**
 * @return The distance across the ground, in metres, at which a shell fired at the velocity and the
 * elevation, in degrees, with the drag, from `height` metres above its target, falls back through its
 * target's height, flown as the game flies it, a tick at a time without the wind; or -1 if it never
 * rises to it. Its time of flight, in seconds, is written to `time`, if it is given.
 */
float Pm_ShellRange(float velocity, float drag, float elevation, float height, float *time);

/**
 * @brief A piece's firing data for a target: the charge to fire and its velocity, the elevation, in
 * degrees, and the shell's time of flight and the range it reaches.
 */
typedef struct {
  int32_t charge;
  float velocity;
  float elevation;
  float time;
  float range;

  /**
   * @brief False if the target is beyond the piece's range: it fires at its greatest range toward it.
   */
  bool reaches;
} PMoveFiringData;

/**
 * @return The firing data that lands the piece's shell on a target `distance` metres off across the
 * ground and `height` metres below its muzzle (above it, if negative), before the shell's dispersal: a
 * gun's low arc, at its full charge; or a howitzer's least charge that reaches it, and that charge's high
 * arc if the barrel elevates to it, else its low.
 */
PMoveFiringData Pm_FiringData(const PMoveArtillery *piece, float distance, float height);
