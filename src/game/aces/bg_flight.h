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

#include "g_types.h"

/**
 * @file
 * @brief Aircraft: the spec sheet each is described by, and the coefficients the flight model is
 * fitted to it with; and the controls of an aircraft, which each movement command carries.
 * @details The controls travel in the command: the stick and the throttle in its angles, which the
 * client sets every frame, so that a command is predicted as soon as it is begun; the rudder in
 * its rightward intention; the mixture in its forward intention; and the radiator and the flaps in
 * its upward intention, a byte each.
 */

/**
 * @brief The angle, in degrees, of a stick fully deflected, or of the throttle fully open.
 */
#define PM_CONTROL_ANGLE 45.f

/**
 * @brief The rightward intention of the rudder fully deflected.
 */
#define PM_CONTROL_RUDDER 1000.f

/**
 * @brief The forward intention of the mixture at its richest.
 */
#define PM_CONTROL_MIXTURE 30000.f

/**
 * @brief Gravity, in metres per second squared, which the spec sheets are fitted under.
 */
#define PM_GRAVITY 10

/**
 * @brief The density of air at sea level, kg/m^3.
 */
#define PM_AIR_DENSITY 1.225f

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
 * @brief The slope of a biplane's lift coefficient, per radian of angle of attack.
 */
#define PM_LIFT_SLOPE 5.f

/**
 * @brief The angle of attack, in radians, at which an aircraft's tailplane holds the nose, hands
 * off, at speed, unless it can not reach the speed at which that carries its weight, as a share
 * PM_TRIM_TOP of its maximum speed.
 */
#define PM_TRIM_ANGLE .07f
#define PM_TRIM_TOP .9f

/**
 * @brief The stick's travel, as the reciprocal of the share of it, past which the stick leaves no
 * more of the trim than its own scale.
 */
#define PM_TRIM_FADE 4.f

/**
 * @brief How many times its stalling speed an aircraft is lifted off the ground at, with the stick
 * centred: the speed at which its tailplane's highest angle carries its weight.
 */
#define PM_TRIM_SPEED 1.5f

/**
 * @brief The fraction of the engine's power that its propeller turns into thrust, at its
 * aircraft's maximum speed.
 */
#define PM_PROPELLER_EFFICIENCY .75f

/**
 * @brief How much more, as a share, a propeller thrusts at a standstill than the fit to its
 * aircraft's top speed gives, falling away to none at its climbing speed.
 */
#define PM_STATIC_THRUST 1.6f

/**
 * @brief What the radiator adds, fully open, to the drag coefficient.
 */
#define PM_RADIATOR_DRAG .004f

/**
 * @brief The over-compressed engine's altitude throttle, which is worked on the mixture lever. Its
 * Hoehengas valve leans the mixture by this much of the lever's travel, wide open at the engine's
 * full-throttle height from closed at sea level, a quarter of the way in each quarter of it, as the
 * flight simulations open it, a quarter more in each 500 m.
 */
#define PM_ALTITUDE_THROTTLE_TRAVEL .3f

/**
 * @brief A pilot's full health, as the game spawns them. A wounded pilot works the stick and the
 * rudder only as far as their health allows.
 */
#define PM_PILOT_HEALTH 100.f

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
 * @brief A bullet's speed, in metres per second, leaving the muzzle, as a .303's; the drag, per
 * metre it flies, that slows it to three quarters of that in 300 m; and how long, in milliseconds,
 * it flies before it is spent.
 */
#define PM_BULLET_SPEED 744.f
#define PM_BULLET_DRAG .00095f
#define PM_BULLET_LIFE 3000

/**
 * @brief The distance, in metres, ahead of the aircraft along its nose at which every aircraft's
 * guns are harmonised to converge.
 */
#define PM_GUN_CONVERGENCE 100.f

/**
 * @brief Set by the flight model while the wing is stalled: pulled through the peak of its lift,
 * until it is eased well below it. The flags of the walking movement's trick jump and hook, which
 * flight never sets, are reused. This and the spin's are derived from the aircraft's angle of attack
 * and its rotation, which are the state, for the HUD, the sounds and the bots.
 */
#define PMF_STALLED (PMF_GAME << 7)

/**
 * @brief Set by the flight model while the stalled aircraft spins: its autorotation has taken hold,
 * toward the wing that stalled the deeper, to the right if PMF_SPIN_RIGHT is set.
 */
#define PMF_SPINNING (PMF_GAME << 13)
#define PMF_SPIN_RIGHT (PMF_GAME << 12)

/**
 * @brief Set by the flight model when the aircraft strikes the world harder than its landing gear
 * survives, or with a wing or its nose. Cleared as the aircraft enters the world.
 */
#define PMF_CRASHED (PMF_GAME << 15)

/**
 * @brief The buttons that release a bomb and fire a flare, one each press, apart from the guns'
 * trigger and from each other. They take the bits of Quetoo's walk and grapple's hook, which the
 * flight model does not read.
 */
#define BUTTON_ATTACK2 (1 << 1)
#define BUTTON_ATTACK3 (1 << 2)

/**
 * @brief The button that engages the auto-level: the aircraft works its own stick and rudder to
 * roll its wings level and hold its flight path level, as far as its wing allows short of the
 * stall. The throttle stays the pilot's.
 */
#define BUTTON_AUTO_LEVEL (1 << 4)

/**
 * @brief Set in every command while the pilot has switched the engine's magnetos off, so that a
 * command lost on the way does not switch them back on: the engine delivers no power, and turns over
 * only as the air windmills its propeller, until they are switched on again.
 */
#define BUTTON_ENGINE_OFF (1 << 5)

/**
 * @brief Set while the pilot holds a rotary engine's blip switch, which interrupts its ignition
 * circuit, the magnetos still on: it delivers no power while held, and catches again as it is let
 * go. An engine with a throttle has no blip switch, and ignores it.
 */
#define BUTTON_BLIP (1 << 6)

/**
 * @brief The controls of an aircraft, each a fraction of its travel.
 */
typedef struct {
  /**
   * @brief The elevator, from -1, nose down, to 1, nose up.
   */
  float elevator;

  /**
   * @brief The ailerons, from -1, roll left, to 1, roll right.
   */
  float aileron;

  /**
   * @brief The rudder, from -1, yaw left, to 1, yaw right.
   */
  float rudder;

  /**
   * @brief The throttle, from 0, closed, to 1, open.
   */
  float throttle;

  /**
   * @brief The radiator's shutters, from 0, closed, to 1, open.
   */
  float radiator;

  /**
   * @brief The mixture, from 0, cut off, to 1, full rich.
   */
  float mixture;

  /**
   * @brief The flaps, from 0, up, to 1, down.
   */
  float flaps;
} PMoveControls;

/**
 * @brief The kinds of engine.
 */
typedef enum {
  /**
   * @brief A water-cooled engine, whose radiator's shutters set how hard it is cooled.
   */
  PM_ENGINE_INLINE,

  /**
   * @brief A rotary engine, whose cylinders spin in the air, and which has no radiator.
   */
  PM_ENGINE_ROTARY,

  /**
   * @brief A counter-rotary engine, whose cylinders spin one way and its crankshaft the other, each at
   * half its rated speed, which is the one against the other. It is cooled, and burns its fuel, as a
   * rotary does, but the two cancel each other's gyroscopic couple. Its propeller, turning at half
   * the speed of another engine's, is larger, and slips less in the climb.
   */
  PM_ENGINE_COUNTER_ROTARY,
} PMoveEngineType;

/**
 * @brief The sides of the war, which fly their own aircraft: the Entente for team 1, and the
 * Central Powers for team 2.
 */
typedef enum {
  PM_FACTION_ENTENTE = 1,
  PM_FACTION_CENTRAL,
} PMoveFaction;

/**
 * @brief The parts of an aircraft that an attack may strike.
 */
typedef enum {
  PM_ZONE_AIRFRAME,
  PM_ZONE_ENGINE,
  PM_ZONE_PILOT,
  PM_ZONE_ELEVATOR,
  PM_ZONE_AILERONS,
  PM_ZONE_RUDDER,

  /**
   * @brief A gunner at a flexible gun's mount. The zone of mount `n` is `PM_ZONE_GUNNER + n`.
   */
  PM_ZONE_GUNNER,
  PM_ZONE_GUNNER_1,
  PM_ZONE_GUNNER_2,
} PMoveZone;

/**
 * @brief The guns an aircraft may carry.
 */
#define MAX_AIRCRAFT_GUNS 4

/**
 * @brief The flexible guns an aircraft may carry, each with a gunner. Each has a zone
 * `PM_ZONE_GUNNER + n`.
 */
#define MAX_AIRCRAFT_MOUNTS 3

/**
 * @brief The boxes an aircraft's parts may be described by.
 */
#define MAX_AIRCRAFT_HIT_BOXES 24

/**
 * @brief The points of an aircraft that may strike the world: its noses, its wingtips and its tail.
 */
#define MAX_AIRCRAFT_EXTREMITIES 48

/**
 * @brief The propellers an aircraft may have.
 */
#define MAX_AIRCRAFT_PROPELLERS 3

/**
 * @brief A loop of an inline engine running, and how the engine's speed pitches it: `offset` plus
 * `factor` times its rpm, from `min` to `max`. sounds/aircraft/SOURCES.md says where each comes from.
 */
typedef struct {
  char sample[MAX_QPATH];
  float offset, factor, min, max;
} PMoveEngineLoop;

/**
 * @brief A loop of a rotary engine, recorded at `rpm`, which the engine's speed pitches it against.
 */
typedef struct {
  char sample[MAX_QPATH];
  float rpm;
} PMoveEngineLayer;

/**
 * @brief The loops a rotary engine runs on, recorded at rising speeds.
 */
#define MAX_ENGINE_LAYERS 3

/**
 * @brief An engine, as its file, `engines/<name>.json`, describes it: what is the same in every
 * airframe it is fitted to. Each aircraft carries its speeds, temperatures and mixture too, copied
 * from here; its power is its own, from its own published figures.
 */
typedef struct {
  /**
   * @brief Its file's name, without its extension, and its name as its makers gave it.
   */
  char name[MAX_QPATH];
  char title[MAX_QPATH];

  /**
   * @brief Its kind, which sets how it is cooled and how it burns its fuel.
   */
  PMoveEngineType type;

  /**
   * @brief Its speeds, its temperatures, its carburettor and its full throttle height, as
   * `PMoveAircraft` documents them.
   */
  float rpm, rpmMax;
  float temperatureMin, temperatureMax;
  bool autoMixture;
  float fullThrottleHeight;

  /**
   * @brief How hard it heats, in degrees per second at full power, and how hard the air cools it:
   * `cooling` times `airflow`, and, for a rotary, `spinAirflow` times its speed's share of its
   * fastest and `speedAirflow` times the aircraft's speed's share of its fastest.
   */
  float heat, cooling, airflow, spinAirflow, speedAirflow;

  /**
   * @brief The fuel it burns, in litres per kilowatt hour.
   */
  float fuelBurn;

  /**
   * @brief Its sound: the layers a rotary's loops are recorded in; or a running loop, and an idle
   * loop, if it has one, which gives way to it across the 400 rpm about `crossing`. An engine with
   * neither is silent.
   */
  PMoveEngineLoop running, idle;
  float crossing;
  PMoveEngineLayer layers[MAX_ENGINE_LAYERS];
  int32_t numLayers;
} PMoveEngine;

/**
 * @brief A gun, as its file, `guns/<name>.json`, describes it.
 */
typedef struct {
  /**
   * @brief Its file's name, without its extension, and its name as its makers gave it.
   */
  char name[MAX_QPATH];
  char title[MAX_QPATH];

  /**
   * @brief Each bullet's damage, and the spread of its fire, in radians either way.
   */
  int32_t damage;
  float spread;

  /**
   * @brief The time, in milliseconds, between its shots.
   */
  uint32_t interval;

  /**
   * @brief At a mount, the rounds its gunner fires before reloading, and the time, in
   * milliseconds, that reloading takes.
   */
  int32_t drum;
  uint32_t reload;
} PMoveGun;

/**
 * @brief A propeller: its model, in its aircraft's directory, without its extension; its hub, which
 * it spins about; the way it turns, 1 or -1; and its radius, in metres, to its blades' tips,
 * measured from its model.
 */
typedef struct {
  char model[MAX_QPATH];
  Vec3 hub;
  float spin;
  float radius;
} PMovePropeller;

/**
 * @brief A flexible gun's mount, with the gunner who works it: where its muzzle is, and the arcs it
 * may fire through, which keep its bullets clear of its own aircraft's wings, tail and propellers.
 * The arcs are symmetric about the aircraft's centre line, as its structure is: the gun's bearing
 * from the nose, in degrees, left or right, and its elevation. A gunner's body is a hit box of the
 * aircraft, whose zone is `PM_ZONE_GUNNER + n` for the mount `n`.
 */
typedef struct {
  /**
   * @brief The muzzle, in the aircraft's space.
   */
  Vec3 gun;

  /**
   * @brief The least and the greatest bearing, in degrees from the nose, 0 to 180, to either side,
   * and the lowest and highest elevation, in degrees, the gun may fire at.
   */
  float bearingMin, bearingMax;
  float elevationMin, elevationMax;

  /**
   * @brief The gun.
   */
  const PMoveGun *gunType;
} PMoveMount;

/**
 * @brief An aircraft: the spec sheet the flight model is fitted to, its parts, and the
 * coefficients solved from it. Its space is that of its model: forward, left and up from its
 * middle, in metres.
 */
typedef struct {
  /**
   * @brief Its name, by which it is known: the aircraft of a pilot's published skin, which is
   * `<name>/<livery>`. Its file is `models/aircraft/<name>/aircraft.json`.
   */
  char name[MAX_QPATH];

  /**
   * @brief Its model's directory under `models/aircraft`, which holds its model, its liveries and
   * its other media, and which another aircraft may share. Empty, it is its name; use
   * `Pm_AircraftModel`.
   */
  char model[MAX_QPATH];

  /**
   * @brief Its name as its pilots knew it, for menus.
   */
  char title[MAX_QPATH];

  /**
   * @brief The side that flew it, which alone may fly it in team play.
   */
  PMoveFaction faction;

  /**
   * @brief Its mass, in kilograms, loaded. This is the mass that its drag, lift and power were
   * fitted at; it flies at the mass of what it carries, `Pm_AircraftMass`.
   */
  float mass;

  /**
   * @brief Its mass, in kilograms, empty of crew, fuel, bullets and bombs.
   */
  float emptyMass;

  /**
   * @brief Its crew, each of whom weighs `PM_CREW_MASS`.
   */
  int32_t crew;

  /**
   * @brief The bullets in each of its guns, and the mass of each bomb, in kilograms.
   */
  int32_t bullets;
  float bombMass;

  /**
   * @brief The area of its wings, in square metres.
   */
  float wingArea;

  /**
   * @brief Its bounds.
   */
  Box3 bounds;

  /**
   * @brief True if it has flaps.
   */
  bool flaps;

  /**
   * @brief Its engine.
   */
  PMoveEngineType engine;

  /**
   * @brief Its engine, as its file describes it, from which its kind, its speeds, its temperatures,
   * its carburettor and its full throttle height are copied here.
   */
  const PMoveEngine *powerplant;

  /**
   * @brief True if its carburettor sets its own mixture, so that its pilot has no lever to work: the
   * engine always runs at the ideal mixture, whatever the controls say, starting included. The
   * Mercedes D.III family of the Central Powers' inline engines had one. Every rotary, and every
   * Entente engine, has a lever, which is the default: a pilot trims a rotary's fuel constantly.
   */
  bool autoMixture;

  /**
   * @brief Its engine's rated power, in kilowatts, at sea level.
   */
  float power;

  /**
   * @brief The altitude, in metres, to which its engine holds its power, or 0 for an ordinary
   * engine, whose power falls off with the air's density from sea level. An engine with one is
   * over-compressed, as the BMW IIIa was: it has an altitude throttle, its Hoehengas, an extra air
   * valve that brought in two more carburettor barrels beside the main throttle's three. With its
   * fuel jets fixed, opening it leans the mixture. It is worked on the mixture lever, as the flight
   * simulations do: the lever's ideal setting falls from the richest, with the valve closed, to
   * a lean setting, wide open, at this altitude, a quarter of the way in each quarter of it. Opened early,
   * it detonates; see `Pm_Detonation`.
   */
  float fullThrottleHeight;

  /**
   * @brief Its engine's speed, in revolutions per minute, at full throttle in level flight at its
   * maximum speed.
   */
  float rpm;

  /**
   * @brief The fastest its engine turns safely, in revolutions per minute.
   */
  float rpmMax;

  /**
   * @brief The range of its engine's temperature, in degrees Celsius, in which it runs best: its
   * coolant's, or a rotary's cylinders'.
   */
  float temperatureMin, temperatureMax;

  /**
   * @brief Its fuel, in litres.
   */
  float fuel;

  /**
   * @brief Its stalling speed, in metres per second, power off, at sea level.
   */
  float stallSpeed;

  /**
   * @brief Its maximum speed, in metres per second, in level flight at sea level.
   */
  float maxSpeed;

  /**
   * @brief Its best rate of climb, in metres per second, at sea level.
   */
  float climbRate;

  /**
   * @brief The speed at which it climbs best, in metres per second.
   */
  float climbSpeed;

  /**
   * @brief The speed it must never exceed, in metres per second, beyond which it comes apart.
   */
  float vne;

  /**
   * @brief Its rates of roll, pitch and yaw, in degrees per second, its controls fully deflected
   * and with the air to move them.
   */
  float rollRate, pitchRate, yawRate;

  /**
   * @brief The load factor it is built to, in g.
   */
  float gLimit;

  /**
   * @brief The rate of descent, in metres per second, that its landing gear survives.
   */
  float crashSpeed;

  /**
   * @brief The lowest points of its main wheels and of its tail skid, on its centre line, which it
   * rests on, measured from its model.
   */
  Vec3 wheels, skid;

  /**
   * @brief The distance, in metres, between the middles of its outermost main wheels, measured from
   * its model: it stands on a wheel either side, half this from its centre line.
   */
  float track;

  /**
   * @brief Its propellers, one on each of its engines. Its engines are as one: together they make
   * its power, at one speed.
   */
  PMovePropeller propellers[MAX_AIRCRAFT_PROPELLERS];
  int32_t numPropellers;

  /**
   * @brief Its guns' muzzles, and the guns.
   */
  Vec3 guns[MAX_AIRCRAFT_GUNS];
  const PMoveGun *gunTypes[MAX_AIRCRAFT_GUNS];

  /**
   * @brief The count of its guns.
   */
  int32_t numGuns;

  /**
   * @brief Its flexible guns, which its crew work, and their count.
   */
  PMoveMount mounts[MAX_AIRCRAFT_MOUNTS];
  int32_t numMounts;

  /**
   * @brief The bombs it carries: a bomber's load, a few light bombs for the fighters that carried
   * them, or none for those that didn't.
   */
  int32_t maxBombs;

  /**
   * @brief Its parts, which an attack may strike, each a box and what it is.
   */
  Box3 hitBoxes[MAX_AIRCRAFT_HIT_BOXES];
  PMoveZone hitZones[MAX_AIRCRAFT_HIT_BOXES];

  /**
   * @brief The count of its parts' boxes.
   */
  int32_t numHitBoxes;

  /**
   * @brief Its maximum lift coefficient, solved from its stalling speed.
   */
  float liftMax;

  /**
   * @brief Its wing's angle of attack, in radians, at which it stalls.
   */
  float stallAngle;

  /**
   * @brief The angle of attack, in radians, at which its tailplane holds the nose, hands off, at
   * speed: PM_TRIM_ANGLE, or more if it could not reach the speed at which that carries its weight.
   * And the angle it holds the nose up to, with the stick centred on the ground, the air too slow
   * for its wing to carry its weight at the least, so that the centred stick flies it off at
   * PM_TRIM_SPEED times its stalling speed.
   */
  float trimAngle, takeoffAngle;

  /**
   * @brief Its pitch, in degrees, nose up, at rest on its wheels and its tail skid: its three-point
   * attitude. Solved from them.
   */
  float groundPitch;

  /**
   * @brief Its drag coefficient at zero lift, and its induced drag factor, solved from its
   * maximum speed and its climb.
   */
  float dragZero, dragInduced;

  /**
   * @brief Its reach: the farthest any of its parts is from its middle, so that a cube twice
   * as wide about it encloses it at any attitude. Solved from its parts.
   */
  float radius;

  /**
   * @brief The corners of its parts that reach farthest, its noses, its wingtips and its tail, and
   * its propellers' hubs, which strike the world before the rest of it. Solved from its parts.
   */
  Vec3 extremities[MAX_AIRCRAFT_EXTREMITIES];
  int32_t numExtremities;
} PMoveAircraft;

/**
 * @brief Solves the aircraft's coefficients from its spec sheet. Its stalling speed sets its
 * maximum lift. Its drag is solved so that, at full power at sea level, thrust meets drag at its
 * maximum speed, and the power to spare at its best climbing speed lifts it at its best climb.
 */
void Pm_InitAircraft(PMoveAircraft *a);

/**
 * @return The roster's aircraft at the index, or its first if there is none. See `Pm_LoadAircraft`.
 */
const PMoveAircraft *Pm_Aircraft(int32_t index);

/**
 * @return The aircraft's model directory under `models/aircraft`, in which every path to its media
 * is built: its model, its parts, its liveries. It is its name, unless it shares another's model.
 */
const char *Pm_AircraftModel(const PMoveAircraft *aircraft);

/**
 * @return The aircraft's mass, in kilograms, with its crew, the fuel in litres, the bullets and the
 * bombs that it carries.
 */
float Pm_AircraftMass(const PMoveAircraft *a, float fuel, int32_t bullets, int32_t bombs);

/**
 * @return The index of the aircraft named, or 0, the first, if none is.
 */
int32_t Pm_AircraftIndex(const char *name);

/**
 * @return The count of aircraft.
 */
int32_t Pm_NumAircraft(void);

/**
 * @return True if a pilot of the team may fly the aircraft: in team play, only one their own side
 * flew, the Entente for the first team and the Central Powers for the second. Outside team play,
 * `team` is `TEAM_NONE`.
 */
bool Pm_AircraftAllowed(int32_t index, int32_t team);

/**
 * @return True if an aerodrome that keeps `kept`, the names of its aircraft separated by spaces, keeps
 * the aircraft: one it names, or any, for an aerodrome that names none.
 */
bool Pm_AircraftKept(const char *kept, int32_t index);

/**
 * @return The controls that the command carries.
 */
PMoveControls Pm_Controls(const PMoveCmd *cmd);

/**
 * @brief Writes the controls into the command.
 */
void Pm_EncodeControls(const PMoveControls *controls, PMoveCmd *cmd);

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
 * @return The aircraft's wingspan, in metres, from its farthest wingtip to its other.
 */
float Pm_Wingspan(const PMoveAircraft *a);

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
 * @return The deflections of the elevator, the ailerons and the rudder that the last `Pm_Move`
 * flew, from -1 to 1: the command's, as the auto-level and the pilot's wounds changed them, and
 * zero if the aircraft flew none, as a wreck. Other levers are not carried.
 */
PMoveControls Pm_FlownControls(void);

/**
 * @brief The control surfaces an aircraft has lost, shot or torn away, and the structures it has
 * broken up into, as a mask. A wing that separates takes its ailerons with it, and the tail its
 * elevator and rudder, so a broken structure's surfaces are lost as well.
 */
typedef enum {
  PM_LOST_ELEVATOR = 1 << 0,
  PM_LOST_AILERONS = 1 << 1,
  PM_LOST_RUDDER = 1 << 2,

  /**
   * @brief The left wings, all of them on a biplane or a triplane, the right wings, and the tail:
   * the fin and the tailplane, with the rear fuselage that carries them.
   */
  PM_LOST_WING_LEFT = 1 << 3,
  PM_LOST_WING_RIGHT = 1 << 4,
  PM_LOST_TAIL = 1 << 5,
} PMoveLostSurfaces;

/**
 * @brief What an aircraft's loss of its surfaces and structures leaves of it: the surfaces that the
 * structures carried are lost too.
 * @return The lost mask, with the surfaces that its structures carry.
 */
int32_t Pm_LostWithStructures(int32_t lost);

/**
 * @return The aircraft's entity data, which other clients draw and sound it by: its elevator, its
 * ailerons and its rudder, each eight signed bits of its deflection, to a 123rd, or a value below -123,
 * which no deflection is, if it is lost; and its engine's speed, eight bits of tens of rpm.
 * A broken structure is told in the same bits as the surfaces that go with it: a tail as -127 in
 * the elevator's, a left wing as -127 in the ailerons', a right wing as -126, and both as -125.
 * Which aircraft it is, is its pilot's published skin.
 */
uint32_t Pm_PackAircraftData(const PMoveControls *controls, float rpm, int32_t lost);

/**
 * @brief Reads an aircraft's entity data into the deflections of its controls, a lost surface's none,
 * its engine's speed, in rpm, and the surfaces and structures it has lost.
 */
void Pm_UnpackAircraftData(uint32_t data, PMoveControls *controls, float *rpm, int32_t *lost);

/**
 * @return The density of the air at the altitude, in metres, as a fraction of that at sea level.
 */
float Pm_AirDensity(float altitude);

/**
 * @brief The wind of a level. It is the same on the server and the clients, which send it through
 * `CS_WIND`, so that their moves agree. Calm, all zero, is the default and changes nothing.
 */
typedef struct {

  /**
   * @brief The mean speed, in metres per second, of the wind at `PM_WIND_REFERENCE_HEIGHT` above the
   * ground. It is stronger with height, as `Pm_WindAt` describes.
   */
  float speed;

  /**
   * @brief The angle that the wind blows toward, in degrees of yaw, as an entity's `angle` is: 0 is
   * east, 90 is north.
   */
  float angle;

  /**
   * @brief The peak, in metres per second, of the gusts that rise above and fall below the mean
   * speed: fronts some hundreds of metres across, which the wind carries along.
   */
  float gust;

  /**
   * @brief The peak, in metres per second, of the low-level turbulence, the eddies of the air near
   * the ground, about a hundred metres across, which die away with height.
   */
  float turbulence;
} PMoveWind;

/**
 * @brief The height above the ground, in metres, at which `PMoveWind::speed` is measured.
 */
#define PM_WIND_REFERENCE_HEIGHT 10.f

/**
 * @brief Sets the wind that every move flies through. Calm is `(PMoveWind) { 0 }`.
 */
void Pm_SetWind(const PMoveWind *wind);

/**
 * @return The wind that moves fly through.
 */
const PMoveWind *Pm_GetWind(void);

/**
 * @brief Sets the time, in milliseconds, that gusts and turbulence are read at. The game sets it to
 * the level's time, and the client game to the client's, before it moves.
 */
void Pm_SetWindTime(uint32_t time);

/**
 * @return The velocity of the air, in metres per second, at the origin and the height above the
 * ground. It is a deterministic function of the wind, the time `Pm_SetWindTime` set, and the
 * position: no random state, so that the client's prediction agrees with the server's move. Its
 * speed grows with the height by a power law, and gusts and turbulence ride on it, as a pattern in
 * the air that the wind carries and that changes only slowly: an aircraft meets them as it flies
 * through them, and the time matters little, so a client a frame behind the server reads the same.
 */
Vec3 Pm_WindAt(const Vec3 origin, float height);

/**
 * @return The mixture the aircraft's engine runs best on at the altitude, in metres. For an engine
 * with a full-throttle height, the lever is its altitude throttle's, closed at the lever's richest
 * and opened as it leans, to .3 below that at the height.
 */
float Pm_IdealMixture(const PMoveAircraft *aircraft, float altitude);

/**
 * @return The mixture the aircraft's engine runs on: the controls' lever, or for an aircraft whose
 * carburettor sets its own, the ideal at the altitude, whatever the lever says.
 */
float Pm_Mixture(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude);

/**
 * @return The fraction of the engine's best power that its mixture delivers at the altitude, or
 * 0 if it is so lean or so rich that the engine stops.
 */
float Pm_MixtureEfficiency(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude);

/**
 * @return How hard the engine detonates, from 0 to 1: an engine with an altitude throttle, its
 * throttle open, whose lever is leaner than the altitude's ideal by more than the margin that
 * its cylinders stand, because the valve was opened below the height that its thinner air asks
 * for. It costs the engine power, and wears it.
 */
float Pm_Detonation(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude);

/**
 * @return True if the aircraft's engine fires for the command's buttons: its magnetos are on, and its
 * blip switch, if it has one, is not held.
 */
bool Pm_Ignition(const PMoveAircraft *aircraft, uint8_t buttons);

/**
 * @return True if the controls would catch an engine that has stopped, or is only windmilling: some
 * throttle is open, and the mixture is one the engine can fire on, which is a narrower range than
 * the one it holds firing on. An engine that fires already keeps firing for as long as the mixture
 * has any efficiency at all, however little throttle it has.
 */
bool Pm_EngineCatches(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude);

/**
 * @return The fraction of its rated power that the engine delivers to the propeller, by its
 * condition, from `STAT_ENGINE_POWER`, the throttle, the mixture and the altitude. An ordinary
 * engine's falls with the density of the air; one with a full-throttle height holds, and a little
 * more, to it, and falls from there.
 */
float Pm_EngineOutput(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude, float condition);

/**
 * @brief Moves a projectile for the time, in seconds: it falls, and the air slows it by its drag,
 * per metre it flies. The game and the client game move each bullet alike, so that one strikes
 * where the other draws it.
 */
void Pm_ProjectileMove(Vec3 *origin, Vec3 *velocity, float drag, float seconds);

/**
 * @brief As `Pm_ProjectileMove`, for a projectile that the wind carries: its drag acts on its velocity
 * relative to the air, so that it settles to drift with the wind, as a bomb or a flare does. Bullets
 * do not drift, too little at these ranges to matter, and are moved by `Pm_ProjectileMove`.
 */
void Pm_ProjectileMoveInAir(Vec3 *origin, Vec3 *velocity, float drag, float seconds, const Vec3 wind);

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
 * @brief Flies a wreck for `dt` seconds: the move, whose state is the aircraft's, is flown with the
 * controls stuck as given, and the buttons, of which only the ignition's carry, as an aircraft's is.
 * No pilot works them, and no aid does. The move's statistics must give a pilot who is whole, whose
 * hand is on the stick, and its aircraft's engine and surfaces as they were.
 */
void Pm_FlyWreck(PMove *move, const PMoveControls *controls, uint8_t buttons, float dt);

/**
 * @return The thrust, in newtons, of the propeller driven at the fraction of its engine's rated
 * power, at the airspeed. A fixed-pitch propeller is pitched for its aircraft's maximum speed,
 * where it turns PM_PROPELLER_EFFICIENCY of the power into thrust. Slower, it slips, so that its
 * thrust grows to twice that, standing still, and by PM_STATIC_THRUST more, falling away to none at
 * the aircraft's climbing speed, which a take-off wants. A counter-rotary's slower, larger propeller
 * slips less between the two, and keeps more of its power in the climb.
 */
float Pm_Thrust(const PMoveAircraft *aircraft, float output, float speed);

/**
 * @return The speed, in revolutions per minute, that the engine settles to at the throttle and
 * the airspeed, the propeller driven by the engine's output and by the air. A dive at full throttle
 * overspeeds it. One whose ignition is cut windmills, as fast as the air drives it.
 */
float Pm_EngineRpm(const PMoveAircraft *aircraft, bool running, float output, float speed);

/**
 * @return The engine's speed, in revolutions per minute, after `dt` seconds of turning from `rpm`
 * toward the speed that Pm_EngineRpm settles it to. The engine, its propeller and a rotary's
 * spinning cylinders have their inertia, which the propeller's drag and the engine's friction turn:
 * an engine whose ignition is cut slows over seconds, a rotary the most gently, windmilling in
 * flight and running down on the ground, and catches again where it has slowed to.
 */
float Pm_EngineSpool(const PMoveAircraft *aircraft, float rpm, bool running, float output, float speed, float dt);

/**
 * @brief The torque, in newton metres, of a propeller turned at a power, per newton of the aircraft's
 * weight and per metre of arm, that a pilot feels as the strongest of a fighter's: the Camel's, at
 * full power. The torque of an aircraft is given in units of it, so that 1 is a Camel's.
 */
#define PM_TORQUE_UNIT .1f

/**
 * @return The torque reaction of the aircraft's propellers at the fraction of its engines' rated
 * power, in units of a Camel's at full power, which is 1. Positive for propellers that turn clockwise
 * as the pilot sees them, which roll the aircraft to the left; negative for the other way. The
 * propellers of a multi-engine aircraft share its power, so those that turn opposite ways cancel.
 */
float Pm_PropellerTorque(const PMoveAircraft *aircraft, float output);

/**
 * @return The gyroscopic coupling of the aircraft's engine, in units of a Camel's, which is 1:
 * positive when the engine turns clockwise as the pilot sees it, which yaws the nose to the right as
 * it pitches up and pitches it down as it yaws to the right; negative the other way. Only a rotary
 * engine, whose cylinders and crankcase turn with the propeller, has any: the rpm is the engine's
 * speed in revolutions per minute.
 */
float Pm_EngineGyro(const PMoveAircraft *aircraft, float rpm);

/**
 * @brief The kite balloons that the maps hang over the lines. The envelope is 28 m by 9 m, its model's
 * origin is its middle, and its basket hangs 9 m beneath: the tether is made fast to a ring 11.4 m
 * below that point, which the client game draws the cable from.
 */
#define PM_BALLOON_TETHER_DEPTH 11.4f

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
 * @return The point, in the world, that the tether is made fast to under a balloon at the origin and
 * the angles.
 */
Vec3 Pm_BalloonTether(const Vec3 origin, const Vec3 angles);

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
 * balloon, or -1 if none is above zero. The first wins a tie.
 */
int32_t Pm_BalloonCredit(const float *harm, int32_t count);
