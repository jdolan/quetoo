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
 * @brief The world units in a metre, which aces builds its world to: a unit is a metre. The client
 * game reads it as its scale (`cgameUnitsPerMetre`), from which the sound stage, the grass and the
 * head's tracking follow. A map built to it also names its own `trace_epsilon`, which is compiled
 * into the map and is not derived from this.
 */
#define ACES_UNITS_PER_METRE 1.f

/**
 * @brief Gravity, in metres per second squared, which the spec sheets are fitted under.
 */
#define PM_GRAVITY 10.f

/**
 * @brief The density of air at sea level, kg/m^3.
 */
#define PM_AIR_DENSITY 1.225f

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
 * @brief The angle of attack, a fraction of the stalling angle, at which the elevator holds the nose
 * at most, short of the last of its travel, and the angle at which it holds it fully back, past where
 * the wing's lift peaks, so that an aircraft pulled hard enough rides over the top of its lift and
 * stalls. The last of the travel, from PM_ELEVATOR_OVER_START of it, takes the nose over the top.
 */
#define PM_ELEVATOR_STALL 1.25f
#define PM_ELEVATOR_OVER 1.5f
#define PM_ELEVATOR_OVER_START .8f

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
 * rudder only as far as their health allows, which a light wound costs little of, and a grave one most.
 */
#define PM_PILOT_HEALTH 100.f

/**
 * @brief A bullet's speed, in metres per second, leaving the muzzle, as a .303's; the drag, per
 * metre it flies, that slows it to three quarters of that in 300 m; and how long, in milliseconds,
 * it flies before it is spent.
 */
#define PM_BULLET_SPEED 744.f
#define PM_BULLET_DRAG .00095f
#define PM_BULLET_LIFE 3000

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
 * @brief The second guns' trigger, held as the first guns' is, which fires the guns an aircraft
 * carries apart from its first (`"trigger": 2`); and the buttons that release a bomb and fire a
 * flare, one each press. The first two take the bits of Quetoo's walk and grapple's hook, which the
 * flight model does not read.
 */
#define BUTTON_ATTACK2 (1 << 1)
#define BUTTON_ATTACK3 (1 << 2)
#define BUTTON_ATTACK4 (1 << 4)

/**
 * @brief Set while the pilot holds a rotary engine's blip switch, which interrupts its ignition
 * circuit, the magnetos still on: it delivers no power while held, and catches again as it is let
 * go. An engine with a throttle has no blip switch, and ignores it.
 */
#define BUTTON_BLIP (1 << 6)

/**
 * @brief Set in every command that carries an aircraft's controls, which `Pm_EncodeControls` writes
 * into its angles and movement, and sets. A command without it carries the view's angles: a
 * client's, sent before it knew that it flew, whose yaw would read as an open throttle.
 * `Pm_Controls` reads it as no hand on the stick or the levers.
 */
#define BUTTON_CONTROLS (1 << 7)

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
 * @brief Where an engine's exhaust leaves its cowling, so that its trail starts there, and turns
 * about its propeller's axis as the slipstream does.
 */
typedef enum {
  /**
   * @brief From the bottom of its cowling, which a rotary's is open at, to let its exhaust and its oil out.
   */
  PM_EXHAUST_BOTTOM,

  /**
   * @brief From its right side, as a straight engine's manifold does, such as the Mercedes'.
   */
  PM_EXHAUST_RIGHT,

  /**
   * @brief From both its sides, as a vee engine's banks do, such as the Hispano-Suiza's.
   */
  PM_EXHAUST_SIDES,
} PMoveExhaust;

/**
 * @brief The teams of the war, which fly their own aircraft: the Entente for team 1, and the
 * Central Powers for team 2.
 */
typedef enum {
  PM_FACTION_ENTENTE = 1,
  PM_FACTION_CENTRAL,
} PMoveFaction;

/**
 * @brief The nations of the war whose pilots flew an aircraft: those of the Entente, then those of
 * the Central Powers.
 */
typedef enum {
  PM_NATION_BRITAIN,
  PM_NATION_FRANCE,
  PM_NATION_USA,
  PM_NATION_ITALY,
  PM_NATION_GERMANY,
  PM_NATION_AUSTRIA_HUNGARY,

  PM_NUM_NATIONS
} PMoveNation;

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
   * @brief An airship's hull, which its gas fills: a bullet through it lets gas out. Its sections are the
   * eighths of the aircraft's `bounds` along its length, not boxes of their own.
   */
  PM_ZONE_GAS,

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
 * @brief The propellers an aircraft may have: six, as an L 30 Zeppelin has, and the Staaken's four.
 */
#define MAX_AIRCRAFT_PROPELLERS 6

/**
 * @brief The seats an aircraft may have: its pilot's, and its observers' and gunners'.
 */
#define MAX_AIRCRAFT_SEATS 4

/**
 * @brief The bomb loads an aircraft may offer: each of its `bombLoads`, whole and halved.
 */
#define MAX_AIRCRAFT_BOMB_LOADS 8

/**
 * @brief A type of bomb that the aircraft of the war dropped. `name` is the type's name in an
 * aircraft's `bombLoads`, and `title` is how the respawn menu shows it. `mass` is its actual mass, in
 * kilograms, which is not always its nominal one: the 20 lb Cooper weighed 24 lb. Its blast and its
 * size grow from the Cooper's with its mass, by `Pm_BombScale`.
 */
typedef struct {
  const char *name;
  const char *title;
  float mass;
} PMoveBomb;

/**
 * @brief A load of bombs that an aircraft may carry: `count` of one type.
 */
typedef struct {
  const PMoveBomb *bomb;
  int32_t count;
} PMoveBombLoad;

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
   * @brief Where its exhaust leaves its cowling: by default, a rotary's from the bottom, and an inline's
   * from the right.
   */
  PMoveExhaust exhaust;

  /**
   * @brief Its speeds, its temperatures, its carburettor and its full throttle height, as
   * `PMoveAircraft` documents them.
   */
  float rpm, rpmMax;
  float temperatureMin, temperatureMax;
  bool autoMixture;
  float fullThrottleHeight;

  /**
   * @brief The speed of its propeller, as a share of its own: 1 for one that drives its propeller
   * directly, and less for one geared down to it, whose propeller's torque, which its airframe bears,
   * is the greater by as much.
   */
  float reduction;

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
 * @brief The most rectangles of the sky that a mount's own aircraft may hide from it.
 */
#define PM_MAX_MOUNT_MASKS 4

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
   * @brief The seat of the crewman who works it, or 0, the pilot's, for the nearest within his reach of the muzzle.
   */
  int32_t seat;

  /**
   * @brief The least and the greatest bearing, in degrees from the nose, 0 to 180, to either side,
   * and the lowest and highest elevation, in degrees, the gun may fire at.
   */
  float bearingMin, bearingMax;
  float elevationMin, elevationMax;

  /**
   * @brief What its own aircraft hides from it within those spans, each a rectangle of bearing and elevation:
   * its bearing's least and greatest, then its elevation's. The gun does not fire into one, whichever the
   * spans say, as a tail or a nacelle stands in its way. There are few, and none is common.
   */
  float masks[PM_MAX_MOUNT_MASKS][4];
  int32_t numMasks;

  /**
   * @brief The gun.
   */
  const PMoveGun *gunType;

  /**
   * @brief The gun that the client game draws in the gunner's hands, its model in the aircraft's model's
   * directory, and the post it turns on, or both empty where the airframe holds its gun. Their origin is
   * the gunner's grip, `PM_GUNNER_GRIP` from his seat, and their axes his, at `PM_WEAPON_UNITS` to the
   * metre, as the pilot model's tag that they hang on.
   */
  char weapon[MAX_QPATH], post[MAX_QPATH];

  /**
   * @brief Where the drawn gun's muzzle is, and the pivot that it tips about, on its post, from the grip
   * as he holds it level, in metres, in the gunner's axes: forward, left and up.
   */
  Vec3 tip, pivot;

  /**
   * @brief How the drawn gun hangs when its gunner lets it go, killed: the elevation it droops to, and how
   * far it swings on its pivot, in degrees left of the way he faced, clear of him and his airframe.
   */
  float hangElevation, hangSwing;
} PMoveMount;

/**
 * @brief Where a standing gunner holds his gun's trigger, from his seat, in metres, in his own axes,
 * forward, left and up, which he turns with: where `pilot_figure.py` puts the pilot model's
 * `tag_weapon`.
 */
#define PM_GUNNER_GRIP MakeVec3(.15f, 0.f, .58f)

/**
 * @brief The units to the metre of a gun's model, as the pilot model's.
 */
#define PM_WEAPON_UNITS 64.f

/**
 * @brief How a crewman is drawn at his seat: seated, the pilot model's crouch (`ANIM_LEGS_IDLECR`),
 * or standing, its stand (`ANIM_LEGS_IDLE`), as a gunner at a ring mount stood to his gun.
 */
typedef enum {
  PM_STANCE_SEATED,
  PM_STANCE_STANDING,
} PMoveStance;

/**
 * @brief A seat, in which one of an aircraft's crew sits, or before which he stands: where the pilot
 * model is drawn, its origin at the seat, in the aircraft's space, facing its nose. Standing, he stands
 * on a floor below the seat, as the pilot model's standing frames have him.
 */
typedef struct {
  Vec3 origin;

  /**
   * @brief Whether its crewman sits or stands, `"stance": "seated"` (the default) or `"standing"`.
   */
  PMoveStance stance;
} PMoveSeat;

/**
 * @brief An aircraft: the spec sheet the flight model is fitted to, its parts, and the
 * coefficients solved from it. Its space is that of its model: forward, left and up from its
 * middle, in metres.
 */
typedef struct {
  /**
   * @brief Its name, by which it is known: the aircraft of a pilot's `aircraft`, and of their
   * published client info, which is `<name>/<livery>`. Its file is
   * `models/aircraft/<name>/aircraft.json`.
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
   * @brief The team that flew it, which alone may fly it in team play.
   */
  PMoveFaction faction;

  /**
   * @brief The nation that built it, whose team is its `faction`, and whose units its instruments read.
   */
  PMoveNation nation;

  /**
   * @brief The nations that flew it, its builder among them: a bit for each, by its `PMoveNation`.
   */
  uint32_t nations;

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
   * @brief Whether it is a two-seater that was flown as a fighter, as the Strutter was, which a bot flies as it does
   * a single-seater: banked as steeply, and chasing as one does, its gunner no more than a bonus. False for the rest.
   */
  bool heavyFighter;

  /**
   * @brief The bullets in each of its guns.
   */
  int32_t bullets;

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
   * @brief Its service ceiling, in metres: the height at which, at full throttle and its climbing
   * speed, it climbs no faster than PM_SERVICE_CLIMB. Zero, its engine loses its power to the
   * thinning air as the density law has it, and its ceiling is what follows from that.
   */
  float ceiling;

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
   * @brief How many times as much gunfire as a Sopwith Camel's the aircraft itself takes: its airframe to break up,
   * its control surfaces and its engine's health to fail, and its engine to catch fire, though never the man in it.
   * Its structure's strength against bullets, by how it was built and how it fared in the war, and by its size.
   * Published for none; each is a judgement, and `aircraft.json` gives its grounds.
   */
  float robustness;

  /**
   * @brief How many pilots sit at its controls, one for each box of its pilot's zone: when one is struck, another
   * takes the controls, and a bullet through the cabin kills the last of them only after each has taken their share.
   */
  int32_t pilots;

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
   * @brief The angle, in degrees, at which its wing is rigged to its model's fore-and-aft axis, its
   * rigging's angle of incidence: the angle of attack its wing meets the air at, less the attitude
   * that the air meets its fuselage at. It rests on its wheels and skid at this more than its
   * three-point attitude, and flies with its fuselage this much flatter. 0 where the model's axis
   * stands for its wing's, as it does for the fleet's.
   */
  float incidence;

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
   * @brief The trigger each of its guns fires on: 1, the first, `BUTTON_ATTACK`, which its bots
   * fire too, or 2, `BUTTON_ATTACK2`, for a gun it carries apart from those, as the Bristol Scout's
   * side Lewis.
   */
  int32_t gunTriggers[MAX_AIRCRAFT_GUNS];

  /**
   * @brief The way each of its guns points, along the nose, to the left and up, a unit vector; or
   * zero, for a gun that is converged on its nose's line, `PM_GUN_CONVERGENCE` ahead. One mounted at
   * an angle, to fire past its propeller rather than through it, fires along the angle.
   */
  Vec3 gunDirections[MAX_AIRCRAFT_GUNS];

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
   * @brief Its seats, and their count, no more than its crew: the first is its pilot's, from which it
   * is flown and its cockpit is seen, and the rest are its observers' and gunners'.
   */
  PMoveSeat seats[MAX_AIRCRAFT_SEATS];
  int32_t numSeats;

  /**
   * @brief The loads of bombs it may carry, and their count: a bomber's, a few light bombs for the
   * fighters that carried them, or none for those that didn't. Each load its `bombLoads` names is
   * followed by its half, of half as many bombs, unless it has but one. The first load is the one that
   * a bot flies with.
   */
  PMoveBombLoad bombLoads[MAX_AIRCRAFT_BOMB_LOADS];
  int32_t numBombLoads;

  /**
   * @brief Where its bomb sight is, in its space, which a level bomber's aimer looks through, beneath its
   * floor, at where its bombs will fall; and whether it has one.
   */
  Vec3 bombSight;
  bool hasBombSight;

  /**
   * @brief Whether it is an airship, which the air holds up and does not fly, and which the gas does:
   * its volume, in cubic metres, and the lift of a cubic metre of it, in kilograms at sea level, which
   * is 1.16 of hydrogen. It has no wing, no stall and no ground, and `wheels`, `skid`, `stallSpeed`,
   * `climbRate` and the rest of what an aeroplane is fitted by it leaves as they are.
   */
  bool airship;
  float gasVolume, gasLift;

  /**
   * @brief How many of its propellers lay a wake down: all of them, but for an airship's, which lay none, as no one
   * is near.
   */
  int32_t numWakers;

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
   * @brief The share more thrust that its propeller gives at its climbing speed than a fixed pitch
   * propeller pitched for its maximum speed does: none, unless its climb asks more of the propeller
   * than a wing leaves it, with no less induced drag than PM_DRAG_INDUCED_MIN, when it is solved from
   * its climb, as a propeller whose pitch suits the climb better. See `Pm_Thrust`.
   */
  float propellerClimb;

  /**
   * @brief The share of an ordinary engine's loss of power to the thinning air that its engine
   * suffers, above its full-throttle height: solved from its ceiling, or 1 if it has none. Less than
   * 1, it holds its power with the height better than the density law has it; more, worse.
   */
  float powerLapse;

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
 * @brief The rate of climb, in metres per second, at which an aircraft is at its service ceiling.
 */
#define PM_SERVICE_CLIMB .5f

/**
 * @brief The least induced drag factor that the fit leaves a wing: about half of what a fighter's wing
 * has by its span and its area, at the efficiency of a biplane's cell, and about the Camel's, which was
 * fitted to turn with the Dr.I. A climb that would leave a wing less is its propeller's.
 */
#define PM_DRAG_INDUCED_MIN .05f

/**
 * @brief Solves the aircraft's coefficients from its spec sheet. Its stalling speed sets its
 * maximum lift. Its drag is solved so that, at full power at sea level, thrust meets drag at its
 * maximum speed, and the power to spare at its best climbing speed lifts it at its best climb. If
 * that climb leaves its wing less induced drag than PM_DRAG_INDUCED_MIN, its propeller is credited
 * with it instead, as one that suits the climb. And its engine's loss of power with the height is
 * solved from its ceiling, so that it climbs PM_SERVICE_CLIMB there.
 */
void Pm_InitAircraft(PMoveAircraft *a);

/**
 * @return The rate, in metres per second, at which the aircraft climbs, flying steadily at the
 * altitude and the airspeed, its throttle at `throttle` and its engine at `condition` of its power,
 * its mixture right for the height and its radiator open: its power to spare, over its weight. Less
 * than nothing, it can not hold its height there.
 */
float Pm_ClimbRate(const PMoveAircraft *a, float altitude, float airspeed, float throttle, float condition);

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
 * @return The roster's aircraft at the index, or its first if there is none. See `Pm_LoadAircraft`.
 */
const PMoveAircraft *Pm_Aircraft(int32_t index);

/**
 * @return The nation's name, as an aircraft's `nations` spells it: `britain`, `france`, `usa`,
 * `italy`, `germany` or `austria-hungary`.
 */
const char *Pm_NationName(PMoveNation nation);

/**
 * @return The aircraft's model directory under `models/aircraft`, in which every path to its media
 * is built: its model, its parts, its liveries. It is its name, unless it shares another's model.
 */
const char *Pm_AircraftModel(const PMoveAircraft *aircraft);

/**
 * @return The index of the aircraft named, or 0, the first, if none is.
 */
int32_t Pm_AircraftIndex(const char *name);

/**
 * @return The count of aircraft.
 */
int32_t Pm_NumAircraft(void);

/**
 * @return The type of bomb at the index, or the first, the 20 lb Cooper, if there is none.
 */
const PMoveBomb *Pm_Bomb(int32_t index);

/**
 * @return The index of the type of bomb, by which an entity or an event names it.
 */
int32_t Pm_BombIndex(const PMoveBomb *bomb);

/**
 * @return The type of bomb named, or NULL if none is.
 */
const PMoveBomb *Pm_FindBomb(const char *name);

/**
 * @return The count of types of bomb.
 */
int32_t Pm_NumBombs(void);

/**
 * @return The size of the bomb against the 20 lb Cooper's: the cube root of its mass against the
 * Cooper's, as the reach of a blast grows with the cube root of its charge. Its blast reaches that much
 * farther, and it is drawn that much larger.
 */
float Pm_BombScale(const PMoveBomb *bomb);

/**
 * @return The most bombs of any of the aircraft's loads, or 0 for one that carries none.
 */
int32_t Pm_MaxBombs(const PMoveAircraft *a);

/**
 * @return True if the pilot may climb out of their aircraft unhurt: it is on the ground, and slower than 30 km/h.
 */
bool Pm_MayClimbOut(const PMoveState *state);

/**
 * @return True if a pilot of the team may fly the aircraft: in team play, only one their own team
 * flew, the Entente for the first team and the Central Powers for the second. Outside team play,
 * `team` is `TEAM_NONE`.
 */
bool Pm_AircraftAllowed(int32_t index, int32_t team);

/**
 * @return The box of an airship's gas, which its hull is cut into sections along: the gas hit box, and where it has
 * none its bounds. It is not the cars and propellers that hang from the gas, which its bounds take in, so the damage
 * on the server and the fire on the client cut the hull in the same places.
 */
Box3 Pm_AirshipGas(const PMoveAircraft *a);

/**
 * @brief What an aerodrome's `aircraft` key says in place of their names, to keep every aircraft of its team's.
 */
#define PM_AIRCRAFT_ALL "all"

/**
 * @return True if an aerodrome that keeps `kept`, the names of its aircraft separated by spaces or
 * `PM_AIRCRAFT_ALL`, keeps the aircraft. With no aerodrome to say, which is NULL or empty, any is kept.
 */
bool Pm_AircraftKept(const char *kept, int32_t index);

/**
 * @return The controls that the command carries: or, for one that carries none, without
 * `BUTTON_CONTROLS`, the stick, the rudder and every lever at nought.
 */
PMoveControls Pm_Controls(const PMoveCmd *cmd);

/**
 * @brief Writes the controls into the command, and marks it as carrying them, `BUTTON_CONTROLS`.
 */
void Pm_EncodeControls(const PMoveControls *controls, PMoveCmd *cmd);

/**
 * @brief The unit, in kilograms, in which an airship's mass is written to `STAT_MASS`, a 16 bit
 * number: 32 tonnes of it would not hold a Zeppelin's 43.
 */
#define PM_AIRSHIP_MASS_UNIT 2.f

/**
 * @brief How fast, in metres per second, an airship climbs at most, to the height at which its gas holds it, and how
 * much faster than that it falls, at the most, as its gas fails it, with none; how long, in seconds, it takes to settle to
 * that height; and how long to come to the vertical speed, and to the speed through the air, that it is asked.
 */
#define PM_AIRSHIP_CLIMB 3.f
#define PM_AIRSHIP_FALL 35.f
#define PM_AIRSHIP_SETTLE 60.f
#define PM_AIRSHIP_VERTICAL_LAG 10.f
#define PM_AIRSHIP_SPEED_LAG 20.f

/**
 * @brief How fast, in metres per second, its elevator climbs it at full flying speed, by the lift of its hull and fins, with
 * its nose raised, and the steepest it ever points, in degrees.
 */
#define PM_AIRSHIP_ELEVATOR 2.f
#define PM_AIRSHIP_PITCH 8.f

/**
 * @return The lift, in kilograms, of the airship's gas at the height, a fraction `gas` of it still held: the gas displaces
 * the air about it, which thins with the height, so that its lift does.
 */
float Pm_AirshipLift(const PMoveAircraft *a, float altitude, float gas);

/**
 * @return The height, in metres, at which the airship weighing `mass` kilograms neither rises nor
 * sinks, with a fraction `gas` of its gas: where its lift is its weight. Negative if it floats not
 * even at sea level, and `FLT_MAX` if it floats at any height.
 */
float Pm_AirshipHeight(const PMoveAircraft *a, float mass, float gas);

/**
 * @return The aircraft's wingspan, in metres, from its farthest wingtip to its other.
 */
float Pm_Wingspan(const PMoveAircraft *a);

/**
 * @return The deflections of the elevator, the ailerons and the rudder that the last `Pm_Move`
 * flew, from -1 to 1: the command's, as the auto-level and the pilot's wounds changed them, and
 * zero if the aircraft flew none, as a wreck. Other levers are not carried.
 */
PMoveControls Pm_FlownControls(void);

/**
 * @return The load factor, in g along the aircraft's up axis, that the last `Pm_Move` pulled: what its
 * air, its engine and the ground under it, but not its weight, accelerated it by, through the move. It
 * is 1 standing still or flying level, -1 flying level inverted, below zero whenever it is pushed over,
 * whichever way up it is, and 1 for a move that flew none.
 */
float Pm_LoadFactor(void);

/**
 * @brief The speed, in metres a second, of a crash above which the wreck burns and the fuel goes up in a fireball: about
 * 70 miles an hour. A slower one breaks the aircraft up, and throws dust, and burns only what was burning already.
 */
#define PM_CRASH_BURN_SPEED 31.f

/**
 * @return True if the last `Pm_Move` crashed the aircraft, which had not crashed as it began: the
 * move in which it struck the ground or the world. The game and the client game set off its crash by
 * it, where the move left it.
 * @param velocity If not `NULL`, receives the velocity it struck at, which the crash has taken from
 * it, or zero if it did not strike.
 */
bool Pm_Struck(Vec3 *velocity);

/**
 * @brief What the last `Pm_Move` did to the aircraft on the ground short of wrecking it: it landed hard, a wingtip or
 * its fuselage scraped along the ground, or its propeller struck it. A wreck is `Pm_Struck`'s.
 */
typedef enum {
  PM_MISHAP_GEAR = 1 << 0,
  PM_MISHAP_WINGTIP = 1 << 1,
  PM_MISHAP_PROPELLER = 1 << 2,
  PM_MISHAP_FUSELAGE = 1 << 3,
} PMoveMishap;

/**
 * @return The mishaps of the last `Pm_Move`, as `PMoveMishap`s, none for most moves.
 * @param landing If not `NULL`, receives how much harder than its landing gear takes it that the aircraft landed, in
 * crash speeds: 0 to 1, a landing at twice its crash speed wrecks it.
 * @param scrape If not `NULL`, receives how far, in metres, its wingtip or fuselage dragged along the ground.
 */
int32_t Pm_Mishap(float *landing, float *scrape);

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
 * Which aircraft it is, is its pilot's published client info.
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
 * ground: the level's, and no wake in it, which `Pm_WakeAt` describes and a move adds. It is a deterministic function of the wind, the time `Pm_SetWindTime` set, and the
 * position: no random state, so that the client's prediction agrees with the server's move. Its
 * speed grows with the height by a power law, and gusts and turbulence ride on it, as a pattern in
 * the air that the wind carries and that changes only slowly: an aircraft meets them as it flies
 * through them, and the time matters little, so a client a frame behind the server reads the same.
 */
Vec3 Pm_WindAt(const Vec3 origin, float height);

/**
 * @brief How long, in milliseconds, a wake lasts, and how long each of its segments is: a propeller's path, cut
 * into pieces that long. Its strength is nothing by the end of its life, and falls smoothly to it.
 */
#define PM_WAKE_LIFE 5000u
#define PM_WAKE_INTERVAL 1000u

/**
 * @brief The most wakes that the air holds at once, and the pieces that each is cut into to find its nearest point.
 */
#define PM_MAX_WAKES 768
#define PM_WAKE_PIECES 3

/**
 * @brief A wake: the air that a propeller threw, over a stretch of its path. It is laid down along the path from
 * `start`, at time `t0`, to `end`, at `t1`, and each piece of it then moves aft along `axis` by its own slipstream
 * as that slows, and with the wind, as it spreads and fades. A standing engine's wake has no path: its start is its end,
 * and the pieces laid down over its life are carried aft into a plume.
 */
typedef struct {

  /**
   * @brief Where the propeller's hub was, and the times in milliseconds that it was there: from `start` at `t0`,
   * to `end` at `t1`.
   */
  Vec3 start, end;
  uint32_t t0, t1;

  /**
   * @brief The unit vector that the aircraft pointed along, which the slipstream blows against.
   */
  Vec3 axis;

  /**
   * @brief The radius of the propeller's disc, in metres, the speed of its slipstream, in metres per second, and
   * the rate it spins at, in radians per second, as it was laid down.
   */
  float radius, speed, swirl;

  /**
   * @brief The client whose aircraft left it, which never feels it, or -1, and which of its propellers.
   */
  int32_t owner, propeller;
} PMoveWake;

/**
 * @brief A wake as it goes over the wire, in the units that its fields are rounded to: the reach from its
 * start to its end in sixteenths of a metre, its axis in 127ths, its radius in twentieths of a metre, its
 * speed in quarters of a metre per second, and its swirl in quarters of a radian per second. The server rounds
 * its own to them, so that it moves through the same air as the clients do.
 */
typedef struct {
  int16_t reach[3];
  int8_t axis[3];
  uint8_t radius, speed;
  int8_t swirl;
} PMoveWakeCode;

/**
 * @return The wake's fields, rounded as they go over the wire.
 */
PMoveWakeCode Pm_EncodeWake(const PMoveWake *wake);

/**
 * @brief Sets the wake's end, axis, radius, speed and swirl from the code, from its start.
 */
void Pm_DecodeWake(PMoveWake *wake, const PMoveWakeCode *code);

/**
 * @return Where the propeller's hub is, for an aircraft at the origin and the attitude, which are the vectors it
 * points along.
 */
Vec3 Pm_PropellerHub(const PMoveAircraft *aircraft, int32_t propeller, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up);

/**
 * @return The speed, in metres per second, that the propeller's slipstream settles to aft of it, as the aircraft
 * flies at the speed with its engine at the rpm: twice what the disc adds to the air it passes through, by momentum
 * theory. Standing at full power, where the disc drives the air at 14 m/s, a Camel's is 28.
 */
float Pm_SlipstreamSpeed(const PMoveAircraft *aircraft, float rpm, float speed);

/**
 * @return The axis of the wake that an aircraft pointing `forward` leaves: that, or on the ground, level. An aircraft that
 * stands on its tail skid points up, and would blow its slipstream down into the ground, which turns it along itself.
 */
Vec3 Pm_WakeAxis(const Vec3 forward, bool ground);

/**
 * @return The wake that a propeller leaves between the last one that was closed and where it is now, which no
 * message has told of yet: from where the last ended and when, to the hub and the time, along the way that it points,
 * and level if the last was.
 */
PMoveWake Pm_WakeHead(const PMoveWake *last, const Vec3 hub, const Vec3 forward, uint32_t now);

/**
 * @brief A wake at a time, at one point along its path, as it lies now.
 */
typedef struct {

  /**
   * @brief Where the air that was laid down there is now, carried aft and downwind.
   */
  Vec3 origin;

  /**
   * @brief The unit vector that its slipstream is blown against, so that it blows along its negative.
   */
  Vec3 axis;

  /**
   * @brief How wide, in metres, the wake has spread; how fast, in metres per second, it blows along its axis at
   * its middle; the rate, in radians per second, that it turns about it; and how fast, in metres per second, it
   * sinks.
   */
  float radius, speed, swirl, sink;
} PMoveWakePoint;

/**
 * @brief Sets the wakes that the air holds, which every move flies through, and which it adds to the wind, as the
 * windsocks do; what else reads the wind, an aircraft's airspeed by a bot, a bomb's fall, does not feel them:
 * `PM_MAX_WAKES` at most. They are the same on the server and in the client's prediction, as the wind is, or the
 * aircraft stutters as it crosses one.
 */
void Pm_SetWakes(const PMoveWake *wakes, int32_t count);

/**
 * @return How many wakes the air holds.
 */
int32_t Pm_NumWakes(void);

/**
 * @brief Sets the client whose moves follow, who never feels their own wake, or -1 for no one, as an instrument reads
 * the air.
 */
void Pm_SetWakeOwner(int32_t owner);

/**
 * @return How much of a wake's strength is left of its age, in seconds: all of it at its start, and none at the end
 * of its life, to which it falls smoothly, on top of what its widening takes.
 */
float Pm_WakeFade(float age);

/**
 * @return The wake at the fraction of its path, from 0, its start, to 1, its end, as it lies at the time.
 */
PMoveWakePoint Pm_WakeAtPiece(const PMoveWake *wake, float fraction, uint32_t time);

/**
 * @return The velocity, in metres per second, that the wakes blow at the point, at the time `Pm_SetWindTime` set.
 * Of any one aircraft's wakes, only the strongest is felt, and the wakes of all the aircraft add, up to a limit.
 */
Vec3 Pm_WakeAt(const Vec3 point);

/**
 * @brief How far beneath a point its ground is looked for, for the wind at it, in metres.
 */
#define PM_WIND_PROBE 300.f

/**
 * @return The wind at the point, by its height above the ground beneath it: `ground` is the trace from the
 * point straight down, `PM_WIND_PROBE` long. Where it finds none, the point is that high, and where it
 * starts in the ground, at the wind's floor. The game and the client game take the wind at an aircraft so,
 * that its instruments read what it flies in, wherever it is watched from.
 */
Vec3 Pm_WindOverGround(const Vec3 point, const CollisionTrace *ground);

/**
 * @brief The pattern of the gusts, as `Pm_WindAt` reads it at the time that was set: its wave number, in
 * radians per metre, how far the wind has carried it, in metres, and its age, in radians.
 */
typedef struct {
  float waves, carried, age;
} PMoveWindGusts;

/**
 * @return The pattern of the gusts, for a shader to follow.
 */
PMoveWindGusts Pm_WindGusts(void);

/**
 * @return The factor by which the wind's speeds, its mean and its gusts', grow with the height, in
 * metres, above the ground: 1 at `PM_WIND_REFERENCE_HEIGHT`.
 */
float Pm_WindProfile(float height);

/**
 * @return The speed, in metres per second, by which the gusts blow above the wind's mean at the
 * origin and the height above the ground, or below it, as `Pm_WindAt` blows them; and the mean speed
 * there.
 */
float Pm_WindGust(const Vec3 origin, float height, float *mean);

/**
 * @brief How far the mixture lever runs from the altitude's ideal before the engine stops: a lean
 * charge no longer fires, and a rich one chokes it.
 */
#define PM_MIXTURE_LEAN .35f
#define PM_MIXTURE_RICH .4f

/**
 * @brief How far the mixture lever runs from the ideal, lean or rich, before it wears the engine, and the same as
 * Pm_MixtureExcess reads it. The smoke, the cough and the tint that warn of it begin at these, and no later, so
 * that a pilot is told before the engine is worn.
 */
#define PM_WEAR_LEAN .05f
#define PM_WEAR_RICH .15f
#define PM_WEAR_LEAN_EXCESS (PM_WEAR_LEAN / PM_MIXTURE_LEAN)
#define PM_WEAR_RICH_EXCESS (PM_WEAR_RICH / PM_MIXTURE_RICH)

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
 * @return How far the engine's mixture runs from the altitude's ideal, toward the point on its side
 * at which the engine stops: 0 at the ideal, 1 at the rich end, where it chokes, and -1 at the lean
 * end, where it no longer fires; beyond them, further. A rich engine smokes, black with the fuel it
 * does not burn, and near either end it misfires.
 */
float Pm_MixtureExcess(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude);

/**
 * @return How hard the engine detonates, from 0 to 1: an engine with an altitude throttle, its
 * throttle open, whose lever is leaner than the altitude's ideal by more than the margin that
 * its cylinders stand, because the valve was opened below the height that its thinner air asks
 * for. It costs the engine power, and wears it.
 */
float Pm_Detonation(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude);

/**
 * @return True if the aircraft's engine fires: its magnetos are on, and its blip switch, if it has
 * one, is not held among the command's buttons.
 */
bool Pm_Ignition(const PMoveAircraft *aircraft, bool magnetos, uint8_t buttons);

/**
 * @return True if the controls would catch an engine that has stopped, or is only windmilling: some
 * throttle is open, and the mixture is one the engine can fire on, which is a narrower range than
 * the one it holds firing on. An engine that fires already keeps firing for as long as the mixture
 * has any efficiency at all, however little throttle it has.
 */
bool Pm_EngineCatches(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude);

/**
 * @return How far the engine is starved of fuel, from 0, fed, to 1, out, after `dt` seconds at the
 * load factor, in g along the aircraft's up axis. Below a little negative g the fuel in an inline's
 * float chamber, or in the pipe from a rotary's tank, which feeds from its floor, runs to their tops,
 * away from the jet, the faster the more negative the load, and the engine runs on what is left at it
 * for a few seconds, inverted; above it, the fuel runs back.
 */
float Pm_FuelStarvation(const PMoveAircraft *aircraft, float starved, float loadFactor, float dt);

/**
 * @return The fraction of its power that the engine delivers, starved so far: all of it while the jet
 * is wet, less as the fuel leaves it, and none once it has gone.
 */
float Pm_StarvedPower(float starved);

/**
 * @return True if the engine, starved so far, has the fuel to fire: one that is firing, until the
 * fuel has gone from its jet, and one that is not, once its jet is wet again.
 */
bool Pm_StarvedFed(float starved, bool firing);

/**
 * @return The mixture's excess, as `Pm_MixtureExcess`, of an engine starved so far: leaned, as the
 * fuel leaves its jet, toward the lean end, where it no longer fires, which it reaches as it runs out,
 * so that a starving engine misfires as a lean one does.
 */
float Pm_StarvedExcess(float excess, float starved);

/**
 * @return The fraction of its rated power that the engine delivers to the propeller, by its
 * condition, from `STAT_ENGINE_POWER`, the throttle, the mixture and the altitude. An ordinary
 * engine's falls with the density of the air; one with a full-throttle height holds, and a little
 * more, to it, and falls from there. Each loses its aircraft's `powerLapse` of what the density law
 * takes from an ordinary engine.
 */
float Pm_EngineOutput(const PMoveAircraft *aircraft, const PMoveControls *controls, float altitude, float condition);

/**
 * @return The angle, in degrees, that the nose is above the horizon, from the forward axis.
 */
float Pm_Pitch(const Vec3 forward);

/**
 * @return The angle, in degrees, that the right wing is below the horizon, from the right and up
 * axes. It is read from the axes, and is the same for any attitude that the axes are turned to.
 */
float Pm_Roll(const Vec3 right, const Vec3 up);

/**
 * @brief The part of the up axis that lies across the flight path, below which the wing's lift
 * fades out: about six degrees of the path from the up axis.
 */
#define PM_LIFT_FADE .1f

/**
 * @brief The direction of the wing's lift: the aircraft's up axis, less its part along the flight
 * path `dir`, normalised. When the path lies along the up axis, as in a flat spin, there is no such
 * direction, and what float noise leaves there points anywhere; it is `up`, then, and `fade` falls
 * to zero as the part that is left shrinks below PM_LIFT_FADE, so that the lift goes with it.
 * @param up The aircraft's up axis.
 * @param dir The flight path, a unit vector.
 * @param fade Receives the share of the lift that is kept, from 0 to 1.
 */
Vec3 Pm_LiftDirection(const Vec3 up, const Vec3 dir, float *fade);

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
 * @brief A bomb's drag, per metre, which lets one fall at up to 140 m/s; how long, in milliseconds, one
 * that strikes nothing falls before it is spent, long enough to fall from the highest ceiling of any
 * aircraft that carries them, the SPAD S.XIII's 6,600 m, in some 56 s; and where one is released from,
 * in the aircraft's space: beneath its fuselage. The game drops its bombs so, and the client game's bomb sight reckons where they will fall
 * so.
 */
#define PM_BOMB_DRAG .0005f
#define PM_BOMB_LIFE 60000
#define PM_BOMB_RELEASE MakeVec3(.5f, 0.f, -.7f)

/**
 * @brief Traces a falling bomb from `start` to `end` through the world: the game's, or the client
 * game's.
 */
typedef CollisionTrace (*PMoveBombTracer)(const Vec3 start, const Vec3 end, void *data);

/**
 * @brief Follows a bomb released at `origin` with `velocity` as it falls through still air, as the
 * game's bombs fall but for the wind, a fifth of a second at a time, until `trace` finds that it
 * strikes something or it is spent. The bomb sight reckons where a bomb will fall so, and leaves the
 * wind to its aimer.
 * @return True, with the point that it strikes, if it strikes anything before it is spent; or false,
 * with the point that it is spent at.
 */
bool Pm_BombFall(Vec3 origin, Vec3 velocity, PMoveBombTracer trace, void *data, Vec3 *impact);

/**
 * @brief An anti-aircraft gun's shell's muzzle velocity, in metres per second, and its drag, by which the
 * game flies it on its fuse, and the client game flies it again, to draw the trail it leaves.
 */
#define PM_FLAK_VELOCITY 580.f
#define PM_FLAK_DRAG 1.96e-4f

/**
 * @brief Flies an anti-aircraft gun's shell from `origin` through the tick that ends `millis` after it
 * was fired, a whole number of ticks, as `Pm_ProjectileMove` flies it, its velocity with it, to `end`.
 * The game and the client game fly it alike, so that its trail ends where it bursts.
 * @return True if its fuse, `fuse` seconds, runs out in this tick: `end` is then where it bursts, the
 * share of the way through the tick that the fuse ran.
 */
bool Pm_FlakTick(const Vec3 origin, Vec3 *velocity, uint32_t millis, float fuse, Vec3 *end);

/**
 * @brief Flies a wreck for `dt` seconds: the move, whose state is the aircraft's, is flown with the
 * controls stuck as given, as an aircraft's is. No pilot works them, and no aid does. The move's
 * statistics must give a pilot who is whole, whose hand is on the stick, the auto-level released,
 * and its aircraft's engine, its magnetos and its surfaces as they were.
 */
void Pm_FlyWreck(PMove *move, const PMoveControls *controls, float dt);

/**
 * @return The thrust, in newtons, of the propeller driven at the fraction of its engine's rated
 * power, at the airspeed. A fixed-pitch propeller is pitched for its aircraft's maximum speed,
 * where it turns PM_PROPELLER_EFFICIENCY of the power into thrust. Slower, it slips, so that its
 * thrust grows to twice that, standing still, and by PM_STATIC_THRUST more, falling away to none at
 * the aircraft's climbing speed, which a take-off wants. A counter-rotary's slower, larger propeller
 * slips less between the two, and keeps more of its power in the climb; and one whose pitch suits the
 * climb better gives its aircraft's `propellerClimb` more there, less on either side, and no more at
 * the maximum speed, nor at the stalling speed and below it, where its aircraft can not hang on it.
 */
float Pm_Thrust(const PMoveAircraft *aircraft, float output, float speed);

/**
 * @brief The engine's speed, as a fraction of its rated speed, at idle, and at full throttle
 * standing still; the rest of its rated speed is the air's, which unloads the propeller as the
 * square of the airspeed, up to the aircraft's maximum speed. The Shuttleworth Collection's rotaries
 * run up to 0.82 to 0.95 of their rated speeds on the ground: its Camel's Clerget to 1130 rpm, its
 * Triplane's to 1020, its Pup's Le Rhone to 1030 and its Bristol M.1C's to 1120, and a Gnome in a
 * Camel to 1185, measured from their firing. The two Clergets differ as much as any two engines do,
 * so one figure serves every engine, an inline's too, for which none was found: 0.87, a little under
 * their mean of 0.89, which is the most that still overspeeds every engine at its aircraft's vne.
 */
#define PM_RPM_IDLE .25f
#define PM_RPM_STATIC .87f

/**
 * @brief The engine's speed, as a fraction of its rated speed, with its ignition cut at the
 * aircraft's maximum speed, where the air windmills its propeller, in proportion to the airspeed. No
 * source was found for a fixed-pitch propeller's windmilling speed: it is kept at the 0.3 that the
 * engine windmilled at before its static speed was raised.
 */
#define PM_RPM_WINDMILL .3f

/**
 * @brief The friction and compression that hold an engine, as a fraction of its rated torque. The Pup's Le Rhone, its ignition cut
 * on the ground, ran down from 530 to 300 rpm in 2 s, by the swish of its propeller's blades: its inertia, against its propeller's
 * drag, leaves `PM_ENGINE_FRICTION` of its torque to friction, at the speeds that it ran down through, which are those from
 * `PM_ENGINE_FRICTION_SPEED` of its rated speed up. Slower, as a piston lifts less of the charge it compresses, and its oil is
 * churned less, friction falls with the square of the speed, to `PM_ENGINE_FRICTION_STATIC` standing, which a breeze can overcome:
 * a stopped propeller is turned over by air at about 0.15 of the aircraft's maximum speed, 7 m/s in a Camel's, and not by less,
 * which is as a light wind leaves it still.
 */
#define PM_ENGINE_FRICTION .07f
#define PM_ENGINE_FRICTION_SPEED .3f
#define PM_ENGINE_FRICTION_STATIC .0009f

/**
 * @brief The speed, as a fraction of its rated speed, below which an engine whose ignition is cut and whom the air does not turn
 * over stops: the compression of its cylinders brings a coasting engine to rest, as an engine stalls on a compression stroke below about 150 rpm.
 */
#define PM_RPM_STOPPED .12f

/**
 * @return The friction of the engine at `w`, a fraction of its rated speed, as a fraction of its rated torque.
 */
float Pm_EngineFriction(float w);

/**
 * @return The stiffness `k` of the propeller's torque `k w (w - w0)`, in rated torques per square of its rated speed, at an
 * airspeed that is `air` of the aircraft's maximum: its blades stall standing still, where it absorbs the rated torque at
 * `PM_RPM_STATIC` of its rated speed, and pass to absorbing it at the rated speed at the maximum speed.
 */
float Pm_PropellerStiffness(float air);

/**
 * @return The speed `w0`, as a fraction of the engine's rated speed, at which the air alone would turn the propeller, at an
 * airspeed that is `air` of the aircraft's maximum: in proportion to the airspeed, and such that the air turns a propeller
 * that the engine's friction holds at `PM_RPM_WINDMILL` of it at the maximum speed.
 */
float Pm_PropellerFreeSpeed(float air);

/**
 * @return The speed, as a fraction of its rated speed, that a stopped engine's propeller is turned over at by the air alone, at an
 * airspeed that is `air` of the aircraft's maximum, or 0 if the air does not turn it over: where the propeller's torque
 * `k w (w0 - w)`, with `w0` the speed at which the air alone would turn it, in proportion to the airspeed, is the engine's friction.
 * It is `PM_RPM_WINDMILL` at the maximum speed, and grows without bound as the airspeed does: a dive turns it faster than the
 * engine runs.
 */
float Pm_WindmillSpeed(float air);

/**
 * @return The fraction of its full output, from none to all, at which the engine's speed settles to
 * `rpm` at the airspeed: Pm_EngineRpm's inverse. An engine whose speed lags its throttle, as one
 * does that was cut, or is only catching, delivers no more than this of what the throttle asks.
 */
float Pm_OutputAtRpm(const PMoveAircraft *aircraft, float rpm, float speed);

/**
 * @return The speed, in revolutions per minute, that the engine settles to at the throttle and
 * the airspeed, the propeller driven by the engine's output and by the air. A dive at full throttle
 * overspeeds it. One whose ignition is cut windmills, as fast as the air drives it.
 */
float Pm_EngineRpm(const PMoveAircraft *aircraft, bool running, float output, float speed);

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
 * @return The rate, in radians per second, at which the propeller's slipstream spins, the way the
 * propeller turns, within its disc's radius: positive for one that turns clockwise as the pilot sees
 * it, about the aircraft's forward axis, and negative for the other way. It is the propeller's torque,
 * which falls as the engine slows, over the air that passes through its disc, so it spins fastest
 * standing still at full power, and more slowly as the aircraft flies faster. Its engines turn at `rpm`
 * and it flies at `speed`, in metres per second.
 */
float Pm_SlipstreamSwirl(const PMoveAircraft *aircraft, int32_t propeller, float rpm, float speed, float altitude);

/**
 * @return The gyroscopic coupling of the aircraft's engine, in units of a Camel's, which is 1:
 * positive when the engine turns clockwise as the pilot sees it, which yaws the nose to the right as
 * it pitches up and pitches it down as it yaws to the right; negative the other way. Only a rotary
 * engine, whose cylinders and crankcase turn with the propeller, has any: the rpm is the engine's
 * speed in revolutions per minute.
 */
float Pm_EngineGyro(const PMoveAircraft *aircraft, float rpm);

/**
 * @brief How far, in metres, a gunner engages an aircraft or a balloon, at the most, and the least: he
 * does not open fire on one he can hardly hit, and he does not fire at one he is nearly on.
 */
#define PM_GUNNER_RANGE 400.f
#define PM_GUNNER_RANGE_MIN 20.f

/**
 * @return True if the mount's gun can fire along the direction, which is in the aircraft's space,
 * and need not be a unit vector: within the mount's arcs, and so clear of its own aircraft.
 */
bool Pm_MountBears(const PMoveAircraft *a, int32_t mount, const Vec3 dir);

/**
 * @return The index of the nearest of the positions, which are in the aircraft's space, that the
 * mount's gun can bear on, beyond `PM_GUNNER_RANGE_MIN` and within `range` metres, or -1 if none.
 */
int32_t Pm_GunnerChoose(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count, float range);

/**
 * @brief How far a gunner's seat may be from the muzzle of the gun he works, in metres: each is within
 * some 0.7 m of his, where a crewman who works none, as a Caproni's second pilot, is farther.
 */
#define PM_GUNNER_REACH 1.f

/**
 * @brief How fast a gunner turns, about his ring or at the waist, in degrees a second: he swings a gun
 * of some 18 kg on its mounting, standing in an aircraft that pitches and rolls under him.
 */
#define PM_GUNNER_TURN 120.f

/**
 * @brief How far a seated gunner twists at the waist, either way, in degrees.
 */
#define PM_GUNNER_TWIST 100.f

/**
 * @brief How far, in metres, a gunner watches an enemy aircraft, which he turns to face as it closes:
 * twice his range, so that he faces it before it comes within his range.
 */
#define PM_GUNNER_WATCH (2.f * PM_GUNNER_RANGE)

/**
 * @brief How far beyond his gun's arcs of bearing, in degrees, a gunner watches an enemy that it does not
 * bear on, at any elevation: one under his tail, or dead astern, that he will fire on as it comes into
 * his arcs, and so faces already.
 */
#define PM_GUNNER_GLANCE 30.f

/**
 * @brief How near the bearing of his aim, in degrees, a gunner must face to fire: he fires the way he
 * faces, as he must, his gun on its ring before him.
 */
#define PM_GUNNER_FACING 15.f

/**
 * @return The mount that the crewman at the seat works, the first that names his seat, or that names none and whose
 * muzzle is within his reach (`PM_GUNNER_REACH`) and nearer his seat than any other of the crew's, or -1 if none is,
 * or the seat is the pilot's.
 */
int32_t Pm_SeatMount(const PMoveAircraft *a, int32_t seat);

/**
 * @return The seat of the crewman who works the mount, as `Pm_SeatMount` matches them, or -1.
 */
int32_t Pm_MountSeat(const PMoveAircraft *a, int32_t mount);

/**
 * @return The first of the mounts that the mount's gunner works, by which he is known: the mount itself, but for a
 * second gun within reach of one seat, as a bomber's belly gun is, which the one man serves in turn with his first.
 */
int32_t Pm_MountGunner(const PMoveAircraft *a, int32_t mount);

/**
 * @return The bit that stands for the gunner at the seat among the aircraft's gunners, in the order of
 * their seats, or 0 if the seat works no mount.
 */
uint32_t Pm_GunnerBit(const PMoveAircraft *a, int32_t seat);

/**
 * @return The sequence that an aircraft carries its gunners killed by, those whose `Pm_GunnerBit` is set in
 * `killed`, in its `animation2`: `ANIM_BOTH_DEATH1` for the first, `ANIM_BOTH_DEATH2` the second and
 * `ANIM_BOTH_DEATH3` both, and with none killed, `ANIM_LEGS_IDLECR`, its pilot's legs'. An aircraft seats
 * two gunners at most.
 */
EntityAnimation Pm_KilledGunners(uint32_t killed);

/**
 * @return True if the sequence of an aircraft's `animation2` has the gunner at the seat killed.
 */
bool Pm_GunnerIsKilled(const PMoveAircraft *a, uint8_t animation2, int32_t seat);

/**
 * @return The index of the enemy, of those at their positions in the aircraft's space, whom the gunner
 * at the mount watches, within `PM_GUNNER_WATCH`, or -1: the nearest his gun bears on, or else the
 * nearest within `PM_GUNNER_GLANCE` of its arcs of bearing, at any elevation.
 */
int32_t Pm_GunnerWatch(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count);

/**
 * @return The bearing, in degrees left of the nose, of the direction, in the aircraft's space.
 */
float Pm_Bearing(const Vec3 dir);

/**
 * @return The elevation, in degrees above the horizon, of the direction, in the aircraft's space.
 */
float Pm_Elevation(const Vec3 dir);

/**
 * @return The offset from the aircraft's middle, in the world, of a point in its own space, at the
 * attitude whose axes are given.
 */
Vec3 Pm_BodyOffset(const Vec3 point, const Vec3 forward, const Vec3 right, const Vec3 up);

/**
 * @return The point in the world of a point in the space of an aircraft at the origin and angles.
 */
Vec3 Pm_BodyPoint(const Vec3 origin, const Vec3 angles, const Vec3 point);

/**
 * @return The direction, or the offset from its middle, in the world, in the space of an aircraft at the
 * angles: forward in `x`, to the left in `y`, and up in `z`. It turns back what `Pm_BodyOffset` turns.
 */
Vec3 Pm_BodyDir(const Vec3 angles, const Vec3 dir);

/**
 * @return The way, in degrees left of the nose, that the gunner at the mount faces to look along the
 * bearing: the bearing, but for a seated gunner, as far as his twist allows (`PM_GUNNER_TWIST`).
 */
float Pm_GunnerFace(const PMoveAircraft *a, int32_t mount, float bearing);

/**
 * @return The way the gunner faces, `yaw`, turned through the seconds toward `face`, the shorter way,
 * at `PM_GUNNER_TURN`.
 */
float Pm_GunnerTurn(float yaw, float face, float seconds);

/**
 * @return True if the gunner who faces `yaw` faces `face` within `PM_GUNNER_FACING`, as he must to fire.
 */
bool Pm_GunnerIsFacing(float yaw, float face);

/**
 * @brief How far along a pilot's line of sight, in metres, the point is that their command's muzzle
 * carries, a byte an axis, which is a third of a degree.
 */
#define PM_LOOK_REACH 100.f

/**
 * @return The muzzle of the command of a pilot who looks along `dir`, in the world.
 */
Vec3 Pm_LookPoint(const Vec3 dir);

/**
 * @return Where a pilot looks, by their command's muzzle, in an aircraft at `angles`: the pitch up from
 * its nose in `x`, and the bearing left of it in `y`, in degrees; ahead, if the muzzle carries none.
 */
Vec3 Pm_Look(const Vec3 angles, const Vec3 muzzle);

/**
 * @brief How far a pilot's look moves, in degrees of pitch or of bearing, before their aircraft carries
 * the new one: each change of it is sent to every client.
 */
#define PM_LOOK_STEP 2.f

/**
 * @return The look that an aircraft carries, of `look` and the one it carries: `look`, once it is
 * `PM_LOOK_STEP` from `carried`, so that the rounding of a command's muzzle does not change it.
 */
Vec3 Pm_SteadyLook(const Vec3 carried, const Vec3 look);

/**
 * @return The point `offset` from the seat in the axes of a gunner there, who faces `yaw` degrees left of
 * the nose, in the aircraft's space.
 */
Vec3 Pm_GunnerPoint(const Vec3 seat, const Vec3 offset, float yaw);

/**
 * @return The bearing at which the gunner of the mount holds his gun at rest, in degrees left of the nose:
 * aft if he sits behind the pilot, else ahead, as far as his arcs let him.
 */
float Pm_GunnerRest(const PMoveAircraft *a, int32_t mount);

/**
 * @return How far the grip of the mount's drawn gun moves from where it is held level, as the gun tips
 * `elevation` degrees up about its pivot, in its gunner's axes: his hands go with it.
 */
Vec3 Pm_GripShift(const PMoveMount *m, float elevation);

/**
 * @return Where the drawn gun of the gunner at the seat has its muzzle, in the aircraft's space, as he
 * faces `yaw` degrees left of the nose and it points `elevation` degrees up.
 */
Vec3 Pm_DrawnMuzzle(const PMoveMount *m, const Vec3 seat, float yaw, float elevation);
