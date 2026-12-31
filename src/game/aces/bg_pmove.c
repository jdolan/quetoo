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

#include "bg_flight.h"
#include "bg_pmove_local.h"


/**
 * @file
 * @brief Aces flies, and has one movement. A player flies an aircraft, by a flight model that
 * blends realism with play: thrust, lift and drag act on it as on a WW1 fighter, and it stalls
 * when it is slow, but its controls are forgiving. A spectator flies freely, through everything.
 * Common's kernels are not compiled into aces at all.
 */

/**
 * @brief The default bounding boxes, which code with no parameters to hand may use.
 */
const Box3 PM_BOUNDS = {
  .mins = { { -16.f, -16.f, -24.f } },
  .maxs = { {  16.f,  16.f,  36.f } }
};

const Box3 PM_CROUCHED_BOUNDS = {
  .mins = { { -16.f, -16.f, -24.f } },
  .maxs = { {  16.f,  16.f,  24.f } }
};

const Box3 PM_DEAD_BOUNDS = {
  .mins = { { -16.f, -16.f, -24.f } },
  .maxs = { {  16.f,  16.f,  -4.f } }
};

/**
 * @see bg_pmove.h
 */
Box3 Pm_Bounds(const PMoveParams *params, bool ducked) {
  return ducked ? params->boundsDucked : params->bounds;
}

/**
 * @brief The one movement, in the slot of the default, which a level runs when it names none.
 * A level that names another finds no such movement, and is warned and runs this one.
 */
static const PMovementInfo movements[] = {
  [PM_MOVEMENT_QUETOO] = { .name = "aces", .label = "Aces", .params = NULL, .hook = false },
};

/**
 * @see bg_pmove.h
 */
const PMovementInfo *Pm_Movement(PMovement movement) {

  if ((size_t) movement >= lengthof(movements)) {
    return NULL;
  }

  return &movements[movement];
}

/**
 * @see bg_pmove.h
 */
size_t Pm_MovementCount(void) {
  return lengthof(movements);
}

/**
 * @see bg_pmove.h
 */
bool Pm_MovementByName(const char *name, PMovement *movement) {

  assert(movement);

  if (!name || !*name) {
    return false;
  }

  for (size_t i = 0; i < lengthof(movements); i++) {
    if (!Str_CaseCompare(movements[i].name, name)) {
      *movement = (PMovement) i;
      return true;
    }
  }

  return false;
}

PMove *pm;

PMoveLocals pmoveLocals;

/**
 * @brief The deflections the last move flew, which are not the command's: the auto-level works the
 * stick and rudder for a pilot who engages it, and a wounded pilot works less of them.
 */
static PMoveControls flownControls;

/**
 * @brief True if the last move crashed the aircraft, which had not crashed as it began, and the
 * velocity it struck at: what it moved at as the move began, which the crash has taken from it.
 */
static bool struck;
static Vec3 struckVelocity;

/**
 * @brief What the last move did to the aircraft on the ground that did not wreck it: the mishaps, how hard it landed,
 * and how far it scraped along the ground. See `Pm_Mishap`.
 */
static int32_t mishaps;
static float mishapLanding, mishapScrape;

/**
 * @brief The descent, in multiples of an aircraft's crash speed, above which its landing gear is wrecked, and the
 * aircraft with it. A descent to its crash speed costs it nothing, and one between the two is a hard landing, which
 * damages the airframe. The ground alone is taken by the gear: anything else struck wrecks the aircraft above its
 * crash speed.
 */
#define PM_WRECK_LANDING 2.f

/**
 * @brief How hard a wingtip or the fuselage dragging along the ground slows an aircraft, and a propeller striking it,
 * as the share of its speed lost in a second.
 */
#define PM_SCRAPE_DRAG 1.2f
#define PM_PROPELLER_DRAG 3.f

/**
 * @brief The speed, as a multiple of an aircraft's stalling speed, above which a wingtip, its nose or its propeller
 * striking the ground wrecks it, rather than damaging it: a landing's speed drags along the ground, and a flight's
 * cartwheels it.
 */
#define PM_SCRAPE_WRECK 1.6f

/**
 * @brief The load factor that the last move pulled, in g along the aircraft's up axis, which the fuel
 * in its engine's carburettor feels: 1 standing still or flying level, and 1 for a move that flew none.
 */
static float loadFactor = 1.f;

/**
 * @brief True if the aircraft stood on its wheels as the move began, as the last move left it: the
 * ground that it meets is then ground that it rolls on, rather than ground that it lands on.
 */
static bool rolledOn;

/**
 * @brief What the wakes of the other aircraft blow at the middle of the port wing and of the starboard, which
 * belongs to the command: the air hardly changes in its few steps.
 */
static Vec3 wingWakes[2];

/**
 * @brief How an aircraft turns about each of its axes, which it does as a body with inertia does,
 * so that it overshoots what it is turned to, and wallows. The rates that the controls and the
 * airflow ask for are targets, which its angular velocity, kept in its movement's state, approaches
 * as a second-order system: its angular acceleration is a natural frequency squared times the
 * error, less a damping of its rate. A damping ratio of 1 is a rate that arrives without
 * overshoot, as the old movement's did; below it the nose rings, with an overshoot of
 * exp(-pi z / sqrt(1 - z^2)), 16% at .5 and 37% at .3, at a period of 2 pi / (w sqrt(1 - z^2)).
 *
 * To tune it, raise the damping ratios for a stiffer, more modern feel, and lower them for a
 * soft one that wallows; lower the natural frequencies for a slower, heavier one, and raise them for
 * a crisper one. The pitch axis is the short period, the nose bobbing against the airflow when
 * the elevator moves it; the yaw axis is the nose's swing against the airflow, which couples
 * with the dihedral's roll into a Dutch roll at about the yaw's natural frequency. The roll
 * is a rate that the ailerons ask for, and approaches it with a time constant of
 * 1 / (2 z w); it has no angle to ring against of its own, and what shows of it is
 * the overshoot as the aircraft's yaw and sideslip answer the roll, and the dihedral rolls it
 * back.
 */
#define PM_PITCH_NATURAL 8.f
#define PM_PITCH_DAMPING .55f
#define PM_YAW_NATURAL 3.4f
#define PM_YAW_DAMPING .4f
#define PM_ROLL_NATURAL 6.f
#define PM_ROLL_DAMPING .55f

/**
 * @brief The roll rate, as a share of its rated, that the ailerons ask for when fully over: the dihedral
 * and the slip that the ailerons make take it back to about the rated rate, after a peak above it.
 */
#define PM_AILERON_GAIN 1.12f

/**
 * @brief The least share of the airflow that damps a rotation, so that an aircraft that has stopped
 * flying still stops turning.
 */
#define PM_ROTATION_DRAG .25f

/**
 * @brief How hard the ailerons yaw the nose away from the roll they ask for, in radians per second
 * squared for each radian per second of that roll, when the wing lifts at its most, and the share of
 * it that they yaw it at when it lifts nothing: they drag the wing they raise the less, and drag it
 * most as the wing lifts most, at low speed and high angle of attack. It scales with the roll
 * rather than the stick so that a slow roller is not rolled back by the slip it makes.
 */
#define PM_ADVERSE_YAW 1.7f
#define PM_ADVERSE_YAW_FLOOR .35f

/**
 * @brief The rate, per second, at which the nose on the ground turns to the angle of attack that
 * the elevator holds it at.
 */
#define PM_GROUND_PITCH_RESPONSE 10.f

/**
 * @brief The angle of attack, in radians, past that at which the elevator fully forward holds the
 * nose in the air, that it holds it at on the ground: with the tail up, only the weight that the
 * wing does not lift holds the tail down, so the last of the stick's forward travel, from
 * PM_ELEVATOR_OVER_START of it, takes the nose down past level until the propeller's blades, or a
 * pusher's nose, meet the ground. Short of it, the tail is held up as far as in the air.
 */
#define PM_GROUND_PUSH .6f

/**
 * @brief How far, in radians of angle of attack, a tailplane that has lost its elevator lets the nose
 * sag below its trim, in proportion to how much of the elevator is lost: the loose tail hangs with the
 * air, and holds a lighter wing, so that the aircraft settles into a gentle descent that the throttle
 * shortens or lengthens, and a wreck that is not flown comes down.
 */
#define PM_ELEVATOR_DROOP .4f

/**
 * @brief What an aircraft that has broken up in the air flies as. Each side's wings carry this share of
 * its lift; a side that is lost takes its aileron and rolls the aircraft toward it, at this many times
 * its roll rate, which it may reach three times over, and yaws it a little toward the wing it
 * has left, whose drag is the more, and drags it back by this many times its zero-lift drag over the
 * stump's tearing. A tail that is lost takes the elevator and rudder, and with them
 * the stability the tail gave the nose: the springs that hold the nose to its angle of attack and
 * its sideslip push it away from them by this share of their strength, and the nose, no longer held
 * up by the tail's balance, is pitched down at this many times its pitch rate each second. None of
 * it is a thing a pilot can fly against.
 */
#define PM_BREAK_WING_AREA .5f
#define PM_BREAK_DRAG 3.f
#define PM_BREAK_ROLL 2.5f
#define PM_BREAK_ROLL_LIMIT 3.f
#define PM_BREAK_YAW .5f
#define PM_BREAK_STABILITY .6f
#define PM_BREAK_PITCH 1.5f
#define PM_BREAK_AIRFLOW .4f
#define PM_BREAK_CRASH_SPEED 1.f

/**
 * @brief The lift curve, as fractions of the stalling angle. Lift is proportional to the angle up
 * to PM_BUFFET_ONSET, where the wing begins to buffet, and then rounds off to its peak at
 * PM_LIFT_PEAK, PM_LIFT_OVERSHOOT of the lift that the aircraft's stalling speed is made at, which
 * is as much as it lifts for a moment, in a snap pull, more than it holds. Beyond the peak
 * it falls, over PM_STALL_BREAK, to PM_STALLED_LIFT of the stalling speed's. A wing is called stalled from
 * PM_STALL_ONSET, where its drag and its loss of aileron begin, to PM_STALL_FULL, where it is
 * fully stalled and autorotates.
 */
#define PM_BUFFET_ONSET .75f
#define PM_LIFT_PEAK 1.25f
#define PM_STALL_BREAK .5f
#define PM_STALLED_LIFT .6f
#define PM_LIFT_OVERSHOOT 1.15f
#define PM_STALL_ONSET .9f
#define PM_STALL_FULL 1.5f

/**
 * @brief The share of its stalling angle, from the angle at which it lifts nothing, at which the wing
 * stalls at a negative angle of attack, inverted or pushed; and so, as the lift's slope is the same
 * either way, the share of its greatest lift that it makes so.
 * @details A cambered section lifts upside down as it does upright only if it is symmetrical. The
 * air leaves the underside of a cambered one, under its leading edge, at a smaller angle: in the
 * NACA's variable density tunnel the negative maximum lift was about half the positive for the N-22,
 * C-72, Boeing 106 and Göttingen 398 sections, and 0.6 to 0.8 of it for the less cambered CYH and M-6
 * (Anderson, NACA TN 397, 1931). The thin, deeply cambered sections of the war, the RAF 15 and the
 * Göttingen sections of its biplanes, are cambered as much or more, so this is half, an estimate from
 * those later sections.
 */
#define PM_INVERTED_LIFT .5f

/**
 * @brief The depth of the stall, from none to full, at which the flight model calls the wing
 * stalled, and at which it calls it flying again; the gap is so that the flag does not chatter.
 */
#define PM_STALLED_ON .35f
#define PM_STALLED_OFF .15f

/**
 * @brief How hard a wing buffets, in radians per second squared, at its worst, through the band
 * before its stall, and the distance, in metres, over which its shaking goes through a cycle.
 */
#define PM_BUFFET 1.2f
#define PM_BUFFET_WAVELENGTH 9.f

/**
 * @brief The roll rate, in radians per second, for each metre per second by which the air under one wing
 * rises faster than under the other, over each metre between their middles.
 */
#define PM_WAKE_ROLL 1.f

/**
 * @brief How hard an airframe that the bullets have all but broken shimmies, in radians per second
 * squared about its pitch, its yaw and its roll, at its top speed: its shot-through fabric flaps and
 * its slack bracing gives, as a mild turbulence of its own that the pilot must fly through. It grows
 * as the airframe's health falls, as its damage to the power PM_SHIMMY_ONSET, so that the first few
 * holes are felt; and with the air's pressure, from PM_SHIMMY_SLOW of itself at the stalling speed.
 * It follows a pattern in the air, of waves about PM_SHIMMY_WAVELENGTH metres long, so that it shakes
 * the aircraft about once or twice a second at speed, and the client's prediction shakes it as the
 * server does.
 */
#define PM_SHIMMY_PITCH 1.5f
#define PM_SHIMMY_YAW 1.f
#define PM_SHIMMY_ROLL 3.f
#define PM_SHIMMY_SLOW .4f
#define PM_SHIMMY_ONSET .7f
#define PM_SHIMMY_WAVELENGTH 16.f

/**
 * @brief How hard a wing drops toward the side that is stalling the deeper, in radians per second
 * squared, as the stall comes on.
 */
#define PM_WING_DROP 2.f

/**
 * @brief The rudder, the aileron and the bank, together, that stall one wing deeper than the other,
 * so that the stalled aircraft spins.
 */
#define PM_SPIN_ASYMMETRY .15f

/**
 * @brief The rate, in radians per second, at which a spin turns the aircraft about its flight path.
 */
#define PM_SPIN_RATE 3.f

/**
 * @brief The angle of attack, in radians, at which a developed spin holds the nose, far past the
 * stall, where the wing's drag slows the fall and turns it straight down.
 */
#define PM_SPIN_ALPHA .7f

/**
 * @brief How a spin builds and dies. A stalled wing autorotates: the faster it turns, the harder the
 * stalled wing is driven round, by PM_SPIN_AUTOROTATION, which is more than 1, so that it feeds on
 * itself. The rudder, the aileron and the bank that favour it add to the drive, by
 * PM_SPIN_FAVOUR each, and those against it take away, so that a rudder against it by
 * (PM_SPIN_AUTOROTATION - 1) / PM_SPIN_FAVOUR, half, unwinds a developed spin. A stalled spin
 * rate approaches the drive at PM_SPIN_BUILD per second, and a spin whose wing flies again dies away
 * at PM_SPIN_DECAY per second.
 */
#define PM_SPIN_AUTOROTATION 2.f
#define PM_SPIN_FAVOUR 2.f
#define PM_SPIN_BUILD 1.6f
#define PM_SPIN_DECAY 4.f

/**
 * @brief The share of PM_SPIN_RATE at which the aircraft is called spinning, and at which it is
 * called to have stopped.
 */
#define PM_SPINNING_ON .3f
#define PM_SPINNING_OFF .12f

/**
 * @brief The auto-level's time, in seconds, to roll the wings most of the way level, and its
 * elevator, as a share of its travel, for each metre per second the aircraft climbs or sinks.
 */
#define PM_AUTO_LEVEL_ROLL .5f
#define PM_AUTO_LEVEL_CLIMB .15f

/**
 * @brief The rate, per second, at which dihedral rolls a sideslipping wing back up.
 */
#define PM_DIHEDRAL 2.2f

/**
 * @brief The roll rate, in degrees a second, below which an aircraft's dihedral rolls it off a slip the less, in proportion to
 * how slowly its ailerons roll it: a bomber's, whose ailerons are as big for it as a scout's are, and as slow. Dihedral
 * is held to the ailerons' power, not to the aircraft's size, and a giant would otherwise be rolled off its wings level by a
 * crosswind, as fast as its ailerons could roll it back.
 */
#define PM_DIHEDRAL_ROLL 30.f

/**
 * @brief The sideslip, in radians, at which the rudder, fully deflected, holds the nose.
 */
#define PM_SLIP_ANGLE .26f

/**
 * @brief The drag coefficient per sin^2 of the sideslip, of the fuselage pushed sideways.
 */
#define PM_SLIP_DRAG .5f

/**
 * @brief The side force coefficient, per radian of sideslip, on the wing's area, at the small
 * sideslips that an aircraft flies at; at greater, it is a flat plate's, and none abeam or astern.
 * @details What pushes on a slipping aircraft is its fuselage's side, a plate of so low an aspect ratio
 * that it lifts little, and its fin and rudder: a Cessna 172's makes 0.31 a radian (FlightGear's UIUC
 * linear model of it) and a light aircraft's in the wind tunnel 0.32 (the University of Minnesota's
 * Yardstik), each on a wing smaller than its deep cabin. A WWI aircraft's slab sided fuselage is
 * shallower, its fin smaller, and its two wings twice the area: scaled by those areas, a Camel's comes
 * to about 0.15 to 0.2, so this is an estimate. At the full rudder's slip it is a fraction of the
 * lift that carries the aircraft at its top speed, so that rolled onto its edge, it sinks.
 */
#define PM_SIDE_SLOPE .2f

/**
 * @brief The drag coefficient per sin^2 of the angle of attack of a stalled wing.
 */
#define PM_STALL_DRAG 2.f

/**
 * @brief What the flaps add, fully down, to the lift and the drag coefficients.
 */
#define PM_FLAPS_LIFT .45f
#define PM_FLAPS_DRAG .03f

/**
 * @brief The rolling resistance of an aircraft's wheels on turf, per the weight that they bear; the
 * grip of its tail skid, settled into the turf, against its turning at rest, per the weight that its
 * wing does not lift; and the drag of its skid ploughing the turf ahead, per the weight that the skid
 * bears. With no brakes, the skid is what stops an aircraft that has landed: with its tail down and
 * its throttle closed, it bears PM_SKID_SHARE of the weight, and ploughs a furrow against most of it.
 * Opened, the propeller's thrust, pulling at its hub above the wheels, tips the aircraft forward onto
 * them and lightens its tail, so that it takes off nearly on its wheels alone.
 */
#define PM_WHEEL_FRICTION .05f
#define PM_SKID_FRICTION .08f
#define PM_SKID_PLOUGH .8f

/**
 * @brief The rigging that trims an aircraft's propeller torque out for cruise: the engine output, and
 * the share of its maximum speed, or of its stalling speed if that is faster, at which it flies hands
 * off. Torque grows with the power and falls
 * with the dynamic pressure that the ailerons and the fin work in, so the torque it shows is that
 * above the rigged ratio of the two, and none at or below it.
 */
#define PM_RIG_OUTPUT .9f
#define PM_RIG_SPEED .55f
#define PM_RIG_STALL 1.5f

/**
 * @brief The least dynamic pressure, as a ratio of that at the stalling speed, that the torque is
 * reckoned against, so that a hovering aircraft does not feel an infinite torque.
 */
#define PM_TORQUE_PRESSURE_MIN 1.f

/**
 * @brief In flight, a Camel's torque at full power and the stalling speed rolls it, as a share of its
 * rate of roll, and slips its nose, in radians, toward the side its propeller's slipstream spirals.
 */
#define PM_TORQUE_ROLL .4f
#define PM_TORQUE_SLIP .15f

/**
 * @brief The height, in metres, of its landing gear above the ground over which an aircraft that has
 * just flown off passes from the ground's hold to the air's: the torque that its wheels bore comes
 * to roll and slip it, and the trim passes from the attitude it flew off at to its hands-off trim.
 */
#define PM_LIFT_OFF_HEIGHT 6.f

/**
 * @brief The slip, in radians, that a rotary engine of a Camel's gyroscopic coupling makes for each
 * radian per second that it pitches, and the angle of attack, in radians, that it takes from the
 * nose for each radian per second that it yaws.
 */
#define PM_GYRO_SLIP .15f
#define PM_GYRO_PITCH .05f

/**
 * @brief The rate, in radians per second, of pitch or yaw within which a rotary engine's precession
 * is not felt: the gentle swings of the nose in flight that the rigging holds, as it does the torque.
 */
#define PM_GYRO_DEADBAND .14f

/**
 * @brief On the ground, the rate, in radians per second, at which a Camel's full power swings it with
 * no rudder, if the whole of it were to act, and the shares of it that are the torque pressing a
 * wheel harder, the slipstream's spiral against the fin, and the P-factor of the tail-down
 * propeller; the speed, in metres per second, at which the spiral has fallen to half; and the share
 * of the swing that the tail skid's friction resists with the tail down.
 */
#define PM_SWING_RATE .9f
#define PM_SWING_TORQUE .35f
#define PM_SWING_SPIRAL .4f
#define PM_SWING_PFACTOR .25f
#define PM_SWING_SPEED 15.f
#define PM_SKID_HOLD .7f

/**
 * @brief The share of the engine's output, as a share of the air at the stalling speed, that the
 * slipstream blows over the rudder and elevator, so that on the ground at power they work before the
 * aircraft has the speed to.
 */
#define PM_SLIPSTREAM .6f

/**
 * @brief How hard the wheels grip the ground across their way, as a share of the weight that they
 * bear, for each radian that they slide off it: a tyre's cornering stiffness; and the tail skid's,
 * which ploughs the turf sideways far more readily than a tyre rolls across it. And the most that
 * either grips, on turf: slid harder than that, they skid. A skid that grips less for its weight
 * than the wheels do for theirs is what lets a swing grow.
 */
#define PM_GEAR_CORNERING 6.f
#define PM_SKID_CORNERING 2.f
#define PM_GEAR_FRICTION .6f

/**
 * @brief The share of the weight that an aircraft's landing gear bears that its tail skid bears, with
 * its tail down, which puts its centre of gravity that share of its wheelbase behind its wheels; and
 * the least speed, in metres per second, that its wheels and skid are reckoned to roll at, as they
 * slide, so that at a crawl a slide is met by a grip that stops it, rather than one that throws it
 * the other way.
 */
#define PM_SKID_SHARE .3f
#define PM_GEAR_ROLL 3.f

/**
 * @brief On the ground, the rate, per second, at which the rudder and the propeller's swing turn an
 * aircraft, for each radian per second that they ask of it, while the air is too slow to turn it as
 * in flight; and at which the slipstream over its fin and rudder resists its turning.
 */
#define PM_GROUND_YAW 1.5f

/**
 * @brief The squares of an aircraft's radii of gyration in yaw and in roll, as shares of the square
 * of its wingspan. Its wings' mass, out toward their tips, lies as far from its yaw axis as from its
 * roll axis, and its engine ahead and its tail behind lie far from its yaw axis as well, so that it
 * turns about its yaw axis about as heavily as about its roll and pitch axes together, and never
 * more lightly than about its roll axis alone. The wheels' grip, ahead of its centre of gravity,
 * swings a short-winged fighter harder than a long-winged bomber, which turns about its middle
 * heavily. Turned more lightly than this, a fighter's swing on its wheels doubled in about a quarter
 * of a second, faster than its pilot could answer it with the rudder.
 */
#define PM_YAW_GYRATION .05f
#define PM_ROLL_GYRATION .03f

/**
 * @brief How far, in metres, below the aircraft the ground is sought, and the rate, per second, at
 * which its tail settles onto its skid when the air over its tailplane does not hold it up. An
 * aircraft is on the ground only while its landing gear touches it, within the hair that a move
 * stops short of it, a world's trace epsilon: aces's worlds set it to a centimetre. A probe that
 * reached further would snap an aircraft that crests a rise, or rolls off an edge, back onto the
 * ground, and have it clip along there in a flight that should leave it.
 */
#define PM_GROUND_PROBE .05f

/**
 * @brief How far over its back an aircraft is turned, as its up axis's height, when it lies on the ground as an
 * aircraft turned over does: it lies on the top of what it has, and does not move.
 */
#define PM_OVERTURNED -.25f

/**
 * @brief How far, in metres, a wingtip or a nose may turn into the ground at a slow speed.
 */
#define PM_TIP_REACH .1f

/**
 * @brief The fraction of the sideslip that a wind adds, on the ground, which turns an aircraft's nose
 * into the wind as the air strikes its fin: its wheels and tail skid hold the rest.
 */
#define PM_GROUND_WEATHERCOCK .3f

#define PM_TAIL_SETTLE 3.f

/**
 * @brief The most, in metres, that an aircraft rises in a move onto its wheels as its tail rises.
 */
#define PM_GROUND_RISE .5f

/**
 * @brief The height, in metres, by which an aircraft caught in the ground at a seam between its
 * brushes is lifted clear, to move on.
 */
#define PM_GROUND_LIFT .02f

/**
 * @brief The half width, in metres, of the box an aircraft meets the world with: its landing gear,
 * all but a point. A brush is met as its faces pushed out by the box, so where two of the ground's
 * brushes meet in a crease, a wide box rests on the neighbour's face, which stands above the real
 * ground, and starts its moves inside it. Its wingtips, nose and tail meet the world by their own
 * traces.
 */
#define PM_GEAR_WIDTH .1f

/**
 * @brief The share of its speed into the ground with which the landing gear throws an aircraft
 * back up, when it lands faster than PM_GEAR_BOUNCE, in metres per second, so that a firm landing
 * bounces.
 */
#define PM_GEAR_RESTITUTION .6f
#define PM_GEAR_BOUNCE .5f

/**
 * @brief The rate, in metres per second, at which the landing gear settles onto ground that it
 * hangs a hair above, when it comes down gently.
 */
#define PM_GEAR_SETTLE 1.f

/**
 * @brief The rate, per second, at which the ground rolls a landed aircraft's wings to its slope.
 */
#define PM_GEAR_LEVEL 4.f

/**
 * @brief The speed, in metres per second, below which the ground holds an aircraft that nothing
 * drives harder than its wheels and skid grip.
 */
#define PM_GEAR_HOLD .5f

/**
 * @brief How much harder the wheels and the tail skid hold an aircraft at rest, against rolling and
 * turning, than they drag it rolling: a skid that has stopped settles into the turf, and must be
 * broken out of it.
 */
#define PM_GEAR_STATIC 1.5f

/**
 * @brief The height, in metres, of a step in the ground that the landing gear rolls over: the seams
 * between the ground's brushes, which are not quite flush, rather than a wall that wrecks it. The
 * ground beneath an aircraft's middle may rise or fall from that beneath its wheels and skid by as
 * much, and its gear still stands on the ground beneath them.
 */
#define PM_GEAR_STEP .25f

/**
 * @brief How far, in metres, below the step height that every spawn is lifted by, a spawn point may
 * stand above the ground for its aircraft to start there at rest rather than in flight.
 */
#define PM_GROUND_START 8.f

/**
 * @return The aircraft that the move flies: the one that its stats name, or the first of the roster where it has none.
 */
static const PMoveAircraft *Pm_MoveAircraft(void) {
  return Pm_Aircraft(pm->stats ? pm->stats[STAT_AIRCRAFT] : 0);
}

/**
 * @return The statistic, in thousandths, as a fraction, or `fallback` if the move has none.
 */
static float Pm_Stat(int32_t stat, float fallback) {
  return pm->stats ? pm->stats[stat] / 1000.f : fallback;
}

/**
 * @return True if the switch, a statistic that is 1 or 0, is on, or `fallback` if the move has none.
 */
static bool Pm_Switch(int32_t stat, bool fallback) {
  return pm->stats ? pm->stats[stat] != 0 : fallback;
}

/**
 * @return The structures the aircraft has broken up into, as `PMoveLostSurfaces`.
 */
static int32_t Pm_Broken(void) {
  return pm->stats ? pm->stats[STAT_BROKEN] : 0;
}

/**
 * @return The health of the control surface, as a fraction, which is none if the structure that carries
 * it has broken away.
 */
static float Pm_Surface(int32_t stat) {

  const int32_t broken = Pm_Broken();

  if ((broken & PM_LOST_TAIL) && (stat == STAT_ELEVATOR || stat == STAT_RUDDER)) {
    return 0.f;
  }

  if ((broken & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT)) && stat == STAT_AILERONS) {
    return 0.f;
  }

  return Pm_Stat(stat, 1.f);
}

/**
 * @return The aircraft's mass, in kilograms, as the game weighs it with its fuel, bullets and bombs,
 * or its published loaded mass if the move has none. The game writes it whole, in kilograms.
 */
static float Pm_Mass(const PMoveAircraft *a) {
  return pm->stats && pm->stats[STAT_MASS] > 0 ? pm->stats[STAT_MASS] * (a->airship ? PM_AIRSHIP_MASS_UNIT : 1.f) : a->mass;
}

/**
 * @return The value, less the width of the band about zero that it must leave, and signed as it is.
 */
static float Pm_Deadband(float value, float width) {
  return copysignf(Maxf(0.f, fabsf(value) - width), value);
}

/**
 * @return The smooth step from 0 to 1 as `t` goes from 0 to 1, level at both ends.
 */
static float Pm_Smoothstep(float t) {
  t = Clampf01(t);
  return t * t * (3.f - 2.f * t);
}

/**
 * @return How much of the stick and the rudder the pilot can work: all of it at full health, and
 * less as they are wounded, the more as their wounds are graver. A light wound costs them little of
 * their strength, and one that leaves them near death nearly all of it: at half health they work
 * three quarters of the travel, and at a fifth a third, which is about as little of the rudder
 * against a spin as unwinds it.
 */
static float Pm_Pilot(void) {

  if (!pm->stats) {
    return 1.f;
  }

  const float health = Clampf01(pm->stats[STAT_HEALTH] / PM_PILOT_HEALTH);
  return health * (2.f - health);
}

/**
 * @return The angle, in radians from the angle at which it lifts nothing, at which the wing stalls
 * on the side of the angle of attack: its stalling angle, or PM_INVERTED_LIFT of it below.
 */
static float Pm_StallAngle(const PMoveAircraft *a, float alpha) {
  return alpha < 0.f ? PM_INVERTED_LIFT * a->stallAngle : a->stallAngle;
}

/**
 * @return How deeply the wing is stalled at the angle of attack: none at all short of PM_STALL_ONSET
 * of its stalling angle, and fully at PM_STALL_FULL, rising smoothly between, so that it neither
 * lurches as it stalls nor as it flies again.
 */
static float Pm_StallDepth(const PMoveAircraft *a, float alpha) {
  return Pm_Smoothstep((fabsf(alpha) / Pm_StallAngle(a, alpha) - PM_STALL_ONSET) / (PM_STALL_FULL - PM_STALL_ONSET));
}

/**
 * @return The share of the buffet that the wing shakes the aircraft with at the angle of attack:
 * none while it is well short of the stall, most through the band before and as it stalls, and less
 * as it is stalled through.
 */
static float Pm_BuffetDepth(const PMoveAircraft *a, float alpha) {
  const float x = fabsf(alpha) / Pm_StallAngle(a, alpha);
  return Pm_Smoothstep((x - PM_BUFFET_ONSET) / (PM_LIFT_PEAK - PM_BUFFET_ONSET))
       * (1.f - Pm_Smoothstep((x - PM_LIFT_PEAK) / (PM_STALL_FULL + .4f - PM_LIFT_PEAK)));
}

/**
 * @return A smooth pattern in -1 to 1 over the phases, three waves of unrelated lengths, which the
 * seed sets apart from another's.
 */
static float Pm_ShimmyWave(float u, float v, float w, float seed) {
  return (sinf(u + .3f * v + seed)
        + sinf(.43f * v - .7f * w + 2.1f * seed + 1.f)
        + sinf(1.9f * w + .2f * u + 3.3f * seed + 2.f)) / 3.f;
}

/**
 * @return How hard the airframe shimmies, in radians per second squared about the aircraft's pitch,
 * yaw and roll, at the dynamic pressure, in pascals: not at all while it is whole, nor once it has
 * broken up, which shakes it worse. The pattern is the aircraft's place in the air, along three
 * square headings, so that it shakes whichever way it flies, and by the movement's state alone.
 */
static Vec3 Pm_Shimmy(const PMoveAircraft *a, float pressure) {

  const float damage = Clampf01(1.f - Pm_Stat(STAT_AIRFRAME, 1.f));
  if (damage <= 0.f || Pm_Broken()) {
    return Vec3_Zero();
  }

  const float weakness = powf(damage, PM_SHIMMY_ONSET);

  const float stall = .5f * PM_AIR_DENSITY * a->stallSpeed * a->stallSpeed;
  const float top = .5f * PM_AIR_DENSITY * a->maxSpeed * a->maxSpeed;

  const float flow = Clampf01(pressure / stall) * Mixf(PM_SHIMMY_SLOW, 1.f, Clampf01((pressure - stall) / Maxf(top - stall, 1.f)));
  const float scale = weakness * flow;
  if (scale <= 0.f) {
    return Vec3_Zero();
  }

  const float k = 2.f * (float) M_PI / PM_SHIMMY_WAVELENGTH;
  const Vec3 o = pm->s.origin;

  const float u = k * Vec3_Dot(o, MakeVec3(.6f, .48f, .64f));
  const float v = k * Vec3_Dot(o, MakeVec3(-.8f, .36f, .48f));
  const float w = k * Vec3_Dot(o, MakeVec3(0.f, -.8f, .6f));

  return MakeVec3(scale * PM_SHIMMY_PITCH * Pm_ShimmyWave(u, v, w, 0.f),
                  scale * PM_SHIMMY_YAW * Pm_ShimmyWave(v, w, u, 1.f),
                  scale * PM_SHIMMY_ROLL * Pm_ShimmyWave(w, u, v, 2.f));
}

/**
 * @return The lift coefficient at the angle of attack, which follows a curve with no corner in it:
 * the wing lifts in proportion to its angle until the angle at which it begins to buffet, and its lift
 * rounds off to its peak at about its stalling angle, and then falls away as the flow leaves the wing,
 * to a little over half. The lift of an aircraft pulled to and through the peak does not stop, but
 * eases, and is not found again by easing the stick in one step, but as the nose comes down. Below
 * the angle at which it lifts nothing, the curve is the same, at the same slope, shrunk to the
 * cambered wing's earlier stall and smaller lift.
 */
static float Pm_LiftCoefficient(const PMoveAircraft *a, float alpha, float flaps) {

  const float angle = fabsf(alpha);
  const float stallAngle = Pm_StallAngle(a, alpha);
  const float x = angle / stallAngle;

  float lift;
  if (x <= PM_BUFFET_ONSET) {
    lift = x;
  } else if (x <= PM_LIFT_PEAK) {

    // a cubic from the end of the straight line, with its slope, to the peak, level
    const float width = PM_LIFT_PEAK - PM_BUFFET_ONSET;
    const float t = (x - PM_BUFFET_ONSET) / width;
    const float t2 = t * t, t3 = t2 * t;
    lift = (2.f * t3 - 3.f * t2 + 1.f) * PM_BUFFET_ONSET + (t3 - 2.f * t2 + t) * width + (3.f * t2 - 2.f * t3) * PM_LIFT_OVERSHOOT;
  } else {
    lift = Mixf(PM_LIFT_OVERSHOOT, PM_STALLED_LIFT, Pm_Smoothstep((x - PM_LIFT_PEAK) / PM_STALL_BREAK))
         * cosf(Minf(Maxf(0.f, angle - (PM_LIFT_PEAK + PM_STALL_BREAK) * stallAngle), (float) M_PI_2));
  }

  const float depth = Pm_StallDepth(a, alpha);
  return copysignf(a->liftMax * stallAngle / a->stallAngle * lift, alpha) + Mixf(1.f, .5f, depth) * flaps * PM_FLAPS_LIFT;
}

/**
 * @brief The spin's rate, which the movement keeps in its state's time: a signed fraction of one and
 * a half times PM_SPIN_RATE, to the right if it is positive.
 */
#define PM_SPIN_SCALE (1.5f * PM_SPIN_RATE / INT16_MAX)

/**
 * @return The rate, in radians per second, at which the aircraft spins about its flight path, to
 * the right if it is positive.
 */
static float Pm_SpinRate(void) {
  return (int16_t) pm->s.time * PM_SPIN_SCALE;
}

static void Pm_SetSpinRate(float rate) {
  pm->s.time = (uint16_t) (int16_t) lroundf(Clampf(rate / PM_SPIN_SCALE, -INT16_MAX, INT16_MAX));
}

/**
 * @return The vector `v` rotated by `radians` about the unit `axis`.
 */
static Vec3 Pm_Rotate(const Vec3 v, const Vec3 axis, float radians) {

  float s, c;
  SinCosf(radians, &s, &c);

  return Vec3_Add(Vec3_Add(Vec3_Scale(v, c), Vec3_Scale(Vec3_Cross(axis, v), s)),
                  Vec3_Scale(axis, Vec3_Dot(axis, v) * (1.f - c)));
}

/**
 * @return The Euler angles of the orthonormal axes, which may roll and pitch through any angle.
 */
static Vec3 Pm_Angles(const Vec3 forward, const Vec3 right, const Vec3 up) {

  const float horizontal = sqrtf(forward.x * forward.x + forward.y * forward.y);
  const float pitch = -Degrees(atan2f(forward.z, horizontal));

  // only with the nose exactly up or down do yaw and roll turn about the same axis, and roll is
  // taken as none; any wider, and the nose passing through the vertical is folded back each move
  if (horizontal < 1e-5f) {
    return MakeVec3(pitch, Degrees(atan2f(right.x, -right.y)), 0.f);
  }

  return MakeVec3(pitch, Degrees(atan2f(forward.y, forward.x)), Pm_Roll(right, up));
}

/**
 * @return True if striking a surface of the normal at the speed, with the aircraft as it is, wrecks
 * it: anything but a landing, wings level and nose up, on gear that takes the descent. One already
 * on its wheels pivots on them as it rolls, nose up or down, and is wrecked only as harshly as it
 * strikes, or as its propeller or a wingtip meets the ground.
 */
static bool Pm_Crashes(const PMoveAircraft *a, const Vec3 normal, float impact) {

  // an aircraft that has lost a wing or its tail does not land
  if (Pm_Broken() && impact > PM_BREAK_CRASH_SPEED) {
    return true;
  }

  // its landing gear takes a descent to its crash speed, and a harder one damages the airframe, but wrecks the
  // aircraft only at twice that: it is the ground that its gear takes, and whatever else it strikes, a wall or a roof,
  // wrecks it above its crash speed
  const bool ground = normal.z > PM_STEP_NORMAL;
  if (impact > (ground ? PM_WRECK_LANDING : 1.f) * a->crashSpeed) {
    return true;
  }

  if (impact > a->crashSpeed && ground) {
    mishaps |= PM_MISHAP_GEAR;
    mishapLanding = Maxf(mishapLanding, impact / a->crashSpeed - 1.f);
  }

  if (rolledOn) {
    return false;
  }

  // the attitude is read from the axes, because the view angles arrive from the network in
  // [0, 360), where a level wing may read 359 degrees. Down on a wing, or nose first, it lands on that, and
  // drags along on it
  if (normal.z > PM_STEP_NORMAL) {
    Vec3 forward, right, up;
    Vec3_Vectors(pm->s.viewAngles, &forward, &right, &up);

    const bool fast = Vec3_Length(pm->s.velocity) > PM_SCRAPE_WRECK * a->stallSpeed;

    if (fabsf(Pm_Roll(right, up)) > 30.f) {
      if (fast) {
        return true;
      }
      mishaps |= PM_MISHAP_WINGTIP;
    }

    if (forward.z < -sinf(Radians(15.f))) {
      if (fast) {
        return true;
      }

      // its nose and its belly meet the ground, whatever the aircraft: whether a propeller does is for the trace of the
      // blades' lowest tip, in Pm_StrikesWorld, since a pusher's is behind it
      mishaps |= PM_MISHAP_FUSELAGE;
    }
  }

  return false;
}

/**
 * @return The ground's slope under the aircraft along its heading, and across it, in degrees: its
 * pitch, nose up as the ground rises ahead, and its roll, right wing down as it falls to the right.
 */
static Vec2 Pm_GroundSlope(const Vec3 forward, const Vec3 normal) {

  const Vec3 heading = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  const Vec3 starboard = MakeVec3(heading.y, -heading.x, 0.f);

  return MakeVec2(Degrees(atan2f(-Vec3_Dot(normal, heading), normal.z)),
                  Degrees(atan2f(Vec3_Dot(normal, starboard), normal.z)));
}

/**
 * @return True if the propeller's blades reach a lowest point, which is then `tip`: they sweep a
 * disc about its hub, square to the nose, whose lowest point is that of the disc nearest straight
 * down. The nose held straight up or down, the disc is level, and none of it is lowest.
 */
static bool Pm_PropellerLowest(const PMovePropeller *propeller, const Vec3 forward, const Vec3 right, const Vec3 up, Vec3 *tip) {

  const Vec3 down = Vec3_Fmaf(Vec3_Scale(right, -right.z), -up.z, up);
  const float length = Vec3_Length(down);
  if (length < .01f) {
    return false;
  }

  const Vec3 hub = Vec3_Add(pm->s.origin, Pm_BodyOffset(propeller->hub, forward, right, up));
  *tip = Vec3_Fmaf(hub, propeller->radius / length, down);
  return true;
}

/**
 * @return True if the trace to the point struck the ground, which only damages an aircraft, and not a wall. A trace
 * that starts in the world has no plane to tell by: the point is in the ground if the world ends within twice the
 * aircraft's reach above it, and in a wall, or a building, if it does not.
 */
static bool Pm_IsGround(const PMoveAircraft *a, const CollisionTrace trace, const Vec3 point) {

  if (trace.startSolid) {
    return !pm->Trace(point, Vec3_Fmaf(point, 2.f * a->radius, Vec3_Up()), Box3_Zero()).allSolid;
  }

  return trace.plane.normal.z > PM_STEP_NORMAL;
}

/**
 * @return How far, in metres, the aircraft's extremities reach into the world at an attitude, the deepest of them, traced
 * from its middle. The ground it may stand on level, on its wheels and its skid, is not counted.
 */
static float Pm_Penetration(const PMoveAircraft *a, const Vec3 forward, const Vec3 right, const Vec3 up) {

  const Vec3 origin = pm->s.origin;
  float deepest = 0.f;

  for (int32_t i = 0; i < a->numExtremities; i++) {
    const Vec3 offset = Pm_BodyOffset(a->extremities[i], forward, right, up);
    const CollisionTrace trace = pm->Trace(origin, Vec3_Add(origin, offset), Box3_Zero());
    if (trace.fraction < 1.f && !Pm_IsGround(a, trace, Vec3_Add(origin, offset))) {
      continue;
    }
    if (trace.fraction < 1.f || trace.startSolid) {
      deepest = Maxf(deepest, (trace.startSolid ? 1.f : 1.f - trace.fraction) * Vec3_Length(offset));
    }
  }

  return deepest;
}

/**
 * @return True if an extremity of the aircraft, its nose, a wingtip or its tail, or the lowest tip
 * of a propeller's blades, is in the world, as a wingtip is that banks into the ground, or a
 * propeller as its nose goes over: traced from its middle to each, which it reaches through. None
 * is while all of its reach is clear of the world.
 */
static bool Pm_StrikesWorld(const PMoveAircraft *a) {

  const Vec3 origin = pm->s.origin;

  const CollisionTrace reach = pm->Trace(origin, origin, Box3fv(Vec3_Scale(Vec3_One(), 2.f * a->radius)));
  if (!reach.startSolid && !reach.allSolid) {
    return false;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(pm->s.viewAngles, &forward, &right, &up);

  // wings level, and the nose between level and ten degrees past the three-point attitude, its
  // wheels and its tail skid meet the ground before anything else. Its parts' boxes are coarser
  // than it is, their corners aft of the skid lower than its real tail, and a tail skid scraping
  // the ground as the aircraft rotates to fly off, or flares to land, wrecks nothing. A part that
  // meets a wall, or a building's side, is wrecked however the aircraft is held: its own box is
  // narrower than its wings, and would let a level wingtip pass into one
  const Vec2 slope = (pm->s.flags & PMF_ON_GROUND) ? Pm_GroundSlope(forward, pmoveLocals.ground.plane.normal) : Vec2_Zero();
  const float pitch = Pm_Pitch(forward) - slope.x;
  const float roll = Pm_Roll(right, up) - slope.y;
  const bool landing = pitch > -1.f && pitch < a->groundPitch + 10.f && fabsf(roll) < 5.f;

  for (int32_t i = 0; i < a->numExtremities; i++) {
    const Vec3 point = Vec3_Add(origin, Pm_BodyOffset(a->extremities[i], forward, right, up));

    const CollisionTrace trace = pm->Trace(origin, point, Box3_Zero());
    if (trace.fraction < 1.f && !(landing && trace.plane.normal.z > PM_STEP_NORMAL)) {

      // a wall wrecks it, and the ground only damages it: a wingtip drags along it, and its nose or tail
      // scrapes, or a hub strikes it
      if (!Pm_IsGround(a, trace, point) || Vec3_Length(pm->s.velocity) > PM_SCRAPE_WRECK * a->stallSpeed ||
          (!trace.startSolid && -Vec3_Dot(pm->s.velocity, trace.plane.normal) > a->crashSpeed)) {
        return true;
      }

      const Vec3 local = a->extremities[i];
      bool hub = false;
      for (int32_t j = 0; j < a->numPropellers; j++) {
        hub = hub || Vec3_Distance(local, a->propellers[j].hub) < .1f;
      }

      mishaps |= hub ? PM_MISHAP_PROPELLER : fabsf(local.y) > .25f * Pm_Wingspan(a) ? PM_MISHAP_WINGTIP : PM_MISHAP_FUSELAGE;
    }
  }

  // with the nose held over, a propeller's blades meet the ground first, a few tens of centimetres
  // from it with the tail up and level
  for (int32_t i = 0; i < a->numPropellers; i++) {

    Vec3 tip;
    if (!Pm_PropellerLowest(&a->propellers[i], forward, right, up, &tip)) {
      continue;
    }

    const CollisionTrace trace = pm->Trace(origin, tip, Box3_Zero());
    if (trace.fraction < 1.f && !(landing && trace.plane.normal.z > PM_STEP_NORMAL)) {
      if (!Pm_IsGround(a, trace, tip) || Vec3_Length(pm->s.velocity) > PM_SCRAPE_WRECK * a->stallSpeed ||
          (!trace.startSolid && -Vec3_Dot(pm->s.velocity, trace.plane.normal) > a->crashSpeed)) {
        return true;
      }

      mishaps |= PM_MISHAP_PROPELLER;
    }
  }

  return false;
}

/**
 * @brief The points of its landing gear that an aircraft stands on: its main wheels, one either
 * side of its centre line, and its tail skid, in its own space.
 */
static void Pm_GearContacts(const PMoveAircraft *a, Vec3 contacts[3]) {

  contacts[0] = MakeVec3(a->wheels.x, .5f * a->track, a->wheels.z);
  contacts[1] = MakeVec3(a->wheels.x, -.5f * a->track, a->wheels.z);
  contacts[2] = a->skid;
}

/**
 * @return True if the aircraft meets water, which a landplane can not land on, or touch at any speed
 * and fly on: its wheels dig in and throw it over, a wingtip cartwheels it, and a propeller's blades
 * shatter. That is its middle, its landing gear, an extremity, or the lowest tip of a propeller's
 * blades in water. The movement's traces pass through water, as a diver's do, so only this finds it.
 */
static bool Pm_StrikesWater(const PMoveAircraft *a) {

  const Vec3 origin = pm->s.origin;

  const Box3 reach = Box3_Translate(Box3fv(Vec3_Scale(Vec3_One(), 2.f * a->radius)), origin);
  if (!(pm->BoxContents(reach) & CONTENTS_MASK_LIQUID)) {
    return false;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(pm->s.viewAngles, &forward, &right, &up);

  Vec3 points[3 + MAX_AIRCRAFT_EXTREMITIES + MAX_AIRCRAFT_PROPELLERS + 1];
  int32_t numPoints = 0;

  Vec3 contacts[3];
  Pm_GearContacts(a, contacts);

  for (size_t i = 0; i < lengthof(contacts); i++) {
    points[numPoints++] = Vec3_Add(origin, Pm_BodyOffset(contacts[i], forward, right, up));
  }

  for (int32_t i = 0; i < a->numExtremities; i++) {
    points[numPoints++] = Vec3_Add(origin, Pm_BodyOffset(a->extremities[i], forward, right, up));
  }

  for (int32_t i = 0; i < a->numPropellers; i++) {
    if (Pm_PropellerLowest(&a->propellers[i], forward, right, up, &points[numPoints])) {
      numPoints++;
    }
  }

  points[numPoints++] = origin;

  for (int32_t i = 0; i < numPoints; i++) {
    if (pm->PointContents(points[i]) & CONTENTS_MASK_LIQUID) {
      return true;
    }
  }

  return false;
}

/**
 * @return True if the ground lies beneath the aircraft's landing gear, at its attitude: beneath
 * each of its wheels and its tail skid, sought straight down from above it. Then `rest` is the
 * height of its middle at which its gear stands on the ground, on whichever of them meets it
 * first, and `normal` is the ground's beneath its gear, through the ground under the three. The
 * ground's height under each moves smoothly as the aircraft rolls, though its slope steps at each
 * seam between its brushes, so neither the height that its gear stands at nor the slope that its
 * attitude follows steps as it rolls over one, as the slope beneath its middle does.
 */
static bool Pm_GearGround(const PMoveAircraft *a, const Vec3 forward, const Vec3 right, const Vec3 up, float *rest, Vec3 *normal) {

  Vec3 contacts[3], ground[3];
  Pm_GearContacts(a, contacts);

  *rest = -FLT_MAX;

  for (size_t i = 0; i < lengthof(contacts); i++) {
    const Vec3 offset = Pm_BodyOffset(contacts[i], forward, right, up);
    const Vec3 point = Vec3_Add(pm->s.origin, offset);

    const Vec3 start = MakeVec3(point.x, point.y, pm->s.origin.z + PM_GROUND_RISE);
    const Vec3 end = MakeVec3(point.x, point.y, Minf(point.z, pm->s.origin.z) - a->radius);

    const CollisionTrace trace = pm->Trace(start, end, Box3_Zero());
    if (trace.startSolid || trace.fraction == 1.f) {
      return false;
    }

    ground[i] = trace.end;
    *rest = Maxf(*rest, trace.end.z - offset.z);
  }

  *normal = Vec3_Normalize(Vec3_Cross(Vec3_Subtract(ground[0], ground[2]), Vec3_Subtract(ground[1], ground[2])));
  if (normal->z < 0.f) {
    *normal = Vec3_Negate(*normal);
  }

  return true;
}

/**
 * @return The ground's normal beneath the aircraft's landing gear, or straight up if its gear is
 * clear of the ground; and sets the box it meets the world with: about its landing gear, narrow,
 * its bottom as far below its middle as the ground beneath it lies when its gear stands on the
 * ground, so that the box meets the ground as its gear does. Clear of the ground, its bottom is at
 * its wheels or its tail skid, whichever reaches nearer the ground beneath it, at its attitude.
 */
static Vec3 Pm_GearBounds(const PMoveAircraft *a, const Vec3 forward, const Vec3 right, const Vec3 up) {

  Vec3 contacts[3];
  Pm_GearContacts(a, contacts);

  for (size_t i = 0; i < lengthof(contacts); i++) {
    contacts[i] = Pm_BodyOffset(contacts[i], forward, right, up);
  }

  Vec3 normal = Vec3_Up();
  float depth = 0.f;
  bool standing = false;

  const Vec3 beneath = Vec3_Fmaf(pm->s.origin, -a->radius, Vec3_Up());
  const CollisionTrace footing = pm->Trace(pm->s.origin, beneath, Box3_Zero());

  if (footing.fraction < 1.f && footing.plane.normal.z > PM_STEP_NORMAL) {
    normal = footing.plane.normal;

    // where the ground beneath its middle rises or falls from that beneath its gear by no more
    // than a step that its gear rolls over, the box stands where its gear stands; by more, as at
    // the brink of a cliff that its wheels have passed over, the ground beneath its gear is not
    // ground that it stands on, and the box stands on the ground beneath its middle
    float rest;
    Vec3 ground;
    if (Pm_GearGround(a, forward, right, up, &rest, &ground) && ground.z > PM_STEP_NORMAL) {
      depth = rest - footing.end.z;

      float plane = 0.f;
      for (size_t i = 0; i < lengthof(contacts); i++) {
        plane = Maxf(plane, -Vec3_Dot(contacts[i], ground) / ground.z);
      }

      if (fabsf(depth - plane) <= PM_GEAR_STEP) {
        normal = ground;
        standing = true;
      }
    }
  }

  // otherwise its bottom is at its wheels or its tail skid, whichever reaches nearer the ground of
  // the normal beneath its middle: their depth along the normal over its upward share, but for a
  // slope under its middle that its tail is not over, as at a crest, which would reach its gear
  // into the ground beyond what a move lifts it clear of, and stand it there
  if (!standing) {
    float level = 0.f, slope = 0.f;
    for (size_t i = 0; i < lengthof(contacts); i++) {
      level = Maxf(level, -contacts[i].z);
      slope = Maxf(slope, -Vec3_Dot(contacts[i], normal) / Maxf(normal.z, .5f));
    }
    depth = Minf(slope, level + .5f * PM_GROUND_RISE);
  }

  // turned over, it rests on the highest of its structure, which is now the lowest: its upper wings' tips, its nose and
  // its tail, and its box reaches down to them, where its gear, now uppermost, would have it sink into the ground
  if (up.z < PM_OVERTURNED) {
    for (int32_t i = 0; i < a->numExtremities; i++) {
      depth = Maxf(depth, -Pm_BodyOffset(a->extremities[i], forward, right, up).z);
    }
  }

  pm->bounds = MakeBox3(MakeVec3(-PM_GEAR_WIDTH, -PM_GEAR_WIDTH, -depth), MakeVec3(PM_GEAR_WIDTH, PM_GEAR_WIDTH, a->bounds.maxs.z));
  return normal;
}

/**
 * @return The ground's normal beneath the aircraft's landing gear, or straight up if its gear is
 * clear of the ground; and meets the world with the landing gear, at the aircraft's attitude: as
 * its gear reaches lower, by its tail rising or the ground rising beneath it, it rises on it,
 * rather than starting its move in the ground. A box that only touches the ground starts in it,
 * though a trace to it stops at it, so it rises to the world's trace epsilon above.
 */
static Vec3 Pm_RestOnGear(const PMoveAircraft *a, const Vec3 forward, const Vec3 right, const Vec3 up) {

  const Vec3 normal = Pm_GearBounds(a, forward, right, up);

  if (pm->Trace(pm->s.origin, pm->s.origin, pm->bounds).startSolid) {
    const Vec3 above = Vec3_Fmaf(pm->s.origin, PM_GROUND_RISE, Vec3_Up());
    const CollisionTrace rise = pm->Trace(above, Vec3_Fmaf(pm->s.origin, -TRACE_EPSILON, Vec3_Up()), pm->bounds);
    if (!rise.startSolid) {
      pm->s.origin = rise.end;

      // lifted onto its gear, it moves no further into the ground, and what it came down at may
      // wreck it: a short probe does not see it come, as a deep one did
      const float into = -Vec3_Dot(pm->s.velocity, normal);
      if (into > 0.f) {
        if (Pm_Crashes(a, normal, into)) {
          pm->s.flags |= PMF_CRASHED;
          pm->s.velocity = Vec3_Zero();
          return normal;
        }
        pm->s.velocity = Vec3_Fmaf(pm->s.velocity, into, normal);
      }
    }
  }

  return normal;
}

/**
 * @return True if the landing gear rolls over what the move struck, a step no higher than
 * PM_GEAR_STEP with ground beyond it, for the rest of the move's time, which it then moves.
 */
static bool Pm_StepGear(float time) {

  const CollisionTrace lift = pm->Trace(pm->s.origin, Vec3_Fmaf(pm->s.origin, PM_GEAR_STEP, Vec3_Up()), pm->bounds);
  if (lift.allSolid) {
    return false;
  }

  const CollisionTrace along = pm->Trace(lift.end, Vec3_Fmaf(lift.end, time, pm->s.velocity), pm->bounds);
  if (along.allSolid || (along.fraction < 1.f && along.plane.normal.z <= PM_STEP_NORMAL)) {
    return false;
  }

  const CollisionTrace land = pm->Trace(along.end, Vec3_Fmaf(along.end, -2.f * PM_GEAR_STEP, Vec3_Up()), pm->bounds);
  if (land.allSolid || land.fraction == 1.f || land.plane.normal.z <= PM_STEP_NORMAL) {
    return false;
  }

  pm->s.origin = land.end;
  return true;
}

/**
 * @brief Works the stick and rudder for a pilot who engages the auto-level, in the air: the
 * ailerons roll the wings level, the shortest way, and the elevator holds the flight path level as
 * far as the wing lifts short of the stall, and only as the wings come upright, so that it does not
 * pull an inverted or a banked aircraft toward the ground. In a spin, it holds the rudder against
 * the spin and the stick neutral, which unwinds it.
 */
static void Pm_AutoLevel(const PMoveAircraft *a, PMoveControls *controls, const Vec3 right, const Vec3 up, float alphaUp) {

  if (!Pm_Switch(STAT_AUTO_LEVEL, false) || (pm->s.flags & PMF_ON_GROUND)) {
    return;
  }

  if (pm->s.flags & PMF_SPINNING) {
    controls->rudder = (pm->s.flags & PMF_SPIN_RIGHT) ? -1.f : 1.f;
    controls->elevator = controls->aileron = 0.f;
    return;
  }

  const float roll = Pm_Roll(right, up);
  controls->aileron = Clampf(-roll / (a->rollRate * PM_AUTO_LEVEL_ROLL), -1.f, 1.f);

  const float ceiling = Clampf((PM_BUFFET_ONSET * a->stallAngle - PM_TRIM_ANGLE) / Maxf(alphaUp - PM_TRIM_ANGLE, .01f), 0.f, 1.f);
  controls->elevator = Clampf(-pm->s.velocity.z * PM_AUTO_LEVEL_CLIMB, -1.f, ceiling) * Maxf(0.f, up.z);
  controls->rudder = 0.f;
}

/**
 * @see bg_flight.h
 */
float Pm_Wingspan(const PMoveAircraft *a) {

  float span = 0.f;
  for (int32_t i = 0; i < a->numExtremities; i++) {
    span = Maxf(span, fabsf(a->extremities[i].y));
  }

  return 2.f * span;
}

/**
 * @return The height of an aircraft's propellers' hubs above its wheels' footing, over its
 * wheelbase: the share of its thrust that, pulling at its hubs, tips it forward about its wheels
 * onto them, off its tail skid.
 */
static float Pm_ThrustLever(const PMoveAircraft *a) {

  const float base = a->wheels.x - a->skid.x;
  if (base <= 0.f || a->numPropellers == 0) {
    return 0.f;
  }

  float height = 0.f;
  for (int32_t i = 0; i < a->numPropellers; i++) {
    height += a->propellers[i].hub.z - a->wheels.z;
  }

  return Maxf(0.f, height / (a->numPropellers * base));
}

/**
 * @brief A wingtip or its fuselage dragging along the ground, or a propeller striking it, slows the aircraft, holds it up
 * where it drags, and the distance that it drags is the damage that it does.
 */
static void Pm_Scrape(void) {

  if ((pm->s.flags & PMF_CRASHED) || !(mishaps & (PM_MISHAP_WINGTIP | PM_MISHAP_FUSELAGE | PM_MISHAP_PROPELLER))) {
    return;
  }

  const float speed = Vec3_Length(pm->s.velocity);
  const float drag = (mishaps & PM_MISHAP_PROPELLER) ? PM_PROPELLER_DRAG : PM_SCRAPE_DRAG;

  mishapScrape += speed * pmoveLocals.time;

  // and what drags on the ground holds it up, rather than letting it fall through
  pm->s.velocity.z = Maxf(pm->s.velocity.z, 0.f);
  pm->s.velocity = Vec3_Scale(pm->s.velocity, Clampf01(1.f - drag * pmoveLocals.time));
}

/**
 * @brief Moves the aircraft along its velocity, sliding along what it strikes, slowing as it rolls
 * on the ground, and wrecked if it strikes it badly, or with its nose, a wingtip or its tail, or
 * if it meets water.
 */
static void Pm_FlightClipMove_(const PMoveAircraft *a, float rolling, float drive) {

  // on its wheels, nearly stopped, with nothing driving it harder than its wheels and skid grip, it
  // is held where it stands, even on a slope: it moves not at all across the ground, where moving
  // by what the air's push added to its speed, and only then stopping, crept it downwind a little
  // each move. It still settles onto its gear, straight down
  const bool held = rolling > 0.f && drive < PM_GEAR_STATIC * rolling && Vec3_Length(pm->s.velocity) < PM_GEAR_HOLD;
  if (held) {
    pm->s.velocity.x = pm->s.velocity.y = 0.f;
  }

  float time = pmoveLocals.time;
  bool lifted = false;

  for (int32_t i = 0; i < 4 && time > 0.f; i++) {

    const Vec3 end = Vec3_Fmaf(pm->s.origin, time, pm->s.velocity);
    const CollisionTrace trace = pm->Trace(pm->s.origin, end, pm->bounds);

    // a box resting within a hair of the ground may start a move in it, at a seam between the
    // ground's brushes: it rises clear and tries again, and if it can not, it keeps its speed and
    // stands for this move, rather than stopping dead
    if (trace.allSolid) {
      if (!lifted) {
        lifted = true;
        const Vec3 above = Vec3_Fmaf(pm->s.origin, PM_GROUND_RISE, Vec3_Up());
        const CollisionTrace rise = pm->Trace(above, Vec3_Fmaf(pm->s.origin, PM_GROUND_LIFT, Vec3_Up()), pm->bounds);
        if (!rise.startSolid) {
          pm->s.origin = rise.end;
          pm->s.velocity.z = Maxf(0.f, pm->s.velocity.z);
          i--;
          continue;
        }
      }

      // banked steeply, a wheel to one side reaches deep, and the box with it, which a wingtip
      // nearer the ground has struck first
      if (!(pm->s.flags & PMF_CRASHED) && Pm_StrikesWorld(a)) {
        pm->s.flags |= PMF_CRASHED;
        pm->s.velocity = Vec3_Zero();
      }
      Pm_Scrape();
      return;
    }

    pm->s.origin = trace.end;

    if (trace.fraction == 1.f) {
      break;
    }

    // each entity once, as the common move records them, though the command's steps and bumps may
    // strike it again, so that it is touched once a command, whatever the pilot's frame rate
    if (trace.ent && pm->numTouched < PM_MAX_TOUCHS) {
      bool touched = false;
      for (int32_t i = 0; i < pm->numTouched && !touched; i++) {
        touched = pm->touched[i].ent == trace.ent;
      }
      if (!touched) {
        pm->touched[pm->numTouched++] = trace;
      }
    }

    time -= time * trace.fraction;

    const Vec3 normal = trace.plane.normal;
    const float impact = -Vec3_Dot(pm->s.velocity, normal);

    if (normal.z <= PM_STEP_NORMAL && Pm_StepGear(time)) {
      break;
    }

    if (!(pm->s.flags & PMF_CRASHED) && Pm_Crashes(a, normal, impact)) {
      pm->s.flags |= PMF_CRASHED;
    }

    if (pm->s.flags & PMF_CRASHED) {
      pm->s.velocity = Vec3_Zero();
      return;
    }

    pm->s.velocity = Vec3_Fmaf(pm->s.velocity, Maxf(0.f, impact) * 1.001f, normal);

    // a firm landing bounces on the landing gear
    if (normal.z > PM_STEP_NORMAL && impact > PM_GEAR_BOUNCE) {
      pm->s.velocity = Vec3_Fmaf(pm->s.velocity, impact * PM_GEAR_RESTITUTION, normal);
    }
  }

  // on its wheels, once in the move, they drag it, and held, or slowed now to a stop, it stands
  if (rolling > 0.f) {
    const float speed = Vec3_Length(pm->s.velocity);
    if (held || (speed < PM_GEAR_HOLD && drive < PM_GEAR_STATIC * rolling)) {
      pm->s.velocity = Vec3_Zero();
    } else if (speed > 0.f) {
      const float slowed = Maxf(0.f, speed - rolling * pmoveLocals.time);
      pm->s.velocity = Vec3_Scale(pm->s.velocity, slowed / speed);
    }
  }

  if (!(pm->s.flags & PMF_CRASHED) && (Pm_StrikesWorld(a) || Pm_StrikesWater(a))) {
    pm->s.flags |= PMF_CRASHED;
    pm->s.velocity = Vec3_Zero();
  }

  Pm_Scrape();
}

/**
 * @brief Moves the aircraft, as Pm_FlightClipMove_ does. On the ground, it stands on its gear as each
 * move begins, at the height that the ground beneath its wheels and skid holds it, and moves along
 * the slope of that ground; its box clears the ground beneath its middle by a step as it moves, so
 * that where that ground rises from the slope beneath its gear, across a seam, the box does not
 * strike it and throw the aircraft off its wheels.
 */
static void Pm_FlightClipMove(const PMoveAircraft *a, float rolling, float drive) {

  const Box3 bounds = pm->bounds;

  if (pm->s.flags & PMF_ON_GROUND) {
    pm->bounds.mins.z += PM_GEAR_STEP;
  }

  Pm_FlightClipMove_(a, rolling, drive);

  pm->bounds = bounds;
}

/**
 * @return How far the middle of each wing is from the aircraft's own middle, in metres.
 */
static float Pm_WingMiddle(const PMoveAircraft *a) {
  return .25f * Pm_Wingspan(a);
}

/**
 * @brief Reads the wakes at the middle of each wing, for the command.
 */
static void Pm_WingWakes(void) {

  wingWakes[0] = wingWakes[1] = Vec3_Zero();

  if (Pm_NumWakes()) {
    const PMoveAircraft *a = Pm_MoveAircraft();

    Vec3 right;
    Vec3_Vectors(pm->s.viewAngles, NULL, &right, NULL);

    wingWakes[0] = Pm_WakeAt(Vec3_Fmaf(pm->s.origin, -Pm_WingMiddle(a), right));
    wingWakes[1] = Pm_WakeAt(Vec3_Fmaf(pm->s.origin, Pm_WingMiddle(a), right));
  }
}

/**
 * @return The velocity of the air at the aircraft, which is the wind of the level at its height above
 * the ground, and the mean of what the wakes of the other aircraft blow at its wings. Its height is how far a
 * trace finds the ground below it, up to the wind's ceiling.
 */
static Vec3 Pm_Wind(void) {

  const Vec3 wake = Vec3_Mix(wingWakes[0], wingWakes[1], .5f);

  const PMoveWind *wind = Pm_GetWind();
  if (wind->speed <= 0.f && wind->gust <= 0.f && wind->turbulence <= 0.f) {
    return wake;
  }

  const Vec3 origin = pm->s.origin;
  const CollisionTrace below = pm->Trace(origin, Vec3_Fmaf(origin, -PM_WIND_PROBE, Vec3_Up()), Box3_Zero());

  return Vec3_Add(Pm_WindOverGround(origin, &below), wake);
}

/**
 * @brief Flies an airship for a step: it is held up where its gas holds it, and settles slowly to that height; its engines
 * hold it to a speed through the air, and its rudder turns it at the rate of its `yawRate`, by the air's pressure. It has no wing
 * to stall, no wheels and no bank: its nose follows its climb, a few degrees, and its wings are always level.
 */
static void Pm_AirshipStep(const PMoveAircraft *a, const PMoveControls *controls, const Vec3 wind) {

  const float dt = pmoveLocals.time;

  const float gas = 1.f - Pm_Stat(STAT_GAS_LOST, 0.f);
  const float mass = Pm_Mass(a);

  // its engines hold it to a speed, the cube root of the power to spare for the thin air's drag
  const float power = Pm_Ignition(a, Pm_Switch(STAT_MAGNETOS, true), pm->cmd.buttons) ? Pm_Stat(STAT_ENGINE_POWER, 1.f) : 0.f;
  const float relative = Pm_AirDensity(pm->s.origin.z);
  const float output = Pm_EngineOutput(a, controls, pm->s.origin.z, power);
  const float target = Minf(a->vne, a->maxSpeed * cbrtf(Clampf01(output) / Maxf(relative, .1f)));

  Vec3 forward;
  Vec3_Vectors(MakeVec3(0.f, pm->s.viewAngles.y, 0.f), &forward, NULL, NULL);

  const Vec3 air = Vec3_Subtract(pm->s.velocity, wind);
  float speed = Vec3_Dot(air, forward);
  speed += (target - speed) * Minf(1.f, dt / PM_AIRSHIP_SPEED_LAG);

  // the air's pressure on its rudder, which is none at rest, turns it
  const float flow = Clampf01(speed / Maxf(a->maxSpeed, 1.f));
  const float yaw = -controls->rudder * a->yawRate * flow * flow;
  pm->s.angularVelocity = Vec3_Zero();

  // it rises or sinks to where its lift is its weight, as slowly as such a hull does
  const float height = Pm_AirshipHeight(a, mass, gas);
  // one that has lost so much of its gas that it can not float at any height falls, the faster the less it has
  const float deficit = Clampf01(1.f - Pm_AirshipLift(a, pm->s.origin.z, gas) / mass);
  const float fall = PM_AIRSHIP_CLIMB + deficit * PM_AIRSHIP_FALL;

  const float asked = Clampf((height - pm->s.origin.z) / PM_AIRSHIP_SETTLE, -fall, PM_AIRSHIP_CLIMB)
                      + controls->elevator * PM_AIRSHIP_ELEVATOR * flow * flow;

  float climb = pm->s.velocity.z - wind.z;
  climb += (asked - climb) * Minf(1.f, dt / PM_AIRSHIP_VERTICAL_LAG);

  pm->s.viewAngles.y += yaw * dt;
  pm->s.viewAngles.x = -Clampf(Degrees(atan2f(climb, Maxf(speed, 1.f))), -PM_AIRSHIP_PITCH, PM_AIRSHIP_PITCH);
  pm->s.viewAngles.z = 0.f;
  pm->angles = pm->s.viewAngles;

  Vec3_Vectors(MakeVec3(0.f, pm->s.viewAngles.y, 0.f), &forward, NULL, NULL);
  pm->s.velocity = Vec3_Add(Vec3_Fmaf(Vec3_Scale(forward, speed), climb, Vec3_Up()), wind);

  Pm_FlightClipMove(a, 0.f, 0.f);
}

/**
 * @brief Flies the aircraft by its spec sheet: thrust, lift, drag and gravity accelerate it, and
 * its controls turn it, at rates that grow with the air flowing over them.
 * @details The elevator holds the nose at an angle of attack: at most, short of the last of its
 * travel, at the angle at which the wing lifts most or pulls the aircraft's g limit, whichever comes
 * first, so that it may be pulled hard at low speed but not broken at high speed; and with the last
 * of it, over the top of the wing's lift, to stall it. The lift curve rounds off into the peak
 * through a buffeting band, falls from it as the stall comes on, and rises again as the nose comes
 * down, without a step in it. A stall with the controls or the bank to one side drops a wing and
 * spins the aircraft, which builds as the autorotation takes hold and dies away as the rudder against
 * it unwinds it and the elevator, eased forward, unstalls the wing.
 * The rudder holds the nose at a sideslip, up to PM_SLIP_ANGLE, which turns the flight path, rolls
 * the aircraft by its dihedral, and slows it. Below about seven tenths of its stalling speed, its
 * controls do nothing at all, and they have their full effect from its stalling speed. A control
 * surface shot away, by its statistic, does nothing either.
 *
 * It turns as a body with inertia does. What the controls and the airflow ask of its pitch, yaw and
 * roll are targets, which its angular velocity approaches as an underdamped second-order system, so
 * that its nose rocks about the airflow and its wings about its roll, and the ailerons, which yaw
 * it away from the roll as they roll it, set up a Dutch roll that the rudder must work against. The
 * flags that mark it stalled and spinning follow from its state.
 *
 * The orientation is the movement's own, in its view angles, and is not the command's: the command
 * carries the controls. It is turned as axes, so that the aircraft may loop and roll through any
 * angle, and stored back as Euler angles.
 */
static void Pm_FlightStep(void) {

  const PMoveAircraft *a = Pm_MoveAircraft();
  const float dt = pmoveLocals.time;

  Vec3 forward, right, up;
  Vec3_Vectors(pm->s.viewAngles, &forward, &right, &up);

  // a new arrival enters the world in flight; or, from a spawn point on the ground, at rest on its
  // wheels and its tail skid, at its three-point attitude to the ground's slope. Every spawn is
  // lifted by the step height, so the ground is sought below that
  if (pm->s.flags & PMF_TIME_TELEPORT) {
    pm->s.flags &= ~(PMF_TIME_MASK | PMF_CRASHED | PMF_STALLED | PMF_SPINNING | PMF_SPIN_RIGHT);
    pm->s.time = 0;
    pm->s.angularVelocity = Vec3_Zero();

    const Vec3 below = Vec3_Fmaf(pm->s.origin, -(PM_STEP_HEIGHT + PM_GROUND_START), Vec3_Up());
    const CollisionTrace ground = pm->Trace(pm->s.origin, below, Box3_Zero());

    if (ground.fraction < 1.f && ground.plane.normal.z > PM_STEP_NORMAL) {
      const float yaw = Degrees(atan2f(forward.y, forward.x));

      // set on the ground beneath its middle, then on the ground beneath its gear, at its
      // attitude to that ground's slope
      Vec3 normal = ground.plane.normal;
      pm->s.origin = Vec3_Fmaf(ground.end, -a->wheels.z, Vec3_Up());

      for (int32_t i = 0; i < 2; i++) {
        const Vec2 slope = Pm_GroundSlope(forward, normal);
        Vec3_Vectors(MakeVec3(-(a->groundPitch + slope.x), yaw, slope.y), &forward, &right, &up);

        float rest;
        if (Pm_GearGround(a, forward, right, up, &rest, &normal)) {
          pm->s.origin.z = rest;
        }
      }

      pm->s.viewAngles = Pm_Angles(forward, right, up);
      pm->s.velocity = Vec3_Zero();
    } else {
      pm->s.velocity = Vec3_Scale(forward, .85f * a->maxSpeed);
    }
  }

  // the client game places the pilot's eye, from the aircraft's model
  pm->s.viewOffset = Vec3_Zero();

  // a wreck falls, and stops where it lands
  if (pm->s.flags & PMF_CRASHED) {
    pm->s.angularVelocity = Vec3_Zero();

    // it falls with the air, which carries it downwind until it lands, where it lies still
    const CollisionTrace resting = pm->Trace(pm->s.origin, Vec3_Fmaf(pm->s.origin, -PM_STEP_HEIGHT, Vec3_Up()), pm->bounds);
    const Vec3 wind = resting.fraction < 1.f || resting.startSolid ? Vec3_Zero() : Pm_Wind();
    pm->s.velocity = MakeVec3(wind.x, wind.y, pm->s.velocity.z - pm->s.params.gravity * dt);
    Pm_FlightClipMove(a, 0.f, 0.f);
    return;
  }

  PMoveControls controls = pm->s.type == PM_DEAD ? (PMoveControls) { 0 } : Pm_Controls(&pm->cmd);

  const float altitude = pm->s.origin.z;
  const float density = PM_AIR_DENSITY * Pm_AirDensity(altitude);

  // it flies through the air, which moves: its airspeed is what flies it, and its ground speed, which
  // its wheels and the world meet, is what is seen
  const Vec3 groundVelocity = pm->s.velocity;
  const Vec3 wind = Pm_Wind();

  if (a->airship) {
    Pm_AirshipStep(a, &controls, wind);
    return;
  }

  const Vec3 velocity = Vec3_Subtract(groundVelocity, wind);
  const float speed = Vec3_Length(velocity);
  const float pressure = .5f * density * speed * speed;

  // the air acts on the controls, as on the wing, by its pressure; the stall comes at that of the
  // stalling speed at sea level, at any altitude
  const float stallPressure = .5f * PM_AIR_DENSITY * a->stallSpeed * a->stallSpeed;
  const float airflow = Minf(1.f, pressure / stallPressure);
  const float authority = Clampf((pressure - .5f * stallPressure) / (.5f * stallPressure), 0.f, 1.f);

  Vec3 dir = forward;
  float alpha = 0.f, beta = 0.f;
  if (speed > 1.f) {
    dir = Vec3_Scale(velocity, 1.f / speed);
    alpha = atan2f(-Vec3_Dot(velocity, up), Vec3_Dot(velocity, forward)) + Radians(a->incidence);
    beta = atan2f(Vec3_Dot(velocity, right), Vec3_Dot(velocity, forward));
  }

  // it meets the world with its landing gear, sized for the ground beneath it, whose normal is its
  // footing, and on the ground its wing can not stall
  const Vec3 footing = Pm_RestOnGear(a, forward, right, up);

  // sought from above, so that standing on it, it is the world's trace epsilon above it, however
  // near it came
  const Vec3 above = Vec3_Fmaf(pm->s.origin, PM_GROUND_PROBE, Vec3_Up());
  const Vec3 below = Vec3_Fmaf(pm->s.origin, -PM_GROUND_PROBE, Vec3_Up());
  const CollisionTrace ground = pm->Trace(above, below, pm->bounds);
  const bool grounded = !ground.allSolid && ground.fraction < 1.f && ground.plane.normal.z > PM_STEP_NORMAL;

  // turned over on the ground, it lies there, on the top of its structure, and does not move: the pilot may work
  // the controls, and the surfaces move, but the airframe does not, and it is not flying
  if (grounded && up.z < PM_OVERTURNED) {

    // coming down on its back hard, or fast, wrecks it, as on its wheels or its wing: only a slow turning over lies there
    const float impact = -Vec3_Dot(pm->s.velocity, footing);
    if ((impact > 0.f && Pm_Crashes(a, footing, impact)) || Vec3_Length(pm->s.velocity) > PM_SCRAPE_WRECK * a->stallSpeed) {
      pm->s.flags |= PMF_CRASHED;
      pm->s.velocity = Vec3_Zero();
      return;
    }

    pmoveLocals.ground = ground;
    pm->s.velocity = Vec3_Zero();
    pm->s.angularVelocity = Vec3_Zero();
    pm->s.flags |= PMF_ON_GROUND;
    pm->s.flags &= ~(PMF_STALLED | PMF_SPINNING | PMF_SPIN_RIGHT);
    pm->s.time = 0;

    const float pilot = Pm_Pilot();
    flownControls = (PMoveControls) {
      .elevator = controls.elevator * pilot,
      .aileron = controls.aileron * pilot,
      .rudder = controls.rudder * pilot,
    };
    return;
  }

  if (grounded) {

    // the ground that its gear stands on is that beneath its wheels and skid, whose slope does not
    // step where that beneath its middle does
    pmoveLocals.ground = ground;
    pmoveLocals.ground.plane.normal = footing;

    // the gear takes what moves it into the ground, as a move that strikes it does, rather than
    // letting it gather there, where a move stops short of the ground. It stands on the ground
    // first, so that a bounce leaves from where the next comes down, and does not gather height
    const Vec3 normal = footing;
    const float impact = -Vec3_Dot(pm->s.velocity, normal);
    if (impact > 0.f) {
      if (Pm_Crashes(a, normal, impact)) {
        pm->s.flags |= PMF_CRASHED;
        pm->s.velocity = Vec3_Zero();
        return;
      }

      // a gentle contact lowers it onto the ground at a rate, rather than snapping it down the
      // hair that its wheels hang, which a hop over a crease in the ground would show as a pop
      const float gap = Maxf(0.f, pm->s.origin.z - ground.end.z);
      if (impact > PM_GEAR_BOUNCE) {
        pm->s.origin = ground.end;
      } else {
        pm->s.origin.z -= Minf(gap, PM_GEAR_SETTLE * dt);
      }
      pm->s.velocity = Vec3_Fmaf(pm->s.velocity, impact, normal);
      if (impact > PM_GEAR_BOUNCE) {
        pm->s.velocity = Vec3_Fmaf(pm->s.velocity, impact * PM_GEAR_RESTITUTION, normal);
      }
    }

    // the gear holds it up at the world's trace epsilon above the ground, where a move stops short
    // of it, as each move's weight carries it a little nearer: left there, it would sink further
    // each move, until it started one in the ground and Pm_RestOnGear lifted it the whole epsilon
    // at once, so that at rest or rolling it shook up and down by it several times a second
    if (!ground.startSolid) {
      pm->s.origin.z = Maxf(pm->s.origin.z, ground.end.z);
    }

    Pm_RestOnGear(a, forward, right, up);
    pm->s.flags |= PMF_ON_GROUND;
    pm->s.flags &= ~(PMF_STALLED | PMF_SPINNING | PMF_SPIN_RIGHT);
    pm->s.time = 0;
  }

  // on the ground its wing can not stall, and in the air how deeply it has is the angle's alone
  const float stall = grounded ? 0.f : Pm_StallDepth(a, alpha);
  const float buffet = grounded ? 0.f : Pm_BuffetDepth(a, alpha);
  const float flaps = a->flaps ? controls.flaps : 0.f;
  const float radiator = a->engine == PM_ENGINE_INLINE ? controls.radiator : 0.f;

  const float mass = Pm_Mass(a);
  const float weight = mass * pm->s.params.gravity;
  Vec3 force = MakeVec3(0.f, 0.f, -weight);

  // the ignition cut, by the magnetos or the blip switch, cuts the power at once, before the game's
  // word of it arrives
  const float power = Pm_Ignition(a, Pm_Switch(STAT_MAGNETOS, true), pm->cmd.buttons) ? Pm_Stat(STAT_ENGINE_POWER, 1.f) : 0.f;

  // the engine's speed lags its throttle, and what it delivers follows its speed: it delivers no
  // more than its speed settles to, as it catches after a blip, and the game's word of its speed
  // is what the client has
  const float rpm = pm->stats ? pm->stats[STAT_ENGINE_RPM] : -1.f;

  float output = Pm_EngineOutput(a, &controls, altitude, power);
  if (rpm >= 0.f) {
    output = Minf(output, Pm_OutputAtRpm(a, rpm, speed));
  }

  const float thrust = Pm_Thrust(a, output, speed);
  force = Vec3_Fmaf(force, thrust, forward);

  // the wings it has lost carry none of its lift
  const int32_t broken = Pm_Broken();
  const bool lostLeft = broken & PM_LOST_WING_LEFT, lostRight = broken & PM_LOST_WING_RIGHT, lostTail = broken & PM_LOST_TAIL;
  const float liftArea = a->wingArea * (1.f - PM_BREAK_WING_AREA * ((lostLeft ? 1.f : 0.f) + (lostRight ? 1.f : 0.f)));

  Vec3 liftDir = up;
  float lifted = 0.f, liftCoefficient = 0.f;
  if (speed > 1.f) {

    // flying along its up axis, as in a flat spin, the wing has no direction to lift in
    float liftFade;
    liftDir = Pm_LiftDirection(up, dir, &liftFade);

    const float lift = liftFade * Pm_LiftCoefficient(a, grounded ? Clampf(alpha, -PM_LIFT_PEAK * PM_INVERTED_LIFT * a->stallAngle, PM_LIFT_PEAK * a->stallAngle) : alpha, flaps);
    liftCoefficient = lift;

    force = Vec3_Fmaf(force, pressure * liftArea * lift, liftDir);
    lifted = pressure * liftArea * lift * liftDir.z;

    // the fuselage and fin, slipping, are pushed back as a flat plate is, by the sine of the slip, of
    // which the part across the flow is their side force: none with the air abeam, where it is all
    // their drag, nor from astern
    const Vec3 across = Vec3_Subtract(right, Vec3_Scale(dir, Vec3_Dot(right, dir)));
    force = Vec3_Fmaf(force, -pressure * a->wingArea * PM_SIDE_SLOPE * sinf(beta), across);

    float drag = a->dragZero + a->dragInduced * lift * lift + flaps * PM_FLAPS_DRAG + radiator * PM_RADIATOR_DRAG;
    drag += PM_SLIP_DRAG * sinf(beta) * sinf(beta);
    drag += PM_BREAK_DRAG * a->dragZero * (lostLeft || lostRight ? 1.f : 0.f);
    drag += stall * PM_STALL_DRAG * sinf(alpha) * sinf(alpha);
    force = Vec3_Fmaf(force, -pressure * a->wingArea * drag, dir);
  }

  // the rates at which the flight path turns, nose up and to the right, which the nose follows
  const float pathRate = speed > 1.f ? Vec3_Dot(force, liftDir) / (mass * speed) : 0.f;
  const float slipRate = speed > 1.f ? Vec3_Dot(force, Vec3_Normalize(Vec3_Subtract(right, Vec3_Scale(dir, Vec3_Dot(right, dir))))) / (mass * speed) : 0.f;

  // the angles of attack at which the wing stalls, or pulls the g limit, nose up and nose down. The
  // stick fully forward, slow, pushes the cambered wing through its negative stall, which comes sooner
  const float liftLimit = a->gLimit * weight / (Maxf(pressure, 1.f) * a->wingArea * PM_LIFT_SLOPE);
  const float alphaUp = Minf(PM_ELEVATOR_STALL * a->stallAngle, liftLimit);
  const float alphaOver = Minf(PM_ELEVATOR_OVER * a->stallAngle, liftLimit);
  const float alphaDown = -Minf(.8f * a->stallAngle, .6f * liftLimit);

  // a stalled wing's ailerons do little, as deeply as it is stalled, but the elevator holds the
  // nose up as well as ever
  const float pilot = Pm_Pilot();

  // the aid has nothing to hold level, in an aircraft that has come apart
  if (pm->s.type != PM_DEAD && !broken) {
    Pm_AutoLevel(a, &controls, right, up, alphaUp);
  }
  flownControls = (PMoveControls) {
    .elevator = controls.elevator * pilot,
    .aileron = controls.aileron * pilot,
    .rudder = controls.rudder * pilot,
  };
  // on the ground at power, the slipstream works the elevator and the rudder before the speed does;
  // and the rudder, which steers it on the ground, works as far as the air over it, all the way
  // down to a stop, where in the air it does nothing short of seven tenths of the stalling speed
  const float surface = grounded ? Maxf(authority, PM_SLIPSTREAM * output) : authority;
  const float steering = grounded ? Maxf(airflow, PM_SLIPSTREAM * output) : authority;
  const float elevator = controls.elevator * surface * pilot * Pm_Surface(STAT_ELEVATOR);
  const float aileron = controls.aileron * authority * pilot * Mixf(1.f, .4f, stall) * Pm_Surface(STAT_AILERONS);
  const float rudder = controls.rudder * steering * pilot * Pm_Surface(STAT_RUDDER);

  // the propeller's torque rolls the aircraft against its turn, and its slipstream and P-factor yaw
  // it, as the power grows and the air over its surfaces thins: the rigging trims them out at cruise
  const float torque = Pm_PropellerTorque(a, 1.f);
  const float cruise = Maxf(PM_RIG_SPEED * a->maxSpeed, PM_RIG_STALL * a->stallSpeed);
  const float rigged = PM_RIG_OUTPUT * a->stallSpeed * a->stallSpeed / (cruise * cruise);
  // just flown off, the wheels have only now left the ground: the torque they bore takes the
  // aircraft as the ground falls away, and the trim passes from its flying-off attitude to its
  // hands-off trim, so that the pilot has the height in which to answer the torque, and a stick
  // held centred climbs away, rather than the air's trim setting it back on the ground
  float aloft = 0.f;
  if (!grounded) {
    const CollisionTrace clearance = pm->Trace(pm->s.origin, Vec3_Fmaf(pm->s.origin, -PM_LIFT_OFF_HEIGHT, Vec3_Up()), pm->bounds);
    aloft = clearance.startSolid ? 0.f : Pm_Smoothstep(clearance.fraction);
  }

  const float excess = aloft * Maxf(0.f, output / Maxf(pressure / stallPressure, PM_TORQUE_PRESSURE_MIN) - rigged);

  const float gyro = Pm_EngineGyro(a, rpm >= 0.f ? rpm : Pm_EngineRpm(a, output > 0.f, output, speed));

  // with the stick centred, the tailplane holds the nose at its trim: on the ground at power, higher as
  // the air is too slow for the wing to carry the weight at the hands-off trim, to the angle that
  // flies the aircraft off; a stick moved a quarter of its travel either way holds it by its own
  // scale instead, so that how hard it pulls and how it stalls do not hang on the trim
  const float carries = weight / (Maxf(pressure, 1.f) * a->wingArea * PM_LIFT_SLOPE);
  const float onGround = Mixf(a->trimAngle, Clampf(carries, a->trimAngle, a->takeoffAngle), output);
  const float held = Mixf(onGround, a->trimAngle, aloft);
  const float trim = PM_TRIM_ANGLE + (held - PM_TRIM_ANGLE) * Clampf01(1.f - PM_TRIM_FADE * fabsf(elevator));
  float alphaCommand = trim + elevator * (elevator > 0.f ? alphaUp - trim : trim - alphaDown);

  // the last of the stick's travel pulls the nose on over the top of the wing's lift, to stall it;
  // and on the ground, the last of its forward travel holds the tail up past where the air would
  // hold the nose, as far as the air over the tail works the elevator, so that held there, the nose
  // goes on over until the propeller meets the ground
  alphaCommand -= PM_ELEVATOR_DROOP * a->trimAngle * Clampf01(1.f - Pm_Surface(STAT_ELEVATOR));

  alphaCommand += Maxf(0.f, alphaOver - alphaUp) * Pm_Smoothstep((elevator - PM_ELEVATOR_OVER_START) / (1.f - PM_ELEVATOR_OVER_START));
  if (grounded) {
    const float pushed = -controls.elevator * pilot * Pm_Surface(STAT_ELEVATOR);
    alphaCommand -= PM_GROUND_PUSH * surface * Pm_Smoothstep((pushed - PM_ELEVATOR_OVER_START) / (1.f - PM_ELEVATOR_OVER_START));
  }

  const float pitchMax = Radians(a->pitchRate), yawMax = Radians(a->yawRate), rollMax = Radians(a->rollRate);

  // the aircraft's rotation is its angular velocity, in the movement's state: its pitch rate, nose up,
  // its yaw rate, nose right, and its roll rate, right wing down. A spin turns it about its flight
  // path as well, at a rate of its own, which is kept apart so that the damping of the other
  // rotations does not fight it
  const Vec3 spinAxis = speed > 1.f ? dir : forward;
  float spinRate = Pm_SpinRate();
  Vec3 omega = pm->s.angularVelocity;

  // a developed spin holds its own nose up, whatever the elevator does; the rudder against the
  // spin unwinds it, and gives the elevator the nose back as it does
  alphaCommand = Mixf(alphaCommand, Maxf(alphaCommand, PM_SPIN_ALPHA), Clampf01(fabsf(spinRate) / PM_SPIN_RATE));

  // its tail rises as the air over its tailplane builds, to the angle the elevator holds, which
  // with the stick centred is the trim angle, and with it back is its three-point attitude, where
  // the ground stops its nose: it flies off once its wing carries it, sooner with the stick back.
  // The ground holds up the weight that its wing does not, so the flight path does not curve down
  const float path = grounded ? Maxf(0.f, pathRate) : pathRate;

  // the rotary engine's precession: pitching up yaws the nose toward the side of the propeller's
  // turn, which holds it at a slip that turns the flight path, and yawing it to that side pitches
  // the nose down, to the angle of attack that the elevator holds it at less. On the ground, the
  // nose pitches only as far as the skid lets it, and that precesses it, below
  const float precession = grounded ? 0.f : gyro * PM_GYRO_SLIP * Pm_Deadband(omega.x, PM_GYRO_DEADBAND);
  const float betaCommand = -rudder * PM_SLIP_ANGLE - precession + torque * PM_TORQUE_SLIP * excess;
  if (gyro != 0.f && !grounded) {
    alphaCommand -= gyro * PM_GYRO_PITCH * Pm_Deadband(omega.y, PM_GYRO_DEADBAND);
  }

  // the air damps what turns it, and the elevator and the airflow's stability hold the nose to an
  // angle of attack and a sideslip as springs do: a rate that follows the error, which carries it
  // past, as a body with inertia is
  const float damped = Maxf(airflow, PM_ROTATION_DRAG);

  const float pitchLimit = pitchMax * 2.f * PM_PITCH_DAMPING / PM_PITCH_NATURAL;
  const float pitchError = Clampf(alphaCommand - alpha, -pitchLimit, pitchLimit);
  // without its tail, nothing holds its nose to its angle of attack, or its sideslip: the springs
  // push it away, as far as it is lost, and its nose, with no tail to balance it, pitches down
  const float stability = lostTail && !grounded ? 1.f - (1.f + PM_BREAK_STABILITY) : 1.f;
  const float tailDamping = lostTail && !grounded ? .2f : 1.f;

  float pitchAccel = stability * airflow * PM_PITCH_NATURAL * PM_PITCH_NATURAL * pitchError
                   - 2.f * tailDamping * PM_PITCH_DAMPING * PM_PITCH_NATURAL * damped * (omega.x - airflow * path);
  if (lostTail && !grounded) {
    pitchAccel -= PM_BREAK_PITCH * pitchMax * Maxf(airflow, PM_BREAK_AIRFLOW);
  }

  const float yawLimit = yawMax * 2.f * PM_YAW_DAMPING / PM_YAW_NATURAL;

  // on the ground, its wheels hold it against the wind's swing: the sideslip that the air turns its
  // nose by is only a part of the wind's own, beyond that of its path along the ground
  float betaYaw = beta;
  if (grounded) {
    const float groundSpeed = Vec3_Length(groundVelocity);
    const float betaGround = groundSpeed > 1.f ? atan2f(Vec3_Dot(groundVelocity, right), Vec3_Dot(groundVelocity, forward)) : 0.f;
    betaYaw = betaGround + PM_GROUND_WEATHERCOCK * (beta - betaGround);
  }

  const float yawError = Clampf(betaYaw - betaCommand, -yawLimit, yawLimit);
  float yawAccel = stability * airflow * PM_YAW_NATURAL * PM_YAW_NATURAL * yawError
                 - 2.f * tailDamping * PM_YAW_DAMPING * PM_YAW_NATURAL * damped * (omega.y - airflow * slipRate);

  // the ailerons drag the wing they raise the less, and yaw the nose away from the roll, more as the
  // wing lifts more
  yawAccel -= PM_ADVERSE_YAW * aileron * rollMax * Mixf(PM_ADVERSE_YAW_FLOOR, 1.f, Clampf01(fabsf(liftCoefficient) / a->liftMax));

  // the ailerons ask for a roll rate, which the dihedral and the propeller's torque take from
  // a wing lost rolls the aircraft toward it, at a rate that no sideslip's dihedral can answer, and
  // yaws it a little toward the wing it has left
  const float lostSide = (lostLeft ? -1.f : 0.f) + (lostRight ? 1.f : 0.f);
  const float lostRoll = grounded ? 0.f : lostSide * PM_BREAK_ROLL * rollMax;
  if (lostSide != 0.f && !grounded) {
    yawAccel -= lostSide * PM_BREAK_YAW * yawMax * Maxf(airflow, PM_BREAK_AIRFLOW);
  }

  // a wake that blows up under one wing and down under the other rolls it: the wing it lifts is the wing that
  // rises, at the rate that the air's difference between them would turn it
  const float wakeRoll = -PM_WAKE_ROLL * airflow * Vec3_Dot(Vec3_Subtract(wingWakes[1], wingWakes[0]), up) / (2.f * Pm_WingMiddle(a));

  const float rollTarget = PM_AILERON_GAIN * aileron * rollMax - airflow * beta * PM_DIHEDRAL * Minf(1.f, a->rollRate / PM_DIHEDRAL_ROLL) - airflow * torque * PM_TORQUE_ROLL * rollMax * excess + lostRoll + wakeRoll;
  float rollAccel = 2.f * PM_ROLL_DAMPING * PM_ROLL_NATURAL * damped * (rollTarget - omega.z);

  // the wing buffets through the band before the stall, and drops toward the side that stalls the
  // deeper as the stall comes on: the side that the rudder, the aileron or the bank favours
  const float rudderCommand = controls.rudder * pilot * Pm_Surface(STAT_RUDDER);
  const float aileronCommand = controls.aileron * pilot * Pm_Surface(STAT_AILERONS);
  const float asymmetry = rudderCommand - .5f * aileronCommand + .5f * Clampf(-right.z, -1.f, 1.f) + 2.f * lostSide * PM_SPIN_ASYMMETRY;

  const float shake = 2.f * (float) M_PI * Vec3_Dot(pm->s.origin, MakeVec3(.57f, .74f, .35f)) / PM_BUFFET_WAVELENGTH;
  pitchAccel += PM_BUFFET * buffet * sinf(shake);
  rollAccel += PM_BUFFET * buffet * .8f * sinf(1.7f * shake + 1.f);

  // an airframe that the bullets have weakened shimmies in the air, the more the less is left of it
  if (!grounded) {
    const Vec3 shimmy = Pm_Shimmy(a, pressure);
    pitchAccel += shimmy.x;
    yawAccel += shimmy.y;
    rollAccel += shimmy.z;
  }

  const float drop = Clampf01((fabsf(alpha) / Pm_StallAngle(a, alpha) - PM_BUFFET_ONSET) / (PM_STALL_FULL - PM_BUFFET_ONSET));
  if (!grounded) {
    rollAccel += PM_WING_DROP * drop * Clampf(asymmetry / (2.f * PM_SPIN_ASYMMETRY), -1.f, 1.f);
  }

  // a stalled wing autorotates, and the spin feeds on itself and on whatever favours it: the faster
  // it turns, the harder the stalled wing is driven round. With the wing flying again it dies away
  float spinAccel = 0.f;
  if (!grounded) {
    const float side = fabsf(spinRate) > .05f * PM_SPIN_RATE ? copysignf(1.f, spinRate) : (fabsf(asymmetry) > PM_SPIN_ASYMMETRY ? copysignf(1.f, asymmetry) : 0.f);
    const float drive = Clampf01(PM_SPIN_AUTOROTATION * fabsf(spinRate) / PM_SPIN_RATE + PM_SPIN_FAVOUR * side * asymmetry);

    spinAccel = stall * PM_SPIN_BUILD * (side * PM_SPIN_RATE * drive - spinRate) - (1.f - stall) * PM_SPIN_DECAY * spinRate;
  }

  omega.x = Clampf(omega.x + pitchAccel * dt, -2.f * pitchMax, 2.f * pitchMax);
  omega.y = Clampf(omega.y + yawAccel * dt, -2.f * yawMax, 2.f * yawMax);
  const float rollLimit = (lostLeft || lostRight) ? PM_BREAK_ROLL_LIMIT : 2.f;
  omega.z = Clampf(omega.z + rollAccel * dt, -rollLimit * rollMax, rollLimit * rollMax);
  spinRate += spinAccel * dt;

  // on the ground, its wheels, ahead of its centre of gravity, and with its tail down its tail skid,
  // behind it, grip the ground as they slide across it, by the weight that each bears: they slide as
  // its path lies off its heading, and as its nose swings, which carries its wheels one way and its
  // skid the other. Their grip turns its path toward its heading, and turns its nose: the wheels'
  // toward the side that its path lies off, which feeds a swing, and the skid's away from it
  Vec3 grip = Vec3_Zero();
  float load = 0.f, gripYaw = 0.f, holdYaw = 0.f;
  if (grounded) {
    load = Clampf01(1.f - lifted / weight);

    const Vec3 normal = footing;
    const Vec3 heading = Vec3_Normalize(Vec3_Subtract(forward, Vec3_Scale(normal, Vec3_Dot(forward, normal))));
    const Vec3 side = Vec3_Cross(heading, normal);

    const float along = Maxf(fabsf(Vec3_Dot(groundVelocity, heading)), PM_GEAR_ROLL);
    const float across = Vec3_Dot(groundVelocity, side);
    const float yawRate = pm->s.angularVelocity.y;

    const float relative = Degrees(asinf(Clampf(Vec3_Dot(forward, normal), -1.f, 1.f)));
    const float down = a->groundPitch > 0.f ? Clampf01(relative / a->groundPitch) : 0.f;
    const float bearing = pm->s.params.gravity * normal.z * load;
    const float tail = PM_SKID_SHARE * down;

    // its centre of gravity lies as far behind its wheels, along its wheelbase, as its skid's share
    // of the weight, which balances the wheels' about it
    const float base = a->wheels.x - a->skid.x;
    const float ahead = PM_SKID_SHARE * base, behind = base - ahead;

    const float wheels = -bearing * (1.f - tail) * Clampf(PM_GEAR_CORNERING * atan2f(across + yawRate * ahead, along), -PM_GEAR_FRICTION, PM_GEAR_FRICTION);
    const float skid = -bearing * tail * Clampf(PM_SKID_CORNERING * atan2f(across - yawRate * behind, along), -PM_GEAR_FRICTION, PM_GEAR_FRICTION);

    const float span = Pm_Wingspan(a);
    gripYaw = (ahead * wheels - behind * skid) / (PM_YAW_GYRATION * span * span);
    grip = Vec3_Scale(side, wheels + skid);

    // at rest, it turns, if at all, about its wheels, which roll, one forward and one back, while its
    // skid, settled into the turf, must plough sideways through it, across the whole of its wheelbase:
    // they hold it against turning as hard as they hold it against rolling, at their arms
    holdYaw = PM_GEAR_STATIC * bearing * (PM_SKID_FRICTION * down * base + PM_WHEEL_FRICTION * .5f * a->track) / (PM_YAW_GYRATION * span * span);
  }

  // what turns it on the ground is the swing of the propeller and the rudder: the torque presses
  // one wheel harder, the slipstream's spiral strikes the fin and the P-factor of the tail-down
  // propeller pulls it round, all to the side opposite its turn, and the tail skid's friction resists
  // with the tail down. They turn it as hard as they ask, against the slipstream over its fin, until
  // the air builds and turns it as in flight. Its yaw is carried from move to move, and its wheels'
  // grip feeds a swing once it starts: their grip, which turns its path after its nose, turns its
  // nose on, faster, so that a swing not caught with rudder grows into a ground loop, from above a
  // crawl, where its skid holds it, to near its flying speed, where its fin does. Its nose chases the
  // angle the elevator holds
  bool standing = false;
  if (grounded) {
    const float down = a->groundPitch > 0.f ? Clampf01(Pm_Pitch(forward) / a->groundPitch) : 0.f;
    const float spiral = 1.f / (1.f + (speed / PM_SWING_SPEED) * (speed / PM_SWING_SPEED));

    const float swing = -Pm_PropellerTorque(a, output) * PM_SWING_RATE * (PM_SWING_TORQUE * load + PM_SWING_SPIRAL * spiral + PM_SWING_PFACTOR * down)
                        * (1.f - PM_SKID_HOLD * down);

    // with the engine closed, the tail stays on its skid unless the pilot pushes the stick forward to
    // raise it: the slipstream that lifts it at power is not there to
    float pursuit = Clampf((alphaCommand - alpha) * PM_GROUND_PITCH_RESPONSE, -pitchMax, pitchMax);
    if (controls.elevator >= 0.f) {
      pursuit = Maxf(pursuit, -pitchMax * output);
    }

    const float yawRate = pm->s.angularVelocity.y;
    float turn = yawRate + ((1.f - airflow) * PM_GROUND_YAW * (swing + rudder * yawMax - steering * yawRate) + yawAccel + gripYaw) * dt;

    // and at rest, they hold it against all of that, up to what they grip at rest, which a gale abeam
    // breaks it out of, to swing it into the wind: a breeze, or a propeller ticking over, turns it not
    // at all, where a grip that only damped its turning let the least of them creep it round
    standing = Vec3_Length(groundVelocity) < PM_GEAR_HOLD && fabsf(turn) <= holdYaw * dt;
    if (standing) {
      turn = 0.f;
    }

    omega = MakeVec3(airflow * (path + pursuit), Clampf(turn, -2.f * yawMax, 2.f * yawMax), pm->s.angularVelocity.z);
    spinRate = 0.f;
  }

  pm->s.angularVelocity = omega;
  Pm_SetSpinRate(spinRate);

  // pitching up turns about right, yawing right about down, and rolling right about forward, and a
  // spin autorotates the aircraft about its flight path, which keeps the wing stalled
  const Vec3 rotation = Vec3_Fmaf(Vec3_Add(Vec3_Add(Vec3_Scale(right, omega.x), Vec3_Scale(up, -omega.y)), Vec3_Scale(forward, omega.z)), spinRate, spinAxis);

  // the flags that the HUD, the sounds and the bots read follow from how it flies, with some
  // hysteresis so that they do not chatter at their thresholds: a wing is stalled as it passes the
  // peak of its lift, and the aircraft spinning as its autorotation takes hold
  if (!grounded) {
    const bool spinning = fabsf(spinRate) > (pm->s.flags & PMF_SPINNING ? PM_SPINNING_OFF : PM_SPINNING_ON) * PM_SPIN_RATE;
    const bool stalled = spinning || stall > ((pm->s.flags & PMF_STALLED) ? PM_STALLED_OFF : PM_STALLED_ON);

    pm->s.flags &= ~(PMF_STALLED | PMF_SPINNING | PMF_SPIN_RIGHT);
    pm->s.flags |= (stalled ? PMF_STALLED : 0) | (spinning ? PMF_SPINNING : 0) | (spinning && spinRate > 0.f ? PMF_SPIN_RIGHT : 0);
  }

  float rate;
  const Vec3 axis = Vec3_NormalizeLength(rotation, &rate);
  if (rate > 0.f) {
    forward = Pm_Rotate(forward, axis, rate * dt);
    right = Pm_Rotate(right, axis, rate * dt);
  }

  forward = Vec3_Normalize(forward);
  right = Vec3_Normalize(Vec3_Subtract(right, Vec3_Scale(forward, Vec3_Dot(right, forward))));
  up = Vec3_Cross(right, forward);

  // on the ground, its wheels roll its wings to the ground's slope, and its tail skid holds its
  // nose up no further above the slope than its three-point attitude, where its tail settles until
  // the air holds it up. Nothing but the elevator holds its nose up as its tail rises past level:
  // pushed over, it pivots on its wheels until its propeller, or its nose, meets the ground
  float rolling = 0.f, drive = 0.f;
  if (grounded) {
    const Vec3 normal = footing;
    const Vec2 slope = Pm_GroundSlope(forward, normal);
    const float yaw = Degrees(atan2f(forward.y, forward.x));

    float pitch = Pm_Pitch(forward) - slope.x;
    pitch += (a->groundPitch - pitch) * Minf(1.f, PM_TAIL_SETTLE * (1.f - airflow) * dt);
    pitch = Minf(pitch, a->groundPitch);

    // a rotary's tail rising or settling precesses it, as pitching it does in the air: by the whole
    // of the move's pitch, as the elevator turned it and as its tail settled; but not while its
    // wheels and skid hold it, as they hold it against the rest
    Vec3 began;
    Vec3_Vectors(pm->s.viewAngles, &began, NULL, NULL);
    const float before = Pm_Pitch(began) - slope.x;
    const float turned = yaw + (dt > 0.f && !standing ? -Degrees(gyro * PM_GYRO_SLIP * Radians(pitch - before)) : 0.f);

    // the turn that its wheels' grip makes tips it toward its outside wheel, its centre of gravity
    // standing above them: as far as the weight its wheels bear holds it down, it stands on both,
    // and rolls to the ground's slope; harder, it rolls up onto its outside wheel, faster as it goes,
    // until its wingtip meets the ground, or the turn eases and it falls back onto both
    float lean = Radians(ClampEuler(Pm_Roll(right, up) - slope.y + 180.f) - 180.f);
    float tip = pm->s.angularVelocity.z;

    const float height = -a->wheels.z, half = .5f * a->track, span = Pm_Wingspan(a);
    const float inertia = height * height + half * half + PM_ROLL_GYRATION * span * span;
    const float bearing = pm->s.params.gravity * normal.z * load;
    const float lateral = Vec3_Dot(grip, right);

    const float side = tip != 0.f ? (lean != 0.f ? copysignf(1.f, lean) : copysignf(1.f, tip)) : (lateral > 0.f ? -1.f : 1.f);
    const float over = Maxf(0.f, side * lean);
    const float tipping = (-side * lateral * (height * cosf(over) + half * sinf(over)) - bearing * (half * cosf(over) - height * sinf(over))) / inertia
                        - 2.f * PM_ROLL_DAMPING * PM_ROLL_NATURAL * airflow * side * tip;

    if (tip != 0.f || tipping > 0.f) {
      tip += side * tipping * dt;
      lean += tip * dt;
      if (side * lean <= 0.f && side * tip <= 0.f) {
        lean = tip = 0.f;
      }
    } else {
      lean -= lean * Minf(1.f, PM_GEAR_LEVEL * dt);
    }

    pm->s.angularVelocity.z = tip;
    const float roll = slope.y + Degrees(lean);

    Vec3_Vectors(MakeVec3(-(pitch + slope.x), turned, roll), &forward, &right, &up);

    // the wheels and the skid grip: the path turns toward the heading, as the aircraft swings
    pm->s.velocity = Vec3_Fmaf(pm->s.velocity, dt, grip);

    // its skid bears its share of the weight with its tail down, less what its propeller's thrust,
    // pulling at its hub above its wheels, tips forward onto them; it ploughs the turf against what it
    // bears, and its wheels roll against the rest
    const float skid = a->groundPitch > 0.f ? Clampf01(pitch / a->groundPitch) : 0.f;
    const float borne = weight * normal.z * load;
    const float tail = Maxf(0.f, PM_SKID_SHARE * skid * borne - thrust * Pm_ThrustLever(a));
    rolling = (PM_WHEEL_FRICTION * (borne - tail) + PM_SKID_PLOUGH * tail) / mass;

    // what drives it along the ground: gravity down the slope, its thrust, and the air. Its wheels
    // roll along its heading, but not across it: there they and its skid grip the turf as hard as
    // they grip it sliding, and what drives it across counts against that grip, as what drives it
    // along counts against their drag
    const Vec3 along = Vec3_Fmaf(force, -Vec3_Dot(force, normal), normal);
    const Vec3 heading = Vec3_Normalize(Vec3_Fmaf(forward, -Vec3_Dot(forward, normal), normal));
    const float ahead = Vec3_Dot(along, heading), abeam = Vec3_Dot(along, Vec3_Cross(heading, normal));
    const float grips = PM_GEAR_FRICTION * pm->s.params.gravity * normal.z * load;
    drive = hypotf(ahead, abeam * PM_GEAR_STATIC * rolling / Maxf(grips, FLT_EPSILON)) / mass;

    Pm_RestOnGear(a, forward, right, up);
  }

  // slowly, below the speed that a strike wrecks it at, the ground holds it: a wingtip, its nose or its propeller does
  // not turn deeper into the ground, and the aircraft stops turning where it touches and rests there, the stick working
  // against it as it will, and the drag of what touches is its damage
  if (!(pm->s.flags & PMF_CRASHED) && Vec3_Length(pm->s.velocity) <= PM_SCRAPE_WRECK * a->stallSpeed) {

    Vec3 f, r, u;
    Vec3_Vectors(pm->s.viewAngles, &f, &r, &u);

    // not as it lands on its wheels and its skid, wings level, with its nose up
    const bool tipped = fabsf(Pm_Roll(right, up)) > 20.f || forward.z < -sinf(Radians(15.f));

    // how deep it is in the ground as it lies, which is asked of it once, and only if it is tipped
    const float deep = tipped ? Pm_Penetration(a, forward, right, up) : 0.f;

    if (deep > PM_TIP_REACH && deep > Pm_Penetration(a, f, r, u)) {
      forward = f, right = r, up = u;
      pm->s.angularVelocity = Vec3_Zero();
      mishaps |= fabsf(Pm_Roll(right, up)) > 20.f ? PM_MISHAP_WINGTIP : PM_MISHAP_FUSELAGE;
    }
  }

  pm->s.viewAngles = Pm_Angles(forward, right, up);
  pm->angles = pm->s.viewAngles;

  pm->s.velocity = Vec3_Fmaf(pm->s.velocity, dt / mass, force);

  Pm_FlightClipMove(a, rolling, drive);
}

/**
 * @brief The longest step, in milliseconds, that the flight model integrates in. Its springs, the
 * shortest of which has a natural frequency of about PM_PITCH_NATURAL radians a second, are
 * integrated explicitly, which is accurate for a step well short of their period (the fastest, the
 * pitch's, is some eight radians a second) and drifts as it lengthens, so that a pilot at 30 frames
 * a second flew a different aircraft from one at 125. Eight is the step that the aircraft were fitted and tested at (125 Hz, the fastest a client
 * commands), so a command of that length or less is one step, and flies exactly as it did.
 */
#define PM_FLIGHT_STEP_MSEC 8

/**
 * @brief Flies the aircraft through the command, in steps of no more than PM_FLIGHT_STEP_MSEC, so
 * that the aircraft flown does not depend on the rate at which the pilot's client commands it. The
 * controls and the wind belong to the command and are the same in every step; the move's flags that
 * Pm_Init clears for each command are cleared for each step, so that what a step finds is its own.
 */
static void Pm_FlightMove(void) {

  const float time = pmoveLocals.time;
  const int32_t steps = Maxi(1, (pm->cmd.msec + PM_FLIGHT_STEP_MSEC - 1) / PM_FLIGHT_STEP_MSEC);

  pmoveLocals.time = time / steps;

  Pm_WingWakes();

  for (int32_t i = 0; i < steps; i++) {
    if (i) {
      pm->s.flags &= ~PMF_ON_GROUND;
    }
    Pm_FlightStep();
  }

  pmoveLocals.time = time;
}

/**
 * @brief Flies toward the command's intent, at no more than the spectator speed. Friction acts on
 * no less than the stop speed, so that letting go brings the flight to rest.
 */
static void Pm_FlyMove(void) {

  // at rest below a hundredth of the stop speed, as Quetoo's movement is below 1 of its 100; a
  // fixed 1 would discard the little speed a short command adds at a metre per unit
  const float speed = Vec3_Length(pm->s.velocity);
  if (speed < pm->s.params.speedStop * .01f) {
    pm->s.velocity = Vec3_Zero();
  } else {
    const float control = Maxf(pm->s.params.speedStop, speed);
    const float drop = Maxf(0.f, pm->s.params.frictionSpectator) * control * pmoveLocals.time;
    pm->s.velocity = Vec3_Scale(pm->s.velocity, Maxf(0.f, speed - drop) / speed);
  }

  Vec3 dir = Vec3_Zero();
  dir = Vec3_Fmaf(dir, pm->cmd.forward, pmoveLocals.forward);
  dir = Vec3_Fmaf(dir, pm->cmd.right, pmoveLocals.right);
  dir.z += pm->cmd.up;

  float intent;
  dir = Vec3_NormalizeLength(dir, &intent);
  intent = Clampf(intent, 0.f, Maxf(0.f, pm->s.params.speedSpectator));

  const float add = intent - Vec3_Dot(pm->s.velocity, dir);
  if (add > 0.f) {
    const float accel = Minf(add, Maxf(0.f, pm->s.params.accelSpectator) * pmoveLocals.time * intent);
    pm->s.velocity = Vec3_Fmaf(pm->s.velocity, accel, dir);
  }

  pm->s.origin = Vec3_Fmaf(pm->s.origin, pmoveLocals.time, pm->s.velocity);
}

/**
 * @return True if the move flies an aircraft, rather than a spectator.
 */
static bool Pm_IsFlight(void) {
  return pm->s.type == PM_NORMAL || pm->s.type == PM_DEAD;
}

/**
 * @brief Initializes the move: bounds, angles, timing and directional vectors.
 */
static void Pm_Init(void) {

  pm->bounds = pm->s.type == PM_DEAD ? pm->s.params.boundsDead : Pm_Bounds(&pm->s.params, false);

  pm->numTouched = 0;
  pm->waterLevel = WATER_NONE;
  pm->waterType = 0;
  pm->step = 0.f;

  pm->s.flags &= ~(PMF_ON_GROUND | PMF_ON_LADDER | PMF_JUMPED | PMF_UNDER_WATER);

  if (Pm_IsFlight()) {
    pm->angles = pm->s.viewAngles;
  } else {
    pm->s.viewAngles = pm->cmd.angles;
    pm->angles = Vec3_Add(pm->cmd.angles, pm->s.deltaAngles);

    // clamp pitch to prevent the player from looking up or down more than 90º
    if (pm->angles.x > 90.f && pm->angles.x < 270.f) {
      pm->angles.x = 90.f;
    } else if (pm->angles.x <= 360.f && pm->angles.x >= 270.f) {
      pm->angles.x -= 360.f;
    }
  }

  memset(&pmoveLocals, 0, sizeof(pmoveLocals));

  pmoveLocals.previousOrigin = pm->s.origin;
  pmoveLocals.previousVelocity = pm->s.velocity;
  pmoveLocals.time = pm->cmd.msec * .001f;

  Vec3_Vectors(pm->angles, &pmoveLocals.forward, &pmoveLocals.right, &pmoveLocals.up);
}

/**
 * @see bg_flight.h
 */
PMoveControls Pm_FlownControls(void) {
  return flownControls;
}

/**
 * @see bg_flight.h
 */
float Pm_LoadFactor(void) {
  return loadFactor;
}

/**
 * @see bg_flight.h
 */
bool Pm_Struck(Vec3 *velocity) {

  if (velocity) {
    *velocity = struckVelocity;
  }

  return struck;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_Mishap(float *landing, float *scrape) {

  if (landing) {
    *landing = Minf(mishapLanding, 1.f);
  }

  if (scrape) {
    *scrape = mishapScrape;
  }

  return mishaps;
}

/**
 * @brief Called by the game and the client game to update the player's
 * authoritative or predicted movement state, respectively.
 */
void Pm_Move(PMove *move) {
  pm = move;

  flownControls = (PMoveControls) { 0 };
  loadFactor = 1.f;
  rolledOn = pm->s.flags & PMF_ON_GROUND;

  struck = false;
  struckVelocity = Vec3_Zero();
  mishaps = 0;
  mishapLanding = mishapScrape = 0.f;

  const bool crashed = (pm->s.flags & PMF_CRASHED) && !(pm->s.flags & PMF_TIME_TELEPORT);
  const bool teleported = pm->s.flags & PMF_TIME_TELEPORT;

  Pm_Init();

  if (pm->s.type == PM_FREEZE) { // no movement
    return;
  }

  if (Pm_IsFlight()) {
    Pm_FlightMove();

    if (!crashed && (pm->s.flags & PMF_CRASHED)) {
      struck = true;
      struckVelocity = pmoveLocals.previousVelocity;
    }

    // what the aircraft feels is what moves it but its weight: the air, its engine, and the ground
    // beneath its wheels, which holds it at 1 g standing; an arrival's velocity is not a move's
    const float time = pm->cmd.msec * .001f;
    if (time > 0.f && !teleported) {
      const float gravity = Maxf(1.f, pm->s.params.gravity);
      const Vec3 acceleration = Vec3_Scale(Vec3_Subtract(pm->s.velocity, pmoveLocals.previousVelocity), 1.f / time);

      Vec3 up;
      Vec3_Vectors(pm->s.viewAngles, NULL, NULL, &up);
      loadFactor = Vec3_Dot(Vec3_Add(acceleration, MakeVec3(0.f, 0.f, gravity)), up) / gravity;
    }
  } else {
    Pm_FlyMove();
  }
}

/**
 * @see bg_flight.h
 */
void Pm_FlyWreck(PMove *move, const PMoveControls *controls, float dt) {

  move->s.type = PM_NORMAL;

  move->cmd = (PMoveCmd) {
    .msec = (uint8_t) lroundf(dt * 1000.f),
  };
  Pm_EncodeControls(controls, &move->cmd);

  Pm_Move(move);
}
