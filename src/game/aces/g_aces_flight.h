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
 * @brief How much of its gas, as a fraction of what it holds whole, each point of damage lets out of an airship's hull: a
 * bullet's ten, 0.05%. The hole does not close.
 */
#define G_AIRSHIP_LEAK .00005f

/**
 * @brief How much damage a section has taken in a short time that sets it alight, sixty bullets', and how fast, in
 * damage a second, it cools: a hit is not lost for some minutes, so that passes at the one place set it alight, three
 * seconds of them from two guns, and a few hits in a minute do not.
 */
#define G_AIRSHIP_IGNITE 600.f
#define G_AIRSHIP_COOL 6.f

/**
 * @brief How long, in seconds, a section burns, and how much of it has burnt by the time it lights its neighbours: the
 * fire goes from section to section, along the hull, and a section's gas is gone as it burns.
 */
#define G_AIRSHIP_BURN 20.f
#define G_AIRSHIP_SPREAD .3f

/**
 * @brief How much of its hull, as a share of the whole, has burnt when it breaks: its back is broken, what gas is left
 * goes, and it falls, burning, as a wreck.
 */
#define G_AIRSHIP_BREAK .5f

/**
 * @brief An airship's hull: how much of its gas it has lost, and each section's heat and burning.
 */
typedef struct {

  /**
   * @brief The share of its gas that its holes have let out, from 0 to 1.
   */
  float leaked;

  /**
   * @brief The damage that each section has taken lately, which cools.
   */
  float heat[G_AIRSHIP_SECTIONS];

  /**
   * @brief How much of each section has burnt, from 0, whole, to 1, burnt out; and whether it burns, which is
   * `burnt > 0`, so that the smallest that a fire has is a hundredth.
   */
  float burnt[G_AIRSHIP_SECTIONS];
} GameAirshipHull;

/**
 * @brief Tears a hole in the hull, where an aircraft struck it, which lets out a section's worth of its gas.
 */
void G_AirshipTear(GameAirshipHull *hull);

/**
 * @return The section of the airship's hull that a point at `x` metres along it, its nose positive, is in, the
 * nose's the first.
 */
int32_t G_AirshipSection(const PMoveAircraft *a, float x);

/**
 * @brief Lets gas out of the hull, and heats the section, for a hit of the damage.
 * @return True if it sets the section alight.
 */
bool G_AirshipHit(GameAirshipHull *hull, int32_t section, float damage);

/**
 * @brief Cools the hull's sections, burns those that burn, and sets alight what they spread to, for `dt` seconds.
 */
void G_AirshipBurn(GameAirshipHull *hull, float dt);

/**
 * @return The share of the gas that the hull still holds, from 0 to 1: what its holes have left, less what its
 * fire has burnt.
 */
float G_AirshipGas(const GameAirshipHull *hull);

/**
 * @return Which of the hull's sections burn, a bit for each, the nose's the lowest.
 */
int32_t G_AirshipBurning(const GameAirshipHull *hull);

/**
 * @return Which of the hull's sections have been set alight, burnt out or burning, a bit for each, the nose's the
 * lowest.
 */
int32_t G_AirshipLit(const GameAirshipHull *hull);

/**
 * @return True if the fire has burnt through enough of the hull to break it.
 */
bool G_AirshipBroken(const GameAirshipHull *hull);

/**
 * @return The aircraft's mass, in kilograms, with its crew, the fuel in litres and the bullets that it
 * carries, and its bombs, which weigh `bombs` kilograms.
 */
float Pm_AircraftMass(const PMoveAircraft *a, float fuel, int32_t bullets, float bombs);

/**
 * @brief The speed of the wind, in metres per second, from which a bot on the ground turns into it to
 * take off.
 */
#define PM_FLY_WIND_TAKEOFF 1.5f

/**
 * @brief The most, in degrees, that a bot on the ground turns from the way it was set down to take off
 * into the wind: its field lies ahead of it, and its sheds behind. Turned further, several aircraft tip
 * a wing into the ground as their run gathers speed.
 */
#define PM_FLY_WIND_TAKEOFF_TURN 30.f

/**
 * @brief Works the stick, as a pilot flying the aircraft in the state toward `direction` would: it
 * rolls its lift toward the side the direction lies, pulls toward it as the wings come round, short
 * of the stall, and pushes gently for a direction a little below the nose. Near the direction, it
 * holds the wings level. The rudder is left centred, and the levers to the caller. On the ground, it
 * holds the nose to the direction, as far as it lies along the ground, with the rudder, against the
 * propeller's swing, and the stick back, to fly off on its three-point attitude.
 * @details In a wind, the aerodynamics, the stall margin and the g limit read the airspeed, the
 * velocity less the wind, and on the ground the nose is held into the wind, whichever way the aircraft
 * was set down, if it blows at more than a breeze. In still air, the wind is zero. The direction is
 * where the nose should point: for a course to be made good over the ground, see `Pm_CrabCourse`.
 */
void Pm_FlyTowardInWind(const PMoveAircraft *a, const PMoveState *s, const Vec3 direction, const Vec3 wind, PMoveControls *controls);

/**
 * @brief Works the stick as `Pm_FlyTowardInWind` does, but in the air banks no further than `maxBank`,
 * in radians, or as far as it takes if that is 0. Held at that bank, it pulls to hold its flight path as
 * steep as the direction asks, rather than after the direction, which it can not bank toward, but no
 * further than flies it level a margin above its stall.
 * @details `handling`, from 0, a novice's, to 1, an ace's, sets how near the stall's edge the stick pulls and
 * how briskly the ailerons turn it: a novice flies wide of the edge, and an ace right on it. `panic`, from 0 to
 * 1, is the share of a frightened pilot's haul on the stick, back past the stall, with the rudder kicked into
 * the turn, which stalls the aircraft and may spin it.
 */
void Pm_FlyTowardInBank(const PMoveAircraft *a, const PMoveState *s, const Vec3 direction, const Vec3 wind, float maxBank,
                        float handling, float panic, PMoveControls *controls);

/**
 * @return The bank, in radians, that the aircraft, at the altitude and the airspeed, with its engines in
 * `condition` from 0 to 1, holds a turn at without sinking: its banked wing lifts more for the same
 * weight, and the drag of that lift may take no more than half the power that it has to spare to climb,
 * nor bring its stall near its airspeed. A heavy bomber holds little, and no aircraft less than a gentle
 * turn, which it needs to turn at all.
 */
float Pm_BankLimit(const PMoveAircraft *a, float altitude, float airspeed, float condition);

/**
 * @return The elevation, in radians, at which to point the aircraft of the movement's state, in the wind, so
 * that it comes to sink at `sink` metres per second, its wing carrying its weight: its nose above that path
 * by the angle that its wing needs, raised further the faster than that it sinks. So a pilot flares with no
 * power to hold the aircraft off.
 */
float Pm_FlareAngle(const PMoveAircraft *a, const PMoveState *s, const Vec3 wind, float sink);

/**
 * @brief Works the rudder, the elevator and the throttle, as the helmsman of an airship in the state would, to make good the
 * `course` over the ground, at the `height` and the airspeed: it turns toward the course, crabbed into the wind by
 * `Pm_CrabCourse`, at a rate that goes slack as it comes round; it holds its height by its elevator against the height at
 * which its gas, at its mass, settles; and it holds its speed by its throttle. It needs no ballast, and none of its other
 * controls. An airship is never steered by `Pm_FlyTowardInWind`.
 */
void Pm_AirshipCourse(const PMoveAircraft *a, const PMoveState *s, float mass, float gas, const Vec3 course, const Vec3 wind,
                      float height, float speed, PMoveControls *controls);

/**
 * @return The direction to point the nose, to make good the course over the ground, in a wind, at the
 * airspeed: the aircraft crabs, leaning into the wind's part across the course, rather than being
 * blown off it. In calm air, it is the course.
 */
Vec3 Pm_CrabCourse(const Vec3 direction, const Vec3 wind, float airspeed);

/**
 * @brief A wingman's memory of how to hold station: the throttle trim it has found, as a share of the
 * throttle, over what Pm_ClimbThrottle gives its aircraft, and the climb it has found that cancels the
 * sink that Pm_FlyTowardInWind leaves, in metres per second, which it learns as a pilot learns the power and
 * the trim that match a leader.
 */
typedef struct {
  float trim;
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
 * Pm_FlyTowardInWind to fly. It closes on the slot at a speed that grows with its distance, matching the
 * leader's velocity, and turns from the leader's heading by only a few degrees near the slot, so
 * that an aircraft that is unstable if it is pushed hard is never asked to roll hard beside another.
 * Far from the slot, it turns toward it freely. `avoid`, from Pm_Separation, pushes it clear of
 * another aircraft. It runs every `dt` seconds.
 * @details It turns and climbs through the air, where it flies, and its course is that path over the
 * ground, at its airspeed, to be crabbed into the `wind` by Pm_CrabCourse; the throttle holds the
 * airspeed that makes it good, since the wind carries leader and wingman alike.
 */
void Pm_FormationCourse(const PMoveAircraft *a, const PMoveState *s, const Vec3 slot, const Vec3 slotVelocity, const Vec3 wind, const Vec3 avoid, float dt, PMoveFormation *f, Vec3 *direction, float *throttle);

/**
 * @return The throttle at which the aircraft climbs at `rate` metres per second, flying steadily at the
 * altitude and the airspeed with its engine at `condition` of its power: open, if it can climb no
 * faster, and closed, if it would climb faster even so.
 */
float Pm_ClimbThrottle(const PMoveAircraft *a, float altitude, float airspeed, float rate, float condition);

/**
 * @return The throttle at which a flight's leader holds its flight's `speed`, flying at `airspeed`: the
 * throttle that Pm_ClimbThrottle gives its aircraft for that speed, level or climbing at `rate`, and a
 * share of the error, so that a powerful aircraft does not run from wingmen that have less to give. It
 * is at most `most`, and never closed.
 */
float Pm_LeadThrottle(const PMoveAircraft *a, float altitude, float airspeed, float speed, float rate, float condition, float most);

/**
 * @brief Works out how a flight of `count` aircraft, its leader first, each with the share of its
 * engine's power in `condition`, climbs at the altitude, at the throttle: at the speed between their
 * climbing speeds at which the slowest climber among them climbs the fastest, and no slower than any of
 * them keeps in formation; and at the rate at which that one climbs there, so that each keeps up with the
 * rest. A wingman that can not climb at all, its engine shot out or stopped, can not keep up whatever the
 * flight does, and falls out of it, rather than taking it down with it. A bot alone climbs as its own
 * aircraft does.
 */
void Pm_FlightClimb(const PMoveAircraft *const *aircraft, const float *condition, int32_t count, float altitude, float throttle, float *speed, float *rate);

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
 * @brief The steepest flight path, in radians, at which Pm_ClimbAngle comes down to an altitude below it.
 */
#define PM_CLIMB_DESCENT .1f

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
 * are given: toward the point `PM_GUN_CONVERGENCE` ahead along its nose, where its guns converge, or
 * along the angle that a gun mounted at one is, its `direction`.
 */
Vec3 Pm_GunDirection(const PMoveAircraft *a, int32_t gun, const Vec3 forward, const Vec3 right, const Vec3 up);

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
 * @brief The rounds that a gunner sets out with, as many as most pilots have for two guns.
 */
#define PM_GUNNER_ROUNDS 1000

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
 * @brief The seconds that a computer pilot takes to move a control from one end of its travel to the other: a hand moves a stick
 * across in about a third of a second, and a foot a rudder bar in a little more, and neither flicks it in a single frame.
 */
#define PM_STICK_TRAVEL_AILERON .3f
#define PM_STICK_TRAVEL_ELEVATOR .35f
#define PM_STICK_TRAVEL_RUDDER .4f

/**
 * @brief Moves the ailerons, elevator and rudder that a computer pilot asks for no further from the controls that the aircraft
 * has than its pilot's hand and foot move in `dt` seconds, so that a pilot's inputs are movements and not steps.
 * @param previous The controls that the aircraft has.
 */
void Pm_SlewControls(PMoveControls *controls, const PMoveControls *previous, float dt);

/**
 * @return The engine's speed, in revolutions per minute, after `dt` seconds of turning from `rpm`
 * toward the speed that Pm_EngineRpm settles it to. The engine, its propeller and a rotary's
 * spinning cylinders have their inertia, which the propeller's drag and the engine's friction turn:
 * an engine whose ignition is cut slows over seconds, a rotary the most gently, windmilling in
 * flight and running down on the ground, and catches again where it has slowed to.
 */
float Pm_EngineSpool(const PMoveAircraft *aircraft, float rpm, bool running, float output, float speed, float dt);

/**
 * @brief A balloon's box, in metres, about its origin and along its own forward, left and up: its
 * envelope, nose to fins, and the basket that hangs beneath it, as balloon.obj draws them.
 */
#define PM_BALLOON_MINS MakeVec3(-15.2f, -5.86f, -11.45f)
#define PM_BALLOON_MAXS MakeVec3(14.f, 5.86f, 4.5f)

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
 * @return The index of the greatest of the `count` amounts of damage, whose pilot is credited with what they
 * brought down or destroyed, or -1 if none is above zero. The first wins a tie.
 */
int32_t Pm_MostDamage(const float *damage, int32_t count);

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

  /**
   * @brief An airship's hull, which its gas fills: fabric, which tears and lets the gas out, and which no aircraft
   * destroys by meeting it, as one does another aeroplane.
   */
  PM_PART_HULL,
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

  /**
   * @brief The hull of an airship is torn, and loses the gas of the section that was struck.
   */
  PM_LOSE_GAS = 1 << 5,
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
 * @return True if a line meets the aircraft's hit box `box` at `point`, in the aircraft's own space,
 * on a structure that has broken away: one of `broken`, as `PMoveLostSurfaces`. That box is not there to
 * hit: the wing or the tail that it bounded has gone, and a bullet passes where it was.
 */
bool Pm_HitBoxGone(const PMoveAircraft *a, int32_t box, const Vec3 point, int32_t broken);

/**
 * @brief The structure of the airframe that a round strikes at the point, in the aircraft's own space: aft of the
 * forward edge of its tail's own parts, the tail; otherwise the wings on the side that it is on, and the fuselage's
 * centre, which is on neither, the side that `other` says.
 * @return 0 for the left wing, 1 for the right and 2 for the tail, as `GameAircraftState::strain` has them.
 */
int32_t Pm_AirframeStructure(const PMoveAircraft *a, const Vec3 point, bool other);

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
 * batteries fire alike. Their models are aces-data's, scaled to the real pieces by their wheels. And the
 * guns that fire at aircraft, which `func_flak` and `func_machine_gun_nest` stand, each standing for the
 * guns of its kind that every army had, as each team's fire them alike.
 */
typedef enum {
  PM_ARTILLERY_LIGHT_GUN, // the QF 18-pounder field gun
  PM_ARTILLERY_FIELD_HOWITZER, // the QF 4.5-inch howitzer
  PM_ARTILLERY_HEAVY_HOWITZER, // the BL 6-inch 26 cwt howitzer
  PM_ARTILLERY_AA_GUN, // an anti-aircraft gun: the 13-pounder 9 cwt, the 7.7 cm BAK, the 75 mm autocanon
  PM_ARTILLERY_MACHINE_GUN, // a machine gun on an anti-aircraft mounting: the Vickers, the MG 08, the Hotchkiss
  PM_NUM_ARTILLERY
} PMoveArtilleryIndex;

/**
 * @brief An artillery piece, and the shell it fires.
 */
typedef struct {
  /**
   * @brief Its name, which is its model's directory's, its model, and what a marker calls it unnamed.
   * A gun that fires at aircraft is drawn in three parts, and its model is its base.
   */
  const char *name;
  const char *model;
  const char *title;

  /**
   * @brief What it is for: to shell the ground, or to fire at aircraft, flak or a machine gun's bullets.
   */
  GameArtilleryRole role;

  /**
   * @brief Its hit box, in metres, about its origin, which is the middle of its footprint on the ground,
   * facing +x, as its model is; and its muzzle, the middle of its barrel's end, in the same axes, its barrel level.
   */
  Box3 bounds;
  Vec3 muzzle;

  /**
   * @brief For a gun whose barrel is seen to tilt, the height of its trunnions, about which it does, in metres.
   */
  float trunnions;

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
   * in metres. An anti-aircraft gun's damage is each fragment's, which its burst throws as far as its
   * radius; a machine gun's is each bullet's.
   */
  float rate;
  int16_t health;
  int16_t damage;
  float radius;

  /**
   * @brief For a gun that fires at aircraft: the slant range, in metres, within which its crew engages
   * one, and the least elevation, in degrees, at which they do.
   */
  float range;
  float least;

  /**
   * @brief For an anti-aircraft gun: the longest that its shell's time fuse runs, in seconds; and the
   * fragments that its shell bursts into, which fly out evenly all about its burst.
   */
  float fuse;
  int32_t fragments;

  /**
   * @brief For a machine gun: the spread of its fire, in radians either way, as an aircraft's gun's; the
   * rounds in its belt; and the time, in milliseconds, that its crew takes to load another.
   */
  float spread;
  int32_t belt;
  uint32_t reload;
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

/**
 * @brief How an anti-aircraft gun is laid to burst its shell at a point: the direction of its bore, the
 * time that its fuse is set to, which is its shell's time of flight to the point, and the point.
 */
typedef struct {
  Vec3 dir;
  float time;
  Vec3 point;

  /**
   * @brief False if its shell can not burst there: if its fuse runs out first, or its shell falls away
   * short of it, or its barrel would have to elevate past its limit.
   */
  bool reaches;
} PMoveFlakData;

/**
 * @return The laying that bursts the gun's shell, fired from the muzzle, at the point, as the game flies
 * it, a tick at a time: its bore aimed off the point by as much as its shell falls and slows on its way,
 * which is found by flying it, and correcting the aim by its miss, until it passes within centimetres.
 */
PMoveFlakData Pm_FlakAim(const PMoveArtillery *piece, const Vec3 muzzle, const Vec3 point);

/**
 * @return The laying that bursts the gun's shell where an aircraft at `target`, flying at `velocity`,
 * will be when its shell gets there, if it holds its course: its lead.
 */
PMoveFlakData Pm_FlakLead(const PMoveArtillery *piece, const Vec3 muzzle, const Vec3 target, const Vec3 velocity);

/**
 * @brief An anti-aircraft gun's crew's errors, each the standard deviation of a normal spread about the
 * point where they reckon an aircraft will be, in metres and as a share of the slant range to it, as they
 * are settled on it, from not at all to wholly: along the line of sight, the range taker's and the fuse
 * setter's, and across it, the layers'. Unsettled, they miss by hundreds of metres at a few kilometres;
 * settled on an aircraft that holds its course, by a hundred or so. Flak was more a nuisance than a
 * danger: the war's guns fired thousands of rounds for each aircraft they brought down. At 1 km a
 * Camel that jinks is struck by a fragment or more in one round in nine; one that flies straight, in one
 * in nine at first and one in three once its crew is settled, a minute on; at 2 km, one in fifty, and one
 * in ten.
 */
#define PM_FLAK_RANGE_ERROR 15.f
#define PM_FLAK_RANGE_ERROR_UNSETTLED .12f
#define PM_FLAK_RANGE_ERROR_SETTLED .06f
#define PM_FLAK_CROSS_ERROR 6.f
#define PM_FLAK_CROSS_ERROR_UNSETTLED .04f
#define PM_FLAK_CROSS_ERROR_SETTLED .02f

/**
 * @brief How much a crew settles on an aircraft with each round they fire at it while it holds its
 * course, so that they are settled on one that holds it for seventeen rounds, some seventy seconds; and
 * the share of it that they keep when its velocity changes, between one round and the next, by more than
 * PM_FLAK_JINK, in metres per second: a turn of some 12 degrees at 50 m/s, a climb or a dive begun, or a
 * change of speed.
 */
#define PM_FLAK_SETTLE .06f
#define PM_FLAK_UNSETTLE .25f
#define PM_FLAK_JINK 10.f

/**
 * @return How settled a crew is on an aircraft, from 0 to 1, when they fire at it flying at `velocity`,
 * having fired their last round at it while it flew at `course`.
 */
float Pm_FlakSettle(float settle, const Vec3 course, const Vec3 velocity);

/**
 * @return The point where a crew, so settled, bursts its round, about the point where they reckon the
 * aircraft will be: dispersed by their errors, by three normal deviates, along the line of sight from the
 * muzzle, and across it, level and up.
 */
Vec3 Pm_FlakDisperse(const Vec3 muzzle, const Vec3 point, float settle, const float dice[3]);

/**
 * @return The area, in square metres, that the aircraft presents along the direction, a unit vector in
 * its own space: the sum of its hit boxes' shadows on a plane square to it. Each box's own is written to
 * `areas`, if it is given.
 */
float Pm_AircraftArea(const PMoveAircraft *a, const Vec3 dir, float *areas);

/**
 * @return How many of an anti-aircraft gun's shell's fragments are expected to strike an aircraft that
 * presents the area, in square metres, `distance` metres from its burst: its share of the sphere about the
 * burst that they fly out through evenly, and none beyond the burst's radius.
 */
float Pm_FlakHits(const PMoveArtillery *piece, float area, float distance);
