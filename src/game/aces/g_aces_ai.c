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

#include "g_aces.h"
#include "g_ai_info.h"

/**
 * @file
 * @brief The bot pilot: it hunts the enemy its flight is best to, flies as a wingman in a flight or
 * leads one, clears an enemy off a teammate's tail, strikes the enemy's artillery, keeps clear of the
 * ground, the map's edge and its teammates, and flies its aircraft by the stick and the levers, as a
 * player does. With nothing to fight it climbs, as steadily as its aircraft climbs, to a cruising
 * altitude of two to three kilometres, or as high as a heavy aircraft goes; and it fights above the
 * deck, a few hundred metres above the ground, where an enemy that it would follow down to the trees,
 * short of the range of its guns, is left to climb to it.
 */

/**
 * @see g_aces.h
 */
GameAiPilot gamePilots[MAX_CLIENTS];

/**
 * @brief The most that fly in a flight: a leader and its wingmen, as many as a scripted flight has crews. It sizes the
 * arrays that hold them, and so is not one of the doctrine's numbers; how many a leader takes is.
 */
#define G_AI_FLIGHT_SIZE MAX_FLIGHT_CREWS

/**
 * @brief What a bot keeps clear of, beneath it and ahead of it: the ground, and water, which wrecks its
 * aircraft as surely, and lies above the bed of the river or the lake that it fills.
 */
#define G_AI_GROUND (CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID)

/**
 * @brief How far a bot gives a treetop sideways, for its wings, and how far apart it looks along a line for one.
 */
#define G_AI_TREE_WING 6.f
#define G_AI_TREE_STEP 10.f

/**
 * @brief A number of the doctrine that a bot's skill sets: a novice's, at a skill of 0, and an ace's, at
 * 1, and in proportion between them.
 */
typedef struct {
  float novice, ace;
} GameAiSkilled;

/**
 * @brief How a bot attacks one kind of target that is not an aircraft in flight, in passes: one that stands
 * on the ground, in a dive, and one that hangs in the air, level.
 */
typedef struct GameAiAttack {

  /**
   * @brief The angle, in degrees, of the dive that a pass with guns is made in; or 0, for a pass flown level.
   */
  float dive;

  /**
   * @brief In a dive, how far off its nose, in degrees, the target may lie as the bot begins the dive.
   */
  float cone;

  /**
   * @brief In a dive, the height above the target's ground that the bot runs in at. Level, how far above
   * the target it climbs back to, and below which it can not make a pass.
   */
  float height;

  /**
   * @brief How far across the ground a bot flies out before it turns back, at the least, and, level, how far
   * at the most, to get into position again.
   */
  float away, awayMost;

  /**
   * @brief How near the target it breaks off.
   */
  float close;

  /**
   * @brief In a dive, the height above the ground that it pulls out at.
   */
  float floor;

  /**
   * @brief In a dive, the throttle it runs in and dives at, which keeps it slow enough to hold its aim, and
   * short of a speed that tears its aircraft apart, before it is within range. Level, the throttle it comes
   * down at from well above the target.
   */
  float throttle;

  /**
   * @brief Level: the slope, as a share of the distance over the ground, from above which it can not make a
   * pass, and the slope that it comes down at from well above the target.
   */
  float slope, sink;
} GameAiAttack;

/**
 * @see g_aces.h
 */
Cvar *g_aiSortie;

/**
 * @brief The numbers a bot pilot decides by: the distances, angles and timings of its doctrine. Metres
 * unless a field says otherwise.
 */
typedef struct {
  /**
   * @brief How often, in milliseconds, a bot decides.
   */
  int32_t decisionMillis;

  /**
   * @brief How far a bot sees another aircraft, short of the fog, by day.
   */
  float sight;

  /**
   * @brief How far a bot sees another aircraft at night, as a share of its sight by day: in the dark
   * of the moon, a silhouette against the stars, or the glow of its exhaust; and as the moon lights it,
   * up to a full moon's `WEATHER_MOONLIGHT`, the day's sight in proportion.
   */
  float nightSight;

  /**
   * @brief How long, in milliseconds, the flashes of an aircraft's guns give it away at night, and how
   * far they are seen, as a share of the day's sight.
   */
  int32_t gunflashMillis;
  float gunflashSight;

  /**
   * @brief A pilot's lookout. What lies ahead, to either side or above he sees as he flies; what lies behind
   * his tail or under his wings, where the cosine of its bearing from his nose is below `lookoutAft`, or of
   * its bearing from his lift below `lookoutBelow`, only as he looks there. By his awareness, he looks every
   * `glanceEvery` milliseconds, for `glanceMillis`, and makes out what is within `glanceRange` metres. An
   * aircraft that fires within `tracerRange` metres of him, in the last `tracerMillis`, he notices without
   * looking; and one that he has noticed he keeps in mind for `noticeMillis`.
   */
  float lookoutAft, lookoutBelow;
  GameAiSkilled glanceEvery, glanceRange;
  int32_t glanceMillis, noticeMillis, tracerMillis;
  float tracerRange;

  /**
   * @brief How far about a burning flare it lights the night as the day, in metres: an aircraft within
   * it is seen as far as by day, and so is the pilot who fires it.
   */
  float flareReach;

  /**
   * @brief The signs in the sky that a bot with nothing else to do flies to look into: how far off it
   * makes one out, in metres; how near the place it must come, in metres, to find nothing there, and for
   * how near a sign they are one; and how long, in milliseconds, a sign is worth setting out for.
   */
  float signRange, signNear;
  int32_t signMillis;

  /**
   * @brief How near a bot fires at an aircraft, before its aggression widens or narrows it.
   */
  float fireRange;

  /**
   * @brief The height above the ground that a bot keeps, below which it pulls up.
   */
  float clearance;

  /**
   * @brief How far ahead, in seconds of flight, a bot looks for the ground.
   */
  float lookAhead;

  /**
   * @brief How far along its climb, in seconds of flight, a bot climbing away from the ground looks for
   * ground that rises faster than it can climb.
   */
  float climbLookAhead;

  /**
   * @brief The height above the ground that a bot taking off climbs out to, wings level along its
   * runway, before it turns: a bomber's wingtip, 15 m from its middle, is as low as a few degrees of bank
   * puts it into the ground below this. And how long, in milliseconds, at the most, after it lifts off: a
   * loaded O/400, out of a field 500 m up, climbs no more than 15 m in the first 30 s.
   */
  float climbOut;
  int32_t climbOutMillis;

  /**
   * @brief How far ahead, in metres, a bot's run must be clear for it to turn into the wind to take off,
   * as far as `PM_FLY_WIND_TAKEOFF_TURN` allows, from a wind of at least `PM_FLY_WIND_TAKEOFF`.
   */
  float takeOffRun;

  /**
   * @brief How far ahead, in metres, the ground must lie below a bot's climb for it to turn into the wind to
   * take off.
   */
  float climbReach;

  /**
   * @brief How soon, in seconds, a bot on its wheels means to roll its wings level with its ailerons, at
   * its aircraft's rate of roll.
   */
  float wingsLevel;

  /**
   * @brief The airspeed, as a multiple of its stalling speed, at which a bot on its take-off roll draws
   * the stick back to fly off: short of it, the stick is centred.
   */
  float rotateSpeed;

  /**
   * @brief How far, in radians, above its nose a bot that has just lifted off asks for it: Pm_FlyTowardInWind
   * pulls its stick back by four times the angle, so an eighth of a radian holds it half back, as on the
   * roll. And the height above the ground at which it has eased it off.
   */
  float liftOffPull, liftOffClear;

  /**
   * @brief How far below it a bot looks for the ground, which it reckons its height above.
   */
  float sounding;

  /**
   * @brief The lowest and the highest altitude that a bot climbs to and cruises at, while it has
   * nothing to fight: it rolls its own between them as it takes off.
   */
  float cruiseLow, cruiseHigh;

  /**
   * @brief The rate of climb, in metres per second at its climbing throttle, at the height above which
   * a bot's aircraft climbs too slowly for it to go higher: a heavy aircraft cruises lower. And the
   * share of its climb at sea level that it climbs at there, if that is less: a bomber, which climbs
   * little faster than that at sea level, climbs on as long as it keeps that share of its climb.
   */
  float ceilingClimb, ceilingShare;

  /**
   * @brief The least height above the ground that a bot cruises at, which one whose aircraft can not
   * climb so high above the ground beneath it climbs toward as it can: above the deck, so that an
   * aircraft that cruises low is still fought.
   */
  float cruiseHeight;

  /**
   * @brief How far below its cruising altitude a bot climbs: nearer, it levels off and cruises.
   */
  float cruiseBand;

  /**
   * @brief The throttle at which a bot climbs, as the pilots of the day climbed, at full power; that at
   * which it cruises; and that which a leader climbs its flight at, which leaves its wingmen the rest
   * to keep their stations with.
   */
  float climbThrottle, cruiseThrottle, flightThrottle;

  /**
   * @brief How far, in metres, below the height at which its gas holds it an airship's helmsman holds it, and the
   * share of its top speed that he cruises at.
   */
  float airshipBelow, airshipSpeed;

  /**
   * @brief How many degrees a bot on patrol turns from its track at once, so that it turns gently, and
   * never climbs into a stall through a steep turn; and one that fights below the deck, which climbs as
   * it turns, rather than losing height in a steep one.
   */
  float patrolTurn, climbingTurn;

  /**
   * @brief The speed, in metres per second, at which a bot whose engine runs cold at full power comes
   * down to warmer air, and the lowest it comes down to.
   */
  float coldDescent, coldFloor;

  /**
   * @brief How far a bot leans the mixture of an engine that has no radiator, as it runs cold, which
   * burns hotter, and richens it, as it runs hot, which burns cooler, at the ends of its band of
   * temperature; and the most it leans it, short of the lean mixture that wears it, and richens it.
   */
  float mixtureTrim, mixtureLean, mixtureRich;

  /**
   * @brief How far from the middle of the level's extent, as a share of its half, a bot picks a patrol waypoint, so that it turns before the edge.
   */
  float waypointMargin;

  /**
   * @brief How near a bot comes to its waypoint before it picks another.
   */
  float waypointReach;

  /**
   * @brief How far a bot looks for a flight to join.
   */
  float joinRange;

  /**
   * @brief How many fly in a flight that forms in the air, the leader and its wingmen: a bot joins the nearest
   * leader that has room. A leader of a flight that a scenario or a sortie wrote has room for all of its crews.
   */
  int32_t flightSize;

  /**
   * @brief How far from its leader a wingman is before it gives the flight up.
   */
  float flightBreak;

  /**
   * @brief How far a fighter leader with nothing to fight flies to escort a bomber or an observation plane
   * that no other leader escorts, and how near to the one it escorts an enemy must be for it to leave its
   * station for it; and how far above the ground an aircraft is before a leader takes it to escort.
   */
  float escortRange;
  float escortEngage;
  float escortClear;

  /**
   * @brief How far a fighter with nothing to fight flies to hunt an enemy balloon, and how many
   * fighters, at the most, hunt one balloon: a flight counts as its leader.
   */
  float huntRange;
  int32_t huntMax;

  /**
   * @brief How long, in milliseconds, a bot that has found no flight waits for others before it presses an attack alone.
   */
  int32_t formMillis;

  /**
   * @brief How near an enemy must be for a bot waiting to form a flight to fight it, in its own defence.
   */
  float selfDefence;

  /**
   * @brief How many degrees a leader turns from its heading at once while it leads wingmen, so that it never turns into the inside one.
   */
  float leaderTurn;

  /**
   * @brief How far a wingman falls behind before its leader slows.
   */
  float straggler;

  /**
   * @brief How far a wingman falls behind before its leader turns back to gather them.
   */
  float regroup;

  /**
   * @brief How near an enemy on a teammate's tail is to be cleared.
   */
  float tailRange;

  /**
   * @brief How far off a bot goes to clear an enemy from a teammate's tail.
   */
  float rescueRange;

  /**
   * @brief How far a bot looks for a teammate to keep clear of.
   */
  float avoidRange;

  /**
   * @brief How hard a bot turns from a teammate, against its course.
   */
  float avoidGain;

  /**
   * @brief How far to its side, at the most, a wingman aims from afar.
   */
  float fan;

  /**
   * @brief How near the target a wingman stops fanning out to its side.
   */
  float fanRange;

  /**
   * @brief How much slower, as a share of its throttle, each wingman attacks than the one before.
   */
  float stagger;

  /**
   * @brief How far, in degrees, a leader's course is from its heading when it is breaking, and its wingmen stand off.
   */
  float breakAngle;

  /**
   * @brief The bank, in degrees, past which a player who leads is breaking.
   */
  float breakBank;

  /**
   * @brief By how much wingmen widen their stations when their leader breaks.
   */
  float breakWiden;

  /**
   * @brief How high above its target, at the most, a bot approaches from afar, to dive on it.
   */
  float approachHeight;

  /**
   * @brief How near its target, and within how many degrees of its nose, a bot attacks it, and follows
   * it down: otherwise it turns toward it, climbing, to come in above it, and comes down no lower than
   * the deck above the ground.
   */
  float pursuitRange, attackCone, deck;

  /**
   * @brief How many seconds of closing speed ahead of its target a bot breaks off from it, at the least
   * `breakOffRange`: a fast pull-down at it breaks sooner than a slow chase.
   */
  float breakOffTime;

  /**
   * @brief The skill below which a bot has no foresight, and from which it has all of it, evenly between: it
   * judges where the others will be by the turns that they make and it makes, rather than by straight lines,
   * and attacks within range of its guns at any bearing, rather than within `attackCone`.
   */
  float turnJudgeNone, turnJudgeAll;

  /**
   * @brief The height above the ground from which a bot with foresight attacks a target within range of its guns
   * whatever its bearing, and so pulls down at one below it, rather than hold level, or climb, with
   * its nose off it: the fight is a circle, in which the shots come to the pilot whose nose is on it.
   * Below it, a bot attacks only within the cone, as it does near the deck.
   */
  float turnOnHeight;

  /**
   * @brief The steepest that a bot dives on its target, as the sine of the angle, below the height
   * above the ground from which it can pull out of a steeper one, and above it; and the share of its
   * never-exceed speed from which it eases out of a dive, and throttles back, until at the speed it
   * flies level.
   */
  float diveLimit, diveHeight, steepDive, diveSpeed;

  /**
   * @brief How much steeper, in radians, than it can climb steadily at its speed a bot zooms up at its
   * target, flying fast, and the speed, in metres per second above its climbing speed, at which it
   * zooms as steeply as that.
   */
  float zoom, zoomSpeed;

  /**
   * @brief How far inside the edge of the level a bot turns back for its middle, which its turn takes
   * it toward.
   */
  float edgeMargin;

  /**
   * @brief How near a bot passing the enemy it hunts, and closing on it, must be to break away, rather
   * than collide: a novice breaks off well short, and an ace presses in close.
   */
  GameAiSkilled breakOffRange;

  /**
   * @brief How long, in milliseconds, a bot may fight an enemy within gun range with no gain on it, which is a hit
   * or its nose within how many degrees of the enemy, before it leaves the fight; for how long, in milliseconds, it may
   * be out of range of every enemy before the fight is over, and counted again from the next; and, as it leaves the fight
   * by turning the other way, how many degrees round, and at the longest how many milliseconds.
   */
  float noGainMillis, gainNose, fightGapMillis, reverseOut, reverseMillis;

  /**
   * @brief How slow, as a share of its best climbing speed, and how near the deck, in metres above it, a bot is to
   * leave a fight that has gained it nothing not by turning, which it has not the speed to do to any end, but in a
   * straight line away from the nearest enemy, at full throttle, until it is how fast, as a share of the same, and how
   * high above the deck, in metres, or has tried for how long, in milliseconds.
   */
  float extendSlow, extendNear, extendFast, extendHeight, extendMillis;

  /**
   * @brief How near to an enemy another enemy is for the two to count as flying together, which makes either a harder target.
   */
  float clusterRange;

  /**
   * @brief How far from an objective a bot answers its alarm, and how near a threat to it must be to
   * be chased: a bot farther off flies its own patrol, and a threat that has left the objective's
   * neighbourhood is no longer its business.
   */
  float defendRange;

  /**
   * @brief The same for a bomber or an observation plane that an enemy has shot at: a fighter within this
   * far of it answers. It is farther than an objective's range, for a crew is far from its fighters more often
   * than a balloon is, and has flown on from where it was by the time that they come.
   */
  float coverRange;

  /**
   * @brief How near an enemy comes to a bomber or an observation plane, in metres, for it to be a threat to
   * it, hit or not: it calls its team's fighters as an enemy that comes near a balloon calls them.
   */
  float coverClose;

  /**
   * @brief How many aircraft answer an alarm, at the most: a base, and more for each threat beyond
   * the first, and the most however many; and how many more answer for an objective that is lost.
   */
  int32_t defendBase, defendPerThreat, defendMax, defendLost;

  /**
   * @brief How near a bot's own target must be, in a fight it can not leave, for it to hold it
   * rather than answer an alarm.
   */
  float lockedRange;

  /**
   * @brief How near an enemy comes to an objective, and how far above it at the most, for it to be
   * attacking it: a balloon, an aerodrome and an artillery piece each have their own. An enemy that holds
   * its heading on the objective, and is below its ceiling, is attacking it within the approach range.
   */
  float balloonClose, balloonCeiling, aerodromeClose, aerodromeCeiling, artilleryClose, artilleryCeiling;
  float approachRange, approachCone;

  /**
   * @brief How a bot attacks a balloon, and a ground gun.
   */
  GameAiAttack balloonAttack, gunAttack;

  /**
   * @brief How a bot attacks an airship: it comes in from so far out to one side of it, as far ahead of the section it
   * aims at as this many times that, and so far below it, where none of its gunners bear; it breaks away within so many
   * metres of its hull, and flies out so far to come in again.
   */
  float airshipRunIn, airshipLead, airshipUnder, airshipClear, airshipOut;

  /**
   * @brief How far a bot sees an airship by night, as a share of how far it sees by day: as long as a village street,
   * it shows against the moonlit sky where no aircraft would.
   */
  float airshipSight;

  /**
   * @brief How long, in milliseconds, an enemy that has done an objective damage is a threat to it; how
   * long an alarm lasts after its last threat; and how long one lasts, at the least, for a balloon
   * lost.
   */
  int32_t damagedMillis, alarmMillis, lostMillis;

  /**
   * @brief How long, in milliseconds, an enemy that has hit a bomber or an observation plane is a threat to
   * it, which is how long its alarm sounds: for as long as that enemy is a threat, and no longer, so that a
   * fighter that answers it has the enemy for its target through the seconds between its passes, and is not
   * left to guard the aircraft once the enemy is gone.
   */
  int32_t coverMillis;

  /**
   * @brief How many of a team's aircraft strike the enemy's artillery at once, at the most, each flight
   * counting as all of its aircraft: those nearest their pieces go, and the rest keep to the air war. A
   * bomber is not counted: bombing is its work.
   */
  int32_t strikeMax;

  /**
   * @brief How bots go for the enemy's aircraft on the ground, which they strafe as they come upon them,
   * and do not go looking for: how near one a bot comes upon it; how long a pilot who has just spawned is
   * let alone, as is one who rolls, unless their aircraft has fired; the speed under which an aircraft
   * stands; how near one another the aircraft of a field stand; and how many of a team attack them at once.
   */
  float groundRange;
  int32_t groundGrace;
  float groundRest, groundField;
  int32_t groundMax;

  /**
   * @brief How far ahead, in seconds of flight, a bot diving on a target on the ground looks for the
   * ground, which it means to come near.
   */
  float strafeLookAhead;

  /**
   * @brief How many seconds of its sink above the ground a bot strafing a piece pulls out, at the least:
   * the faster it comes down, the higher, as it takes longer to pull out of.
   */
  float strafePullOut;

  /**
   * @brief The share of its never-exceed speed at which a bot pulls out of its dive on a piece, short of a
   * speed that wears its engine out, and tears away its controls.
   */
  float strafeSpeed;

  /**
   * @brief How a bot strafing a piece learns to put its guns on it: once its guns bear within so many
   * degrees, it takes so much of their error, each time it decides, into the trim it flies by, which is
   * never more than those degrees.
   */
  float strafeSettled, strafeTrim;

  /**
   * @brief How a bot bombs a piece of artillery: level, at the height above the piece's ground, and it
   * releases a bomb while it reckons that it will fall within so far of the piece, along its track and
   * across it; and how far past it it flies on before it comes round again.
   */
  float bombHeight, bombAlong, bombAcross, bombExtend;

  /**
   * @brief How far off, at the most, a bot's reckoning of where its bombs will fall is on a pass: a
   * novice's by tens of metres, and an ace's by a few.
   */
  GameAiSkilled bombError;

  /**
   * @brief How far beyond a machine gun nest's reach a piece may stand for a bot that strafes it to come
   * in across the line between them, rather than over the nest, and how near that line, in degrees, it
   * must be lined up before it runs in.
   */
  float nestClear, nestAngle;

  /**
   * @brief How an observer spots a site of the enemy's: at the height above the site's ground, it circles
   * it within the range of it, for so many milliseconds, and then takes what it has seen home, where its
   * sortie is over within the range of where its flight began. And how long it tries to get there before
   * it gives it up, and goes home, as a site beyond the edge that bots keep inside is not reached.
   */
  float spotHeight, spotRange;
  int32_t spotMillis;
  float homeRange;
  int32_t sortieMillis;

  /**
   * @brief How near an enemy fighter that it sees must be for a bot that does not fight it to turn away from
   * it, diving for the speed, though no lower than the deck; how far it turns from its track at once as it
   * does; and for how many milliseconds after it last saw it that a crew on a route keeps on so.
   */
  float evadeRange, evadeTurn;
  int32_t evadeMillis;

  /**
   * @brief The furthest, in degrees, that a pilot banks an aircraft with a crew: a two-seater's, and a
   * bomber's, which has three seats or more. They bank less in an ordinary turn, and as far as the first of
   * each pair in one that is pressed, turning from another aircraft, or from an enemy on their tail, which they
   * may not wait to turn gently from. A single-seater's, and a heavy fighter's, which is flown as one, is not
   * limited, but by the ground, which turning from it is limited by alone.
   */
  float twoSeatBank, twoSeatPressedBank;
  float bomberBank, bomberPressedBank;

  /**
   * @brief The skill at which a pilot flies its aircraft as well as it can be flown, to the stall's edge:
   * below it, the stick stays further wide of the stall, as a novice's does, in proportion. The roster's
   * pilots, and so every pilot that flew before, are at it or above it.
   */
  float handlingSkill;

  /**
   * @brief A frightened pilot's panic: the skill below which a fighter's pilot may, with an enemy on its
   * tail, haul the stick back past the stall and kick its rudder; how near that enemy must be, in metres,
   * and how nearly its nose must point at the pilot, as a cosine; the chance each second, at a skill of 0,
   * that it does, falling to nothing at that skill; for how many milliseconds the panic lasts; and the
   * height above the ground below which it keeps its head, and the height below which it flies as well as
   * it can be flown, for the ground does not forgive a novice's wide turn.
   */
  float panicSkill, panicRange, panicAim, panicRate;
  int32_t panicMillis;
  float panicHeight, carefulHeight;

  /**
   * @brief The height above the ground, in metres, below which a fighter that is attacked holds its bombs,
   * whose blast would reach it.
   */
  float jettisonHeight;

  /**
   * @brief How a bot lands: how far from where it touches down it joins its final, the line of its approach; the
   * steepest slope of its glide, which is its tangent; the height above the ground from which it flares; how far from
   * its field's middle it touches down, as a share of the half of its length; and how many milliseconds it has not
   * moved for once it has stopped.
   */
  float finalRange, glide, flareHeight, touchdownShare;
  int32_t restMillis;

  /**
   * @brief The throttle at which a bot loses height that it has too much of for its approach: at cruise, as it
   * circled there, a strong aircraft gained height, and never turned onto its final.
   */
  float descentThrottle;

  /**
   * @brief The airspeeds that a bot lands at, as multiples of its stall speed: that which it holds on its final; that
   * which it slows to as it comes to it; and that below which one too clean to lose speed on it turns onto it.
   */
  float approachSpeed, joinSpeed, finalSpeed;

  /**
   * @brief How a bot that can not stay up puts down: the length of ground it rolls on, and the most that
   * ground may rise and fall for it to choose it; the wind, in metres per second, from which it lands into it;
   * the height above the ground from which it flares; and how fast, in metres per second, it means to sink as
   * it touches down, and after how many seconds more for each it is above, as it flares.
   */
  float forcedRun, forcedRough, forcedWind, forcedFlare, touchdownSink, flareSeconds;

  /**
   * @brief How many seconds of flight at full power a bot keeps in its tank beyond its way home, turning for
   * it once it has no more; and how long it sits on the ground, unable to fly, before it gives its aircraft up.
   */
  float fuelReserve;
  int32_t strandedMillis;

  /**
   * @brief How wounded its pilot, or how damaged its aircraft, is when a bot gives up its work and goes home: the pilot's health, as a share
   * of the most, and its engine's and its airframe's and each control surface's condition.
   */
  float woundedHealth, damagedCondition;

  /**
   * @brief How far a bot looks for an aircraft that it might strike.
   */
  float collisionRange;

  /**
   * @brief How many seconds ahead a bot reckons its closest approach to another aircraft, and no
   * further; and to the one it hunts, which it lets nearer, to gun range, so that it fires before it
   * breaks. A novice looks further ahead, and breaks off early; an ace cuts it fine.
   */
  GameAiSkilled collisionHorizon, collisionTargetHorizon;

  /**
   * @brief How near their closest approach must be, for a bot to break away: so many of the wider
   * wingspan of the two, and more by so many seconds of their closing speed, which the bot's response
   * takes. A novice wants a wide berth, and is slow to see that it needs one; an ace, a span's.
   */
  GameAiSkilled collisionSpans, collisionLag;

  /**
   * @brief How long, in milliseconds, a bot holds the break it has made, and how hard it breaks: how
   * many times as far off its heading, in its nose's lengths, it aims. A novice breaks hard and wide,
   * and holds it; an ace breaks just clear, and is back on the fight the sooner.
   */
  GameAiSkilled breakMillis, breakGain;

  /**
   * @brief The most skill that a bot reckons with toward a teammate, or toward an aircraft that it meets,
   * head on or across its path, rather than overtakes: an ace cuts it fine as it presses an attack from
   * behind, but keeps as wide of those as a pilot of middling skill does.
   */
  float boldestSkill;

  /**
   * @brief How a bot treats the clouds. It is in one where the density is over `cloudInside`. It looks
   * `cloudLook` ahead for a cloud, and skirts it if the line runs more than `cloudDepth` through it. Hit
   * with an armed enemy within `cloudChase`, it breaks for a cloud within `cloudHideRange` for no more
   * than `cloudHideMillis`, and does not again for `cloudHideCooldown`: cover to shake a pursuer, not a
   * place to hide.
   * Within one, it loses its bearings over `cloudLoseMillis`, until it is off course by up to `cloudYaw`
   * degrees, and its nose falls by up to `cloudPitch`, above `cloudHeight` of the ground.
   */
  float cloudInside, cloudLook, cloudDepth, cloudHideRange, cloudChase, cloudYaw, cloudPitch, cloudHeight;
  int32_t cloudHideMillis, cloudHideCooldown, cloudLoseMillis;
} GameAiDoctrine;

static const GameAiDoctrine doctrine = {
  .decisionMillis = 100,
  .sight = 3000.f,
  .nightSight = .08f,
  .gunflashMillis = 2000,
  .gunflashSight = .7f,
  .lookoutAft = -.5f,
  .lookoutBelow = -.5f,
  .glanceEvery = { 10000.f, 600.f },
  .glanceRange = { 250.f, 1500.f },
  .glanceMillis = 600,
  .noticeMillis = 8000,
  .tracerMillis = 1000,
  .tracerRange = 300.f,
  .flareReach = 300.f,
  .signRange = 6000.f,
  .signNear = 1000.f,
  .signMillis = 30000,
  .fireRange = 350.f,
  .clearance = 150.f,
  .lookAhead = 4.f,
  .climbLookAhead = 12.f,
  .climbOut = 40.f,
  .climbOutMillis = 120000,
  .takeOffRun = 200.f,
  .climbReach = 1500.f,
  .wingsLevel = .4f,
  .rotateSpeed = 1.3f,
  .liftOffPull = .125f,
  .liftOffClear = 15.f,
  .sounding = 4000.f,
  .cruiseLow = 2000.f,
  .cruiseHigh = 3000.f,
  .ceilingClimb = 1.5f,
  .ceilingShare = .5f,
  .cruiseHeight = 700.f,
  .cruiseBand = 100.f,
  .climbThrottle = 1.f,
  .cruiseThrottle = .85f,
  .flightThrottle = .85f,
  .airshipBelow = 50.f,
  .airshipSpeed = .9f,
  .patrolTurn = 10.f,
  .climbingTurn = 15.f,
  .coldDescent = 2.f,
  .coldFloor = 1200.f,
  .mixtureTrim = .06f,
  .mixtureLean = .045f,
  .mixtureRich = .1f,
  .waypointMargin = .85f,
  .waypointReach = 400.f,
  .joinRange = 4500.f,
  .flightSize = 4,
  .flightBreak = 5500.f,
  .escortRange = 12000.f,
  .escortEngage = 1200.f,
  .escortClear = 100.f,
  .huntRange = 9000.f,
  .huntMax = 2,
  .formMillis = 45000,
  .selfDefence = 600.f,
  .leaderTurn = 5.f,
  .straggler = 600.f,
  .regroup = 1500.f,
  .tailRange = 450.f,
  .rescueRange = 2000.f,
  .avoidRange = 300.f,
  .avoidGain = 3.f,
  .fan = 40.f,
  .fanRange = 150.f,
  .stagger = .05f,
  .breakAngle = 20.f,
  .breakBank = 45.f,
  .breakWiden = 2.f,
  .approachHeight = 200.f,
  .pursuitRange = 500.f,
  .attackCone = 60.f,
  .breakOffTime = 1.5f,
  .turnJudgeNone = .35f,
  .turnJudgeAll = .85f,
  .turnOnHeight = 450.f,
  .deck = 600.f,
  .diveLimit = .4f,
  .diveHeight = 600.f,
  .steepDive = .7f,
  .diveSpeed = .8f,
  .zoom = .4f,
  .zoomSpeed = 12.f,
  .edgeMargin = 600.f,
  .breakOffRange = { 100.f, 40.f },
  .noGainMillis = 30000.f,
  .gainNose = 10.f,
  .fightGapMillis = 3000.f,
  .reverseOut = 120.f,
  .reverseMillis = 8000.f,
  .extendSlow = 1.4f,
  .extendNear = 150.f,
  .extendFast = 1.7f,
  .extendHeight = 200.f,
  .extendMillis = 12000.f,
  .clusterRange = 700.f,
  .defendRange = 4000.f,
  .coverRange = 6000.f,
  .coverClose = 1000.f,
  .defendBase = 2,
  .defendPerThreat = 2,
  .defendMax = 6,
  .defendLost = 1,
  .lockedRange = 450.f,
  .balloonClose = 700.f,
  .balloonCeiling = 300.f,
  .aerodromeClose = 800.f,
  .aerodromeCeiling = 400.f,
  .artilleryClose = 600.f,
  .artilleryCeiling = 300.f,
  .approachRange = 1500.f,
  .approachCone = 40.f,
  .balloonAttack = { .height = 100.f, .away = 600.f, .awayMost = 1500.f, .close = 150.f, .throttle = .5f, .slope = .4f, .sink = .25f },
  .gunAttack = { .dive = 12.f, .cone = 30.f, .height = 150.f, .away = 800.f, .close = 120.f, .floor = 20.f, .throttle = .25f },
  .airshipRunIn = 350.f,
  .airshipLead = .35f,
  .airshipUnder = 100.f,
  .airshipClear = 40.f,
  .airshipOut = 600.f,
  .airshipSight = .5f,
  .damagedMillis = 10000,
  .alarmMillis = 20000,
  .lostMillis = 30000,
  .coverMillis = 30000,
  .strikeMax = 2,
  .groundRange = 1500.f,
  .groundGrace = 60000,
  .groundRest = 2.f,
  .groundField = 500.f,
  .groundMax = 3,
  .strafeLookAhead = 2.f,
  .strafePullOut = 3.f,
  .strafeSpeed = .9f,
  .strafeSettled = 4.f,
  .strafeTrim = .05f,
  .bombHeight = 300.f,
  .bombAlong = 15.f,
  .bombAcross = 12.f,
  .bombError = { 40.f, 8.f },
  .bombExtend = 1600.f,
  .nestClear = 600.f,
  .nestAngle = 30.f,
  .spotHeight = 800.f,
  .spotRange = 600.f,
  .spotMillis = 45000,
  .homeRange = 800.f,
  .sortieMillis = 1200000,
  .evadeRange = 1200.f,
  .evadeTurn = 45.f,
  .evadeMillis = 3000,
  .twoSeatBank = 45.f,
  .twoSeatPressedBank = 60.f,
  .bomberBank = 30.f,
  .bomberPressedBank = 45.f,
  .handlingSkill = .45f,
  .panicSkill = .45f,
  .panicRange = 250.f,
  .panicAim = .94f,
  .panicRate = .2f,
  .panicMillis = 1500,
  .panicHeight = 300.f,
  .carefulHeight = 450.f,
  .jettisonHeight = 60.f,
  .finalRange = 1800.f,
  .glide = .085f,
  .flareHeight = 8.f,
  .touchdownShare = .7f,
  .descentThrottle = .2f,
  .approachSpeed = 1.35f,
  .joinSpeed = 1.5f,
  .finalSpeed = 1.7f,
  .restMillis = 2000,
  .forcedRun = 150.f,
  .forcedRough = 8.f,
  .forcedWind = 2.f,
  .forcedFlare = 15.f,
  .touchdownSink = .8f,
  .flareSeconds = 2.5f,
  .fuelReserve = 600.f,
  .strandedMillis = 30000,
  .woundedHealth = .5f,
  .damagedCondition = .5f,
  .collisionRange = 900.f,
  .collisionHorizon = { 2.f, 1.f },
  .collisionTargetHorizon = { 1.4f, .7f },
  .collisionSpans = { 2.5f, 1.f },
  .collisionLag = { .15f, .05f },
  .breakMillis = { 900.f, 400.f },
  .breakGain = { 1.2f, 3.f },
  .boldestSkill = .5f,
  .cloudInside = .3f,
  .cloudLook = 900.f,
  .cloudDepth = 25.f,
  .cloudHideRange = 5000.f,
  .cloudHideMillis = 5000,
  .cloudHideCooldown = 30000,
  .cloudChase = 700.f,
  .cloudLoseMillis = 15000,
  .cloudYaw = 70.f,
  .cloudPitch = 25.f,
  .cloudHeight = 500.f,
};

/**
 * @return The bot's skill, from 0, a novice, to 1, an ace: its roster entry's, or what `addAi` gave it.
 */
static float G_Ai_Skill(const GameClient *cl) {
  return cl->ai ? Clampf01(cl->ai->personality.skill) : .5f;
}

/**
 * @return How keenly the bot hunts, from 0, cautious, to 1, reckless, which is how far afield it favours a
 * target and how far off it fires: its roster entry's aggression, or what `addAi` gave it.
 * @remarks Its two uses span about the roster's mean, some .72, and not about .5, so that the average ace
 * favours a target and fires as far off as the doctrine says: no ace of ai.lst is below .5, and a span about
 * the middle of 0 to 1 would have every one of them firing from farther off.
 */
static float G_Ai_Aggression(const GameClient *cl) {
  return cl->ai ? Clampf01(cl->ai->personality.aggression) : .5f;
}

/**
 * @return The number of the doctrine for a bot of the skill.
 */
static float G_Ai_Skilled(const GameAiSkilled *value, float skill) {
  return Mixf(value->novice, value->ace, Clampf01(skill));
}

/**
 * @return The skill that the bot passes the other aircraft with, which closes on it at the velocity: its
 * own, as it overtakes an enemy; but no more than a pilot of middling skill's toward a teammate, or toward
 * an aircraft that it meets, closing on it faster than it flies, head on or across its path, as a break
 * from one of those takes a second, however it is flown.
 */
static float G_Ai_PassSkill(const GameClient *cl, const GameClient *other, const Vec3 closing) {

  const float skill = G_Ai_Skill(cl);
  const Vec3 velocity = cl->ps.pmState.velocity;

  const bool meeting = Vec3_Dot(closing, closing) > Vec3_Dot(velocity, velocity);
  if (meeting || (other && G_OnSameTeam(cl, other))) {
    return Minf(skill, doctrine.boldestSkill);
  }

  return skill;
}

/**
 * @brief The highest crown that covers a point's plan, and the point.
 */
typedef struct {
  Vec3 point;
  float top;
} GameAiTreeTop;

/**
 * @brief A tree's top, if its crown, and the span of a bot's wing, reach the point's plan, and the point is no
 * higher than it.
 */
static void G_Ai_TreeTop_each(const VegetationTree *tree, void *data) {

  GameAiTreeTop *top = data;

  const float reach = VEGETATION_CROWN_RADIUS * tree->height + G_AI_TREE_WING;
  const float dx = top->point.x - tree->origin.x, dy = top->point.y - tree->origin.y;
  if (dx * dx + dy * dy < reach * reach) {
    top->top = Maxf(top->top, tree->origin.z + tree->height);
  }
}

/**
 * @return The height of the highest treetop that a bot at the point would meet, or a very low one where there is
 * none: the trees are ground to a bot, as aircraft strike them.
 */
static float G_Ai_TreeTop(const Vec3 point) {

  GameAiTreeTop top = { .point = point, .top = -FLT_MAX };

  if (G_HasTrees()) {
    G_NearTrees(point, G_AI_TREE_WING, G_Ai_TreeTop_each, &top);
  }

  return top.top;
}

/**
 * @return True if a straight line from one point to another passes through the trees: a point on it, every few
 * metres, is no higher than the top of a tree that covers it.
 */
static bool G_Ai_TreesAhead(const Vec3 from, const Vec3 to) {

  if (!G_HasTrees()) {
    return false;
  }

  const int32_t steps = Mini(Maxi((int32_t) (Vec3_Distance(from, to) / G_AI_TREE_STEP), 1), 64);

  for (int32_t i = 1; i <= steps; i++) {
    const Vec3 point = Vec3_Mix(from, to, (float) i / (float) steps);
    if (point.z <= G_Ai_TreeTop(point)) {
      return true;
    }
  }

  return false;
}

/**
 * @return The height of the bot's aircraft above the ground, or water, beneath it.
 */
static float G_Ai_Height(const GameClient *cl) {

  const Vec3 origin = cl->entity->s.origin, below = Vec3_Fmaf(origin, -doctrine.sounding, Vec3_Up());
  const float ground = gi.Trace(origin, below, Box3_Zero(), cl->entity, G_AI_GROUND).fraction * doctrine.sounding;

  // a wood is ground to a bot as much as the earth under it is, and it is as high as the treetops
  return Maxf(Minf(ground, origin.z - G_Ai_TreeTop(origin)), 0.f);
}

/**
 * @brief The rectangle that G_Ai_Edge reads, and whether it has read it.
 */
static struct {
  Box3 box;
  bool read;
} levelEdge;

/**
 * @return The rectangle that a bot keeps to, in the level's x and y: the chart bounds that the level's
 * worldspawn carries, if its build wrote them, which are the extent its author means to be flown; or
 * else the world model's bounds, which a level without a chart is bounded by, sky and all. A level with
 * neither is taken to be 13 km square about the origin. It is read once for each level.
 */
static Box3 G_Ai_Edge(void) {

  if (!levelEdge.read) {
    levelEdge.read = true;

    if (!G_ChartBounds(&levelEdge.box)) {
      const CollisionBsp *bsp = gi.Bsp();
      const Box3 world = bsp && bsp->numModels ? bsp->models[0].bounds : Box3_Null();

      if (world.maxs.x > world.mins.x && world.maxs.y > world.mins.y) {
        levelEdge.box = world;
      } else {
        levelEdge.box = MakeBox3(MakeVec3(-6500.f, -6500.f, 0.f), MakeVec3(6500.f, 6500.f, 0.f));
      }
    }
  }

  return levelEdge.box;
}

/**
 * @return The rectangle that a bot flies in without turning back from the edge: a margin in from `G_Ai_Edge`,
 * and less of one on a small level.
 */
static Box3 G_Ai_Inside(void) {

  const Box3 edge = G_Ai_Edge();
  const Vec3 margin = MakeVec3(Minf(doctrine.edgeMargin, .25f * (edge.maxs.x - edge.mins.x)),
                               Minf(doctrine.edgeMargin, .25f * (edge.maxs.y - edge.mins.y)), 0.f);

  return MakeBox3(Vec3_Add(edge.mins, margin), Vec3_Subtract(edge.maxs, margin));
}

/**
 * @brief The signal flares burning this frame, which light the night about them.
 */
static struct {
  uint32_t time;
  Vec3 origins[64];
  int32_t owners[64];
  int32_t count;
} flares = { .time = UINT32_MAX };

/**
 * @brief Gathers the signal flares burning this frame, and the clients who fired them, once a frame.
 */
static void G_Ai_CollectFlares(void) {

  if (flares.time == gameLevel.time) {
    return;
  }

  flares.time = gameLevel.time;
  flares.count = 0;

  for (int32_t i = 0; i < sv_maxEntities->integer && flares.count < (int32_t) lengthof(flares.origins); i++) {
    const GameEntity *ent = ge.entities[i];
    if (ent && ent->inUse && (ent->s.effects & EF_FLARE)) {
      flares.origins[flares.count] = ent->s.origin;
      flares.owners[flares.count] = ent->owner && ent->owner->client ? ent->owner->client->ps.client : -1;
      flares.count++;
    }
  }
}

/**
 * @return True if a burning flare lights the point.
 */
static bool G_Ai_FlareLit(const Vec3 point) {

  G_Ai_CollectFlares();

  for (int32_t i = 0; i < flares.count; i++) {
    if (Vec3_DistanceSquared(flares.origins[i], point) < doctrine.flareReach * doctrine.flareReach) {
      return true;
    }
  }

  return false;
}

/**
 * @return How far the bot sees the other aircraft: as far as by day while it is light; at night, as
 * far as the moon lights it, unless it gives itself away, burning, or firing its guns, or a searchlight
 * holds it, or a flare lights it, which it may have fired itself.
 */
static float G_Ai_Sight(const GameClient *other) {

  const float light = G_Light();
  if (light >= 1.f) {
    return doctrine.sight;
  }

  const GameAircraftState *s = &gameAircraft[other->ps.client];
  if (s->fire || G_SearchlightLit(other) || G_Ai_FlareLit(other->entity->s.origin)) {
    return doctrine.sight;
  }

  float sight = doctrine.sight * Mixf(doctrine.nightSight, 1.f, light);

  if (Pm_Aircraft(s->index)->airship) {
    sight = Maxf(sight, doctrine.airshipSight * doctrine.sight);
  }

  if (s->fireTime && gameLevel.time - s->fireTime < (uint32_t) doctrine.gunflashMillis) {
    sight = Maxf(sight, doctrine.gunflashSight * doctrine.sight);
  }

  return sight;
}

/**
 * @return True if the bot notices the other aircraft, which is where it could see it. In the air, one that
 * lies behind its tail or under its wings it notices as it glances there, which it does the more often, and
 * sees the farther, the higher its awareness; or as the other fires from close by; and it keeps in mind for
 * a while one that it has noticed. A crew with a gunner alive has eyes aft, and misses nothing.
 */
static bool G_Ai_Notices(const GameClient *cl, const GameClient *other) {

  uint32_t *noticed = &gamePilots[cl->ps.client].noticed[other->ps.client];

  const Vec3 offset = Vec3_Subtract(other->entity->s.origin, cl->entity->s.origin);
  const float distance = Vec3_Length(offset);

  Vec3 forward, up;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, &up);

  const Vec3 dir = Vec3_Normalize(offset);
  bool hidden = !(other->ps.pmState.flags & PMF_ON_GROUND) &&
    (Vec3_Dot(dir, forward) < doctrine.lookoutAft || Vec3_Dot(dir, up) < doctrine.lookoutBelow);

  const GameAircraftState *s = &gameAircraft[cl->ps.client];
  for (int32_t i = 0; hidden && i < Pm_Aircraft(s->index)->numMounts; i++) {
    hidden = s->gunners[i].health <= 0.f;
  }

  if (hidden) {
    const float awareness = cl->ai ? Clampf01(cl->ai->personality.awareness) : .5f;
    const uint32_t every = (uint32_t) G_Ai_Skilled(&doctrine.glanceEvery, awareness);

    // each bot glances at moments of its own
    const bool glances = (gameLevel.time + cl->ps.client * 1103u) % every < (uint32_t) doctrine.glanceMillis &&
      distance < G_Ai_Skilled(&doctrine.glanceRange, awareness);

    const uint32_t fired = gameAircraft[other->ps.client].fireTime;
    const bool tracers = fired && gameLevel.time - fired < (uint32_t) doctrine.tracerMillis &&
      distance < doctrine.tracerRange;

    if (!glances && !tracers) {
      return *noticed && gameLevel.time - *noticed < (uint32_t) doctrine.noticeMillis;
    }
  }

  *noticed = gameLevel.time;
  return true;
}

/**
 * @return True if the bot sees the other aircraft: near enough, by day or by the light of the night,
 * with nothing solid between them, and the weather clear enough between them, as a player's would be;
 * and looking its way, or having looked, as `G_Ai_Notices` tells.
 */
static bool G_Ai_Sees(const GameClient *cl, const GameClient *other) {

  // within a cloud, it sees nothing
  const Vec3 a = cl->entity->s.origin, b = other->entity->s.origin;
  if (G_CloudDensity(a) > doctrine.cloudInside) {
    return false;
  }

  if (Vec3_Distance(a, b) > G_Ai_Sight(other) || !G_WeatherClear(a, b)) {
    return false;
  }

  return gi.Trace(a, b, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f && G_Ai_Notices(cl, other);
}

/**
 * @return The aircraft the client flies.
 */
static const PMoveAircraft *G_Ai_Aircraft(const GameClient *cl) {
  return Pm_Aircraft(gameAircraft[cl->ps.client].index);
}

/**
 * @return True if the client flies, and is off the ground.
 */
static bool G_Ai_IsAirborne(const GameClient *cl) {
  return G_IsFlying(cl) && !(cl->ps.pmState.flags & PMF_ON_GROUND);
}

/**
 * @return True if the client's aircraft is on the ground.
 */
static bool G_Ai_IsGrounded(const GameClient *cl) {
  return G_IsFlying(cl) && (cl->ps.pmState.flags & PMF_ON_GROUND);
}

/**
 * @return True if the client flies an airship.
 */
static bool G_Ai_IsAirship(const GameClient *cl) {
  return Pm_Aircraft(gameAircraft[cl->ps.client].index)->airship;
}

/**
 * @return True if the enemy aircraft is one a bot hunts: in the air, and not burning. One on the ground
 * it strafes, in passes, as it does a gun. One that burns is left to burn, as the pilots of the day left
 * it: it is going down, and its arsonist has the credit for it, so a bot that hounds it wastes its rounds
 * on it, and its time. One whose fire a dive blows out is hunted again. An airship's hull, once a section
 * of it burns, burns until it breaks. One that only passes by is no one's to hunt.
 */
static bool G_Ai_Quarry(const GameClient *enemy) {

  const GameAircraftState *s = &gameAircraft[enemy->ps.client];

  return G_Ai_IsAirborne(enemy) && !s->fire && !G_Flight_Passes(enemy) &&
         !(G_Ai_IsAirship(enemy) && G_AirshipBurning(&s->hull));
}

/**
 * @return The way the client's aircraft points.
 */
static Vec3 G_Ai_Forward(const GameClient *cl) {

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  return forward;
}

/**
 * @return How far an airship's hull reaches from its axis: its gas's, as its bounds take in the cars beneath it and
 * beside it, where a bot would fire at empty air.
 */
static float G_Ai_HullRadius(const PMoveAircraft *a) {
  return Pm_AirshipGas(a).maxs.y;
}

/**
 * @return The point on the axis of the airship's hull that is nearest the point.
 */
static Vec3 G_Ai_Hull(const GameClient *ship, const Vec3 point) {

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[ship->ps.client].index);
  const Vec3 axis = G_Ai_Forward(ship);
  const float along = Clampf(Vec3_Dot(Vec3_Subtract(point, ship->entity->s.origin), axis), a->bounds.mins.x, a->bounds.maxs.x);

  return Vec3_Fmaf(ship->entity->s.origin, along, axis);
}

/**
 * @return True if the client's aircraft has a gun for its pilot, and a round left for it. Its guns draw on the
 * one count of rounds, so that no gun is empty before the others are.
 */
static bool G_Ai_HasRounds(const GameClient *cl) {
  return G_Ai_Aircraft(cl)->numGuns > 0 && cl->inventory[AMMO_BULLETS] > 0;
}

/**
 * @return True if the client's aircraft is a bomber with its bombs aboard: one with no guns of its own, or
 * none with a round left, whose work is to bomb the enemy's guns, while one of them stands.
 */
static bool G_Ai_IsBomber(const GameClient *cl) {

  if (G_Ai_HasRounds(cl) || cl->inventory[AMMO_BOMBS] < 1) {
    return false;
  }

  for (int32_t i = 0; i < gameNumGroundGuns; i++) {
    const GameGroundGun *a = &gameGroundGuns[i];
    if (G_GroundGun_IsStanding(a) && !(a->team && a->team == cl->persistent.team)) {
      return true;
    }
  }

  return false;
}

/**
 * @return True if the client's aircraft is an observer: one with no guns of its own, that is no bomber,
 * as a two-seater is, or a bomber whose bombs are gone, or that has no gun of the enemy's to bomb. Its
 * work is to see the enemy's lines, and to take home what it has seen; it fights nothing.
 */
static bool G_Ai_IsObserver(const GameClient *cl) {
  return G_Ai_Aircraft(cl)->numGuns == 0 && !G_Ai_IsBomber(cl);
}

/**
 * @brief Collects the clients of a flight's wingmen, in the order of their numbers.
 * @return How many there are, up to the size of a flight less its leader.
 */
static int32_t G_Ai_Wingmen(const GameClient *leader, const GameClient *wingmen[G_AI_FLIGHT_SIZE]) {

  int32_t count = 0;

  G_ForEachClient(other, {
    if (count < G_AI_FLIGHT_SIZE - 1 && other->ai && gamePilots[other->ps.client].leader == leader && G_Ai_IsAirborne(other)) {
      wingmen[count++] = other;
    }
  });

  return count;
}

/**
 * @return The speed at which the flight cruises, with the aircraft of the leader, its wingmen and
 * `extra`, if any, or zero if they can not all fly together.
 */
static float G_Ai_FlightSpeed(const GameClient *leader, const PMoveAircraft *extra) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  const PMoveAircraft *lead = G_Ai_Aircraft(leader);
  float top = lead->maxSpeed, stall = lead->stallSpeed;

  for (int32_t i = 0; i < count; i++) {
    const PMoveAircraft *a = G_Ai_Aircraft(wingmen[i]);
    top = Minf(top, a->maxSpeed);
    stall = Maxf(stall, a->stallSpeed);
  }

  if (extra) {
    top = Minf(top, extra->maxSpeed);
    stall = Maxf(stall, extra->stallSpeed);
  }

  return Pm_FormationSpeed(top, stall);
}

/**
 * @return The wingspan, in metres, that a flight keeps its spacing by: its widest.
 */
static float G_Ai_FlightSpan(const GameClient *leader) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  float span = Pm_Wingspan(G_Ai_Aircraft(leader));
  for (int32_t i = 0; i < count; i++) {
    span = Maxf(span, Pm_Wingspan(G_Ai_Aircraft(wingmen[i])));
  }

  return span;
}

/**
 * @return The altitude, in metres, that the leader's flight cruises at: the lowest of its pilots' own,
 * and of the leader's alone if it flies alone.
 */
static float G_Ai_FlightCruise(const GameClient *leader) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  float cruise = gamePilots[leader->ps.client].cruise;
  for (int32_t i = 0; i < count; i++) {
    cruise = Minf(cruise, gamePilots[wingmen[i]->ps.client].cruise);
  }

  return cruise;
}

/**
 * @brief Works out how the leader's flight climbs at the altitude, at the throttle, by Pm_FlightClimb,
 * each of its aircraft with what its engine has left.
 */
static void G_Ai_FlightClimb(const GameClient *leader, float altitude, float throttle, float *speed, float *rate) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  const PMoveAircraft *aircraft[G_AI_FLIGHT_SIZE] = { G_Ai_Aircraft(leader) };
  float condition[G_AI_FLIGHT_SIZE] = { gameAircraft[leader->ps.client].power };

  for (int32_t i = 0; i < count; i++) {
    aircraft[i + 1] = G_Ai_Aircraft(wingmen[i]);
    condition[i + 1] = gameAircraft[wingmen[i]->ps.client].power;
  }

  Pm_FlightClimb(aircraft, condition, count + 1, altitude, throttle, speed, rate);
}

/**
 * @return The direction in which the bot flies along its course over the ground, climbing toward the
 * altitude at the climbing speed and the rate that G_Ai_FlightClimb gives it, and levelling off there.
 */
static Vec3 G_Ai_Climb(const GameClient *cl, GameAiPilot *p, const Vec3 course, float altitude, float speed, float rate) {

  const Vec3 wind = G_WindAt(cl->entity->s.origin);

  // a course straight up or down has no way to climb along, and the bot holds its heading
  Vec3 level = MakeVec3(course.x, course.y, 0.f);
  if (Vec3_Length(level) < .01f) {
    const Vec3 forward = G_Ai_Forward(cl);
    level = MakeVec3(forward.x, forward.y, 0.f);
  }
  level = Vec3_Normalize(level);

  // a course far off its track it turns onto level, and climbs once it is on it: a climb through a
  // steep turn bleeds the speed that holds it up, and stalls it. In a wind, a course over the ground
  // lies off its track through the air by its drift, and a course for its nose lies off its track over
  // the ground, so a turn is a course off both
  const Vec3 velocity = cl->ps.pmState.velocity, air = Vec3_Subtract(velocity, wind);
  const Vec3 track = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));
  const Vec3 heading = Vec3_Normalize(MakeVec3(air.x, air.y, 0.f));

  float turn = 0.f;
  if (Vec3_Length(track) > 0.f && Vec3_Length(heading) > 0.f) {
    turn = Minf(acosf(Clampf(Vec3_Dot(track, level), -1.f, 1.f)), acosf(Clampf(Vec3_Dot(heading, level), -1.f, 1.f)));
  }
  const float steady = 1.f - Clampf01((turn - Radians(doctrine.climbingTurn)) / Radians(doctrine.climbingTurn));

  // and it learns how the stick flies a climb only on its course, where it flies the climb it is given
  const float dt = steady < 1.f ? 0.f : doctrine.decisionMillis / 1000.f;

  float angle = Pm_ClimbAngle(&cl->ps.pmState, wind, altitude, speed, rate, dt, &p->climb);
  if (angle > 0.f) {
    angle *= steady;
  }

  return Vec3_Fmaf(Vec3_Scale(level, cosf(angle)), sinf(angle), Vec3_Up());
}

/**
 * @return True if the client's aircraft carries a crew: a bomber or an observation plane, which fighters
 * escort. A heavy fighter carries one, but is flown as a single-seater is, and is not one.
 */
static bool G_Ai_IsCrewed(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);
  return a->numSeats > 1 && !a->heavyFighter;
}

/**
 * @return True if the client's aircraft is well clear of the ground beneath it.
 */
static bool G_Ai_IsClear(const GameClient *cl) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 below = Vec3_Fmaf(origin, -doctrine.escortClear, Vec3_Up());

  return gi.Trace(origin, below, Box3_Zero(), cl->entity, G_AI_GROUND).fraction == 1.f;
}

/**
 * @return True if the fighter leader may escort the other: a bomber or an observation plane of its team's
 * bots, in the air, that leads or flies alone, is not flying home, is within range and flies at a speed that
 * the fighter can keep, and that no other leader escorts.
 */
static bool G_Ai_MayEscort(const GameClient *cl, const GameClient *other) {

  if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other) || !G_Ai_IsCrewed(other) ||
      G_Flight_Passes(other) ||
      gamePilots[other->ps.client].leader || gamePilots[other->ps.client].landing ||
      Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) >= doctrine.escortRange ||
      G_Ai_FlightSpeed(other, G_Ai_Aircraft(cl)) == 0.f) {
    return false;
  }

  bool escorted = false;
  G_ForEachClient(leader, {
    const GameAiPilot *q = &gamePilots[leader->ps.client];
    if (leader != cl && leader->ai && G_OnSameTeam(cl, leader) && G_Ai_IsAirborne(leader) && !q->leader &&
        !q->landing && q->escort == other->ps.client + 1) {
      escorted = true;
    }
  });

  return !escorted;
}

/**
 * @return The aircraft that the pilot escorts, or NULL.
 */
static const GameClient *G_Ai_Escorted(const GameAiPilot *p) {

  G_ForEachClient(other, {
    if (other->ps.client + 1 == p->escort) {
      return other;
    }
  });

  return NULL;
}

/**
 * @see g_aces.h
 */
void G_Ai_UpdateEscort(const GameClient *cl, GameAiPilot *p) {

  const int32_t previous = p->escort;

  const GameClient *best = NULL;

  // the choice is the leader's, and its wingmen follow it
  if (!p->leader && !p->defend && !G_Ai_IsCrewed(cl) && G_Ai_Aircraft(cl)->numGuns > 0 && cl->persistent.team) {

    // an escort holds to the flight that it has, whichever of its aircraft comes to lead it
    const GameClient *current = G_Ai_Escorted(p);
    if (current && gamePilots[current->ps.client].leader) {
      current = gamePilots[current->ps.client].leader;
    }

    if (current && G_Ai_MayEscort(cl, current)) {
      best = current;
    } else if (!p->target && !p->strike) {
      float nearest = FLT_MAX;
      G_ForEachClient(other, {
        // one is taken only once it is clear of the ground, which it may touch again as it takes off
        if (G_Ai_MayEscort(cl, other) && G_Ai_IsClear(other)) {
          const float d = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
          if (d < nearest) {
            nearest = d;
            best = other;
          }
        }
      });
    }
  }

  p->escort = best ? best->ps.client + 1 : 0;

  if (p->escort != previous) {
    G_Ai_Profile_Event(cl->ps.client, "ESCORT", "event=%s leader=%d distance=%d", best ? "begin" : "end",
                       best ? best->ps.client : previous - 1,
                       best ? (int32_t) Vec3_Distance(cl->entity->s.origin, best->entity->s.origin) : 0);
  }
}

/**
 * @return True if the bot may fly on the other, or go on flying on it: a bot of its team's, in the air, that
 * flies on no one, and is not flying home. An observer about its own work flies alone. A fighter flies on no
 * bomber or observation plane, which its leader escorts, and they fly on none but each other.
 */
static bool G_Ai_MayFlyOn(const GameClient *cl, const GameClient *other) {

  if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
    return false;
  }

  if (gamePilots[other->ps.client].leader || gamePilots[other->ps.client].landing) {
    return false;
  }

  if (G_Ai_IsObserver(other) && !G_Flight(other)) {
    return false;
  }

  return G_Ai_IsCrewed(cl) == G_Ai_IsCrewed(other);
}

/**
 * @return How many wingmen the leader takes: a flight that forms in the air is a few, and one that a scenario or a
 * sortie wrote flies as many as it has crews.
 */
static int32_t G_Ai_WingmenWanted(const GameClient *leader) {

  const GameInfoFlight *flight = G_Flight(leader);

  return Mini(Maxi(doctrine.flightSize, flight ? flight->count : 0), G_AI_FLIGHT_SIZE) - 1;
}

/**
 * @return The leader whose flight the bot should join, or NULL. It is the nearest teammate bot in the
 * air that leads or flies alone, has room, and flies at a speed the bot can keep. Two bots on their own
 * would each wait to join the other, so the lower numbered of them leads, and the higher joins it, but a
 * bot joins one that escorts whatever the numbers.
 */
static const GameClient *G_Ai_FindLeader(const GameClient *cl) {

  const GameClient *nearest = NULL;
  float distance = doctrine.joinRange;

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  G_ForEachClient(other, {
    if (!G_Ai_MayFlyOn(cl, other)) {
      continue;
    }

    const GameClient *wingmen[G_AI_FLIGHT_SIZE];
    const int32_t count = G_Ai_Wingmen(other, wingmen);

    if (count >= G_Ai_WingmenWanted(other)) {
      continue;
    }

    if (count == 0 && other->ps.client > cl->ps.client && !gamePilots[other->ps.client].escort) {
      continue;
    }

    if (G_Ai_FlightSpeed(other, a) == 0.f) {
      continue;
    }

    const float d = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
    if (d < distance) {
      distance = d;
      nearest = other;
    }
  });

  return nearest;
}

/**
 * @return True if the bot has a teammate bot in the air that it could fly with, near enough to join.
 */
static bool G_Ai_HasCompany(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  G_ForEachClient(other, {
    if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other) ||
        gamePilots[other->ps.client].landing) {
      continue;
    }

    const PMoveAircraft *b = G_Ai_Aircraft(other);
    if (Pm_FormationSpeed(Minf(a->maxSpeed, b->maxSpeed), Maxf(a->stallSpeed, b->stallSpeed)) == 0.f) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) < doctrine.joinRange) {
      return true;
    }
  });

  return false;
}

/**
 * @brief Keeps the bot's flight: it holds its leader while the leader flies, near and not itself
 * following another, and otherwise looks for a flight to join, or leads its own.
 */
void G_Ai_UpdateFlight(const GameClient *cl, GameAiPilot *p) {

  // a crew of a scripted flight flies on its leader, and leads no one: the flight is the only flight it joins
  // (a free flight has no route to keep, and its crews form up as any bots do)
  const GameInfoFlight *flight = G_Flight(cl);
  if (flight && !flight->free) {
    const GameClient *leader = G_Flight_Leader(flight);
    p->leader = leader != cl ? leader : NULL;
    return;
  }

  // an observer flies alone, about its own work, and a bomber whose bombs are gone leaves its flight
  if (G_Ai_IsObserver(cl)) {
    p->leader = NULL;
    p->formation = (PMoveFormation) { 0 };
    return;
  }

  if (p->leader) {
    const GameClient *leader = p->leader;
    if (G_Ai_MayFlyOn(cl, leader) &&
        Vec3_Distance(cl->entity->s.origin, leader->entity->s.origin) < doctrine.flightBreak) {
      return;
    }

    p->leader = NULL;
    p->formation = (PMoveFormation) { 0 };
  }

  // a bot that leads wingmen, or that escorts, does not give them up to another flight
  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  if (G_Ai_Wingmen(cl, wingmen) == 0 && !p->escort) {
    p->leader = G_Ai_FindLeader(cl);

    if (p->leader) {
      G_Ai_Profile_Event(cl->ps.client, "FLIGHT", "event=join leader=%d heavy=%d wingmen=%d", p->leader->ps.client,
                         G_Ai_IsCrewed(p->leader), G_Ai_Wingmen(p->leader, wingmen));
    }
  }
}

/**
 * @return How welcome the enemy is as a target for the bot's flight: near, alone or outnumbered by the
 * flight, below it, and from behind, and the one it hunts already.
 */
static float G_Ai_TargetScore(const GameClient *cl, const GameAiPilot *p, const GameClient *enemy, int32_t strength) {

  const Vec3 origin = cl->entity->s.origin, point = enemy->entity->s.origin;
  const float distance = Vec3_Distance(origin, point);

  int32_t others = 0;
  G_ForEachClient(other, {
    if (other != enemy && !G_OnSameTeam(cl, other) && G_IsFlying(other) &&
        Vec3_Distance(point, other->entity->s.origin) < doctrine.clusterRange) {
      others++;
    }
  });

  float score = -distance / (500.f * Mixf(.57f, 1.17f, G_Ai_Aggression(cl)));

  // alone is best, and an enemy that the flight outnumbers is better than one that outnumbers it
  score += others == 0 ? 2.5f : Clampf(.8f * (strength - 1 - others), -2.4f, 1.6f);

  // diving from above, and from behind
  score += Clampf((origin.z - point.z) / 150.f, -1.5f, 1.5f);

  const Vec3 rear = Vec3_Normalize(Vec3_Subtract(origin, point));
  score -= 1.5f * Vec3_Dot(rear, G_Ai_Forward(enemy));

  if (p->target == enemy->entity) {
    score += 1.5f;
  }

  // a raider comes before the fighters about it
  if (G_Ai_IsAirship(enemy)) {
    score += 4.f;
  }

  return score;
}

/**
 * @return True if the client is in the air below the deck, near the ground.
 */
static bool G_Ai_BelowDeck(const GameClient *cl) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 below = Vec3_Fmaf(origin, -doctrine.deck, Vec3_Up());

  return gi.Trace(origin, below, Box3_Zero(), cl->entity, G_AI_GROUND).fraction < 1.f;
}

/**
 * @return The nearest enemy balloon, in the air, that the bot sees, or NULL: a target of opportunity,
 * which only a bot with no aircraft to hunt turns on.
 */
static const GameEntity *G_Ai_SelectBalloon(const GameClient *cl) {

  // a balloon is seen as an aircraft is, by the light of the night, or of a flare
  if (G_CloudDensity(cl->entity->s.origin) > doctrine.cloudInside) {
    return NULL;
  }

  const GameEntity *best = NULL;
  const float sight = doctrine.sight * Mixf(doctrine.nightSight, 1.f, G_Light());
  float nearest = doctrine.sight;

  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    const GameBalloon *b = &gameBalloons[i];
    if (!G_Balloon_IsFlying(b) || (b->team && b->team == cl->persistent.team) ||
        G_MissionKeeps(cl->persistent.team, b->objective)) {
      continue;
    }

    const Vec3 a = cl->entity->s.origin, point = b->ent->s.origin;
    const float distance = Vec3_Distance(a, point);
    if (distance > sight && !G_Ai_FlareLit(point)) {
      continue;
    }

    if (distance < nearest && G_WeatherClear(a, point) &&
        gi.Trace(a, point, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f) {
      nearest = distance;
      best = b->ent;
    }
  }

  return best;
}

/**
 * @return The balloon that is the bot's target, while it flies and is no farther off than a bot sees by
 * day, or NULL. It hangs still, so a bot that has seen it knows where to find it, though it has lost
 * sight of it since, as when it flies out for another pass by night, or a cloud comes between them.
 */
static const GameEntity *G_Ai_KnownBalloon(const GameClient *cl, const GameAiPilot *p) {

  const GameBalloon *b = p->target ? G_Balloon(p->target) : NULL;

  return b && G_Balloon_IsFlying(b) && Vec3_Distance(cl->entity->s.origin, p->target->s.origin) < doctrine.sight ?
    p->target : NULL;
}

/**
 * @return The nearest of the enemy's airships that is still to be brought down, for a bot with guns, whether it sees
 * it or not: the observers on the ground report where it goes.
 */
static const GameEntity *G_Ai_KnownAirship(const GameClient *cl) {

  if (G_Ai_Aircraft(cl)->numGuns == 0) {
    return NULL;
  }

  const GameEntity *best = NULL;
  float nearest = FLT_MAX;

  G_ForEachClient(other, {
    if (other == cl || G_OnSameTeam(cl, other) || !G_Ai_Quarry(other) || !G_Ai_IsAirship(other)) {
      continue;
    }

    const float distance = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
    if (distance < nearest) {
      nearest = distance;
      best = other->entity;
    }
  });

  return best;
}

/**
 * @see g_aces.h
 */
const GameEntity *G_Ai_SelectTarget(const GameClient *cl, const GameAiPilot *p) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t strength = 1 + G_Ai_Wingmen(cl, wingmen);

  const GameEntity *best = NULL;
  float bestScore = -FLT_MAX;

  G_ForEachClient(other, {
    if (other == cl || !G_Ai_Quarry(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
      continue;
    }

    // it goes down after an enemy below the deck only if it is near, and leaves the rest to climb out to
    // it, rather than following each down to the ground and fighting there
    if (G_Ai_BelowDeck(other) && Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) > doctrine.selfDefence) {
      continue;
    }

    const float score = G_Ai_TargetScore(cl, p, other, strength);
    if (score > bestScore) {
      bestScore = score;
      best = other->entity;
    }
  });

  return best ?: G_Ai_KnownAirship(cl) ?: G_Ai_SelectBalloon(cl) ?: G_Ai_KnownBalloon(cl, p);
}

/**
 * @return The enemy that has a teammate in its sights, near enough to shoot it, that the bot is best
 * placed to clear: no other teammate bot is nearer to it. Or NULL.
 */
static const GameEntity *G_Ai_Rescue(const GameClient *cl) {

  // with no guns of its own, a bot clears no tail: a bomber's or an observer's gunners defend it alone
  if (G_Ai_Aircraft(cl)->numGuns == 0) {
    return NULL;
  }

  const GameClient *pursuer = NULL;
  float closest = doctrine.tailRange;

  G_ForEachClient(mate, {
    if (mate == cl || !G_OnSameTeam(cl, mate) || !G_Ai_IsAirborne(mate)) {
      continue;
    }

    const Vec3 mateForward = G_Ai_Forward(mate);

    G_ForEachClient(enemy, {
      if (G_OnSameTeam(cl, enemy) || !G_Ai_Quarry(enemy)) {
        continue;
      }

      const Vec3 offset = Vec3_Subtract(enemy->entity->s.origin, mate->entity->s.origin);
      const float distance = Vec3_Length(offset);
      if (distance >= closest || distance < 1.f) {
        continue;
      }

      // behind the teammate, and pointed at it
      const Vec3 dir = Vec3_Scale(offset, 1.f / distance);
      if (Vec3_Dot(dir, mateForward) > -.5f || Vec3_Dot(G_Ai_Forward(enemy), Vec3_Negate(dir)) < .85f) {
        continue;
      }

      closest = distance;
      pursuer = enemy;
    });
  });

  if (!pursuer) {
    return NULL;
  }

  const float mine = Vec3_Distance(cl->entity->s.origin, pursuer->entity->s.origin);
  if (mine > doctrine.rescueRange) {
    return NULL;
  }

  // the nearest teammate to it that can clear it goes, and the others keep their stations
  G_ForEachClient(other, {
    if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other) ||
        gamePilots[other->ps.client].landing || G_Ai_Aircraft(other)->numGuns == 0) {
      continue;
    }

    const float d = Vec3_Distance(other->entity->s.origin, pursuer->entity->s.origin);
    if (d < mine || (d == mine && other->ps.client < cl->ps.client)) {
      return NULL;
    }
  });

  return pursuer->entity;
}

/**
 * @return The nearest machine gun nest of the enemy's, or of no team's, that stands within its reach of the
 * point, and the margin beyond it, or NULL.
 */
static const GameGroundGun *G_Ai_Nest(const GameClient *cl, const Vec3 point, float margin) {

  const GameGroundGun *nearest = NULL;
  float distance = FLT_MAX;

  for (int32_t i = 0; i < gameNumGroundGuns; i++) {
    const GameGroundGun *nest = &gameGroundGuns[i];
    if (!G_GroundGun_IsStanding(nest) || nest->piece->role != ARTILLERY_MACHINE_GUN ||
        (nest->team && nest->team == cl->persistent.team)) {
      continue;
    }

    const float d = Vec2_Distance(Vec3_XY(point), Vec3_XY(nest->ent->s.origin));
    if (d < nest->range + margin && d < distance) {
      distance = d;
      nearest = nest;
    }
  }

  return nearest;
}

/**
 * @return The artillery piece that the entity is, if the bot may strike it, or NULL: one of the enemy's,
 * or of no team's, that stands. With bombs aboard, the bot may bomb any of them, the anti-aircraft guns
 * and the machine guns among them. With its guns alone, it strafes field guns and howitzers only, and no
 * other gun, which fires back: an anti-aircraft gun from 400 m to 4 km, all of a run in, and a machine gun
 * from 20 to 700 m, all of a pass, which seldom puts as many bullets into a gun as it takes to destroy it.
 * Nor does it strafe a field gun within a machine gun nest's reach, as its pass would be within it
 * whichever way it came. On its way home it strikes none, with bombs aboard or not.
 */
static const GameGroundGun *G_Ai_StrikePiece(const GameClient *cl, const GameEntity *ent) {

  const GameGroundGun *a = G_GroundGun(ent);
  if (!G_GroundGun_IsStanding(a) || (a->team && a->team == cl->persistent.team) ||
      G_MissionKeeps(cl->persistent.team, a->objective)) {
    return NULL;
  }

  if (cl->inventory[AMMO_BOMBS] > 0) {
    return a;
  }

  if (a->piece->role != ARTILLERY_FIELD || G_Ai_Aircraft(cl)->numGuns < 1 || cl->inventory[AMMO_BULLETS] < 1 ||
      G_Ai_Nest(cl, Box3_Center(a->ent->absBounds), 0.f)) {
    return NULL;
  }

  return a;
}

/**
 * @return The enemy whose aircraft on the ground the entity is, if the bot may strafe it, or NULL. A
 * pilot who has just spawned has a fair chance to get away: their aircraft is let alone for a while, and
 * while it rolls, unless it has fired. The bot strafes it with its guns alone, and no more than a field
 * gun where a machine gun nest reaches it, and not at all on its way home.
 */
static const GameClient *G_Ai_Strafable(const GameClient *cl, const GameEntity *ent) {

  if (!ent || !ent->client) {
    return NULL;
  }

  const GameClient *enemy = ent->client;
  if (!G_Ai_IsGrounded(enemy) || G_OnSameTeam(cl, enemy) || gameAircraft[enemy->ps.client].fire) {
    return NULL;
  }

  const uint32_t fired = gameAircraft[enemy->ps.client].fireTime;
  if (!(fired && fired >= enemy->respawnTime) &&
      (gameLevel.time - enemy->respawnTime < (uint32_t) doctrine.groundGrace ||
       Vec2_Length(Vec3_XY(enemy->ps.pmState.velocity)) >= doctrine.groundRest)) {
    return NULL;
  }

  if (cl->inventory[AMMO_BOMBS] > 0 || G_Ai_Aircraft(cl)->numGuns < 1 || cl->inventory[AMMO_BULLETS] < 1 ||
      G_Ai_Nest(cl, ent->s.origin, 0.f)) {
    return NULL;
  }

  return enemy;
}

/**
 * @return The vehicle, car or vessel that the entity is, if the bot may strafe it, or NULL: one of the enemy's that is
 * not destroyed. A civilian's is no one's to attack, and one that the player's mission keeps is left to the player. The
 * bot strafes it with its guns alone, and not where a machine gun nest reaches it.
 */
static const GameVehicle *G_Ai_StrafableVehicle(const GameClient *cl, const GameEntity *ent) {

  const GameVehicle *v = ent && ent->inUse ? G_Vehicle(ent) : NULL;
  if (!v || v->destroyed || !v->team || v->team == cl->persistent.team || G_MissionKeeps(cl->persistent.team, v->objective)) {
    return NULL;
  }

  if (cl->inventory[AMMO_BOMBS] > 0 || G_Ai_Aircraft(cl)->numGuns < 1 || cl->inventory[AMMO_BULLETS] < 1 ||
      G_Ai_Nest(cl, ent->s.origin, 0.f)) {
    return NULL;
  }

  return v;
}

/**
 * @brief A target that is not an aircraft in flight, as a bot attacks it.
 */
typedef struct {
  Vec3 point;              // what it aims at
  Vec3 velocity;           // how it moves
  float ground;            // the height of the ground beneath it
  int32_t piece;           // the slot of a ground gun, or -1
  const GameAiAttack *attack; // how one of its kind is attacked
} GameAiMark;

/**
 * @return True if the entity is a target that is not an aircraft in flight, which the bot attacks in
 * passes: a balloon, or a ground gun that it may strike, or an aircraft on the ground that it may strafe.
 * Sets the mark to it.
 */
static bool G_Ai_Mark(const GameClient *cl, const GameEntity *ent, GameAiMark *mark) {

  if (!ent) {
    return false;
  }

  const GameBalloon *b = G_Balloon(ent);
  if (b) {
    *mark = (GameAiMark) { .point = ent->s.origin, .ground = b->ground.z, .piece = -1, .attack = &doctrine.balloonAttack };
    return true;
  }

  const GameClient *enemy = G_Ai_Strafable(cl, ent);
  if (enemy) {
    *mark = (GameAiMark) { .point = ent->s.origin, .velocity = enemy->ps.pmState.velocity, .ground = ent->s.origin.z,
                           .piece = -1, .attack = &doctrine.gunAttack };
    return true;
  }

  // a vehicle moves along its road, which the bot leads as it does an aircraft that rolls
  const GameVehicle *vehicle = G_Ai_StrafableVehicle(cl, ent);
  if (vehicle) {
    *mark = (GameAiMark) { .point = Box3_Center(ent->absBounds), .velocity = Vec3_Scale(vehicle->dir, vehicle->speed),
                           .ground = ent->s.origin.z, .piece = -1, .attack = &doctrine.gunAttack };
    return true;
  }

  const GameGroundGun *gun = G_Ai_StrikePiece(cl, ent);
  if (gun) {
    *mark = (GameAiMark) { .point = Box3_Center(gun->ent->absBounds), .ground = gun->ent->s.origin.z,
                           .piece = (int32_t) (gun - gameGroundGuns), .attack = &doctrine.gunAttack };
    return true;
  }

  return false;
}

/**
 * @return True if the bot sees the point on the ground, as it would an aircraft there, or farther, if what is there
 * fires: near enough, by day or by the light of the night, through the weather, with nothing but `ent` itself between
 * them.
 */
static bool G_Ai_SeesGround(const GameClient *cl, const Vec3 point, bool firing, const GameEntity *ent) {

  const Vec3 eye = cl->entity->s.origin;

  if (G_CloudDensity(eye) > doctrine.cloudInside) {
    return false;
  }

  // one that fires gives itself away, by day or night, by its flashes and its smoke, as far off across
  // the ground as an aircraft is seen by day
  const float distance = firing ? Vec2_Distance(Vec3_XY(eye), Vec3_XY(point)) : Vec3_Distance(eye, point);
  const float sight = firing ? doctrine.sight : doctrine.sight * Mixf(doctrine.nightSight, 1.f, G_Light());

  if ((distance > sight && !G_Ai_FlareLit(point)) || !G_WeatherClear(eye, point)) {
    return false;
  }

  const CollisionTrace tr = gi.Trace(eye, point, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID);
  return tr.fraction == 1.f || tr.ent == ent;
}

/**
 * @return True if the bot sees the artillery piece.
 */
static bool G_Ai_SeesPiece(const GameClient *cl, const GameGroundGun *a) {
  return G_Ai_SeesGround(cl, Box3_Center(a->ent->absBounds), a->firing, a->ent);
}

/**
 * @brief Something a team holds, that its enemy attacks: a balloon, an aerodrome, a gun, or a bomber or
 * an observation plane in the air. One notion serves all, and any other that the game comes to have: where
 * it is, what threatens it, and the alarm that raises its team's pilots.
 */
typedef struct {

  /**
   * @brief Whether the slot holds an objective of a team in this level.
   */
  bool valid;

  /**
   * @brief How far from it a bot answers its alarm, and how near a threat to it must be to be chased.
   */
  float range;

  /**
   * @brief The team that holds it.
   */
  const GameTeam *team;

  /**
   * @brief The space it takes, which is a point for a balloon, and its field for an aerodrome.
   */
  Box3 bounds;

  /**
   * @brief How near its bounds an enemy aircraft attacks it, and how high above them at the most.
   */
  float close, ceiling;

  /**
   * @brief Whether it is lost, and when it was, for a balloon that burns or an artillery piece that is
   * destroyed: its loss is avenged by the alarm, whatever is near it, and the pilot who did it, if an
   * enemy, is a threat while it lasts.
   */
  bool lost, wasFlying, sounding;
  uint32_t lostAt;
  int32_t culprit;

  /**
   * @brief The damage each client has done it when last looked at, and when each last did it more.
   */
  float damage[MAX_CLIENTS];
  uint32_t damagedAt[MAX_CLIENTS];

  /**
   * @brief The alarm: until when it sounds, the enemy that the defenders go after, how many enemy
   * aircraft threaten the objective, and how many of its team's aircraft answer.
   */
  uint32_t until;
  const GameClient *threat;
  int32_t threats, cap;

  /**
   * @brief Which clients are threats to it now, so that one that a defender has already engaged is
   * not mistaken for another fight that it can not leave.
   */
  bool threatening[MAX_CLIENTS];
} GameObjective;

/**
 * @brief The slot of the first of the objectives that are aircraft, which come after the balloons, the
 * aerodromes and the guns, one for each client.
 */
#define G_AI_CREW_FIRST (G_MAX_BALLOONS + MAX_AERODROMES + G_MAX_GROUND_GUNS)

static GameObjective objectives[G_AI_CREW_FIRST + MAX_CLIENTS];

/**
 * @brief The frame that the objectives were last looked at in.
 */
static uint32_t objectivesTime = UINT32_MAX;

/**
 * @return The nearest point of the objective's bounds to the point.
 */
static Vec3 G_Ai_ObjectivePoint(const GameObjective *o, const Vec3 point) {
  return Box3_ClampPoint(o->bounds, point);
}

/**
 * @return True if the enemy aircraft is attacking the objective, as the doctrine takes it: near it,
 * or approaching it within the approach range, its nose on it, and in either case below the ceiling
 * above it, so that an aircraft that cruises over it, high, is not.
 */
static bool G_Ai_Attacking(const GameObjective *o, const GameClient *enemy) {

  const Vec3 origin = enemy->entity->s.origin;
  const Vec3 point = G_Ai_ObjectivePoint(o, origin);

  if (origin.z - o->bounds.maxs.z > o->ceiling) {
    return false;
  }

  const Vec3 offset = Vec3_Subtract(point, origin);
  const float distance = Vec3_Length(offset);

  if (distance < o->close) {
    return true;
  }

  const Vec3 velocity = enemy->ps.pmState.velocity;
  return distance < doctrine.approachRange && Vec3_Length(velocity) > 1.f &&
    Vec3_Dot(Vec3_Normalize(velocity), Vec3_Normalize(offset)) > cosf(Radians(doctrine.approachCone));
}

/**
 * @brief Looks at one objective: whether it is lost, who has damaged it, and who threatens it, and
 * sounds or lets lapse its alarm.
 */
static void G_Ai_UpdateObjective(GameObjective *o, int32_t slot) {

  const uint32_t now = gameLevel.time;

  const GameBalloon *b = slot < G_MAX_BALLOONS ? &gameBalloons[slot] : NULL;

  const int32_t piece = slot - G_MAX_BALLOONS - MAX_AERODROMES;
  const int32_t crewed = slot - G_AI_CREW_FIRST;
  const GameGroundGun *a = piece >= 0 && crewed < 0 ? &gameGroundGuns[piece] : NULL;

  // a balloon, or an artillery piece, is lost as it burns, or is destroyed, and is damaged by its enemy, as
  // is an aircraft, which is an objective only while it flies, and is never lost
  const float *damage = b ? b->damage : a ? a->damage : crewed >= 0 ? gameAircraft[crewed].damage : NULL;
  if (damage) {
    const bool flying = b ? G_Balloon_IsFlying(b) : a ? G_GroundGun_IsStanding(a) : true;
    const bool lost = b ? (b->state == G_BALLOON_BURNING || b->state == G_BALLOON_FALLING || b->state == G_BALLOON_WRECK) : a && !flying;

    if (o->wasFlying && !flying && lost) {
      o->lost = true;
      o->lostAt = now;
      o->culprit = Pm_MostDamage(damage, MAX_CLIENTS);
    } else if (flying) {
      o->lost = false;
    }
    o->wasFlying = flying;

    for (int32_t i = 0; i < MAX_CLIENTS; i++) {
      if (damage[i] > o->damage[i]) {
        o->damagedAt[i] = now;
      }
      o->damage[i] = damage[i];
    }
  }

  if (b) {
    const Vec3 at = G_Balloon_IsFlying(b) ? b->ent->s.origin : b->rest;
    o->bounds = MakeBox3(Vec3_Subtract(at, Vec3_One()), Vec3_Add(at, Vec3_One()));
  }

  const bool lost = o->lost && now - o->lostAt < (uint32_t) doctrine.lostMillis;

  o->threat = NULL;
  o->threats = 0;
  memset(o->threatening, 0, sizeof(o->threatening));

  float nearest = FLT_MAX;
  bool chosenDamaged = false;

  G_ForEachClient(enemy, {
    if (!G_Ai_IsAirborne(enemy) || !G_Ai_Quarry(enemy) || (enemy->persistent.team && enemy->persistent.team == o->team)) {
      continue;
    }

    const int32_t c = enemy->ps.client;

    // a threat only while it stays near the objective: it is not chased off across the lines
    const float distance = Vec3_Distance(enemy->entity->s.origin, G_Ai_ObjectivePoint(o, enemy->entity->s.origin));
    if (distance > o->range) {
      continue;
    }

    // the one that has damaged it lately, or that burned it, or else the one that attacks it: of an aircraft,
    // the one that has hit it, for as long as the alarm lasts, or any that comes within a kilometre of it
    const uint32_t hit = crewed >= 0 ? doctrine.coverMillis : doctrine.damagedMillis;
    const bool damaged = (o->damagedAt[c] && now - o->damagedAt[c] < hit) || (lost && o->culprit == c);
    if (!damaged && (crewed >= 0 ? distance >= doctrine.coverClose : !G_Ai_Attacking(o, enemy))) {
      continue;
    }

    o->threats++;
    o->threatening[c] = true;

    if ((damaged && !chosenDamaged) || (damaged == chosenDamaged && distance < nearest)) {
      o->threat = enemy;
      nearest = distance;
      chosenDamaged = damaged;
    }
  });

  // an aircraft's alarm sounds while the enemy that hit it is a threat, which is the whole of it: there is no
  // guarding it after, and an enemy that is shot down, or gone out of range, ends it at once
  if (crewed >= 0) {
    o->until = o->threats ? now + 1 : 0;
  } else if (o->threats) {
    o->until = now + doctrine.alarmMillis;
  }
  if (lost) {
    o->until = Maxi(o->until, o->lostAt + doctrine.lostMillis);
  }

  o->cap = Mini(doctrine.defendMax, doctrine.defendBase + doctrine.defendPerThreat * Maxi(o->threats - 1, 0) + (lost ? doctrine.defendLost : 0));

  const bool is = o->until > now;
  if (is != o->sounding) {
    o->sounding = is;
    G_Ai_Profile_Event(-1, "ALARM", "event=%s objective=%d kind=%s team=%d lost=%d threats=%d cap=%d threat=%d", is ? "raise" : "clear",
                       slot, b ? "balloon" : a ? "artillery" : crewed >= 0 ? "aircraft" : "aerodrome", o->team ? (int32_t) o->team->id : -1, lost, o->threats, o->cap,
                       o->threat ? o->threat->ps.client : -1);
  }
}

/**
 * @brief Looks at the level's objectives, once a frame: the balloons that teams fly, and the aerodromes
 * that they fly from. A level without them has none, and this does nothing.
 */
static void G_Ai_UpdateObjectives(void) {

  if (objectivesTime == gameLevel.time) {
    return;
  }
  objectivesTime = gameLevel.time;

  for (int32_t i = 0; i < (int32_t) lengthof(objectives); i++) {
    GameObjective *o = &objectives[i];

    if (i < G_MAX_BALLOONS) {
      const GameBalloon *b = &gameBalloons[i];
      o->valid = G_Balloon_IsInUse(b) && b->team;
      if (o->valid) {
        o->team = b->team;
        o->close = doctrine.balloonClose;
        o->ceiling = doctrine.balloonCeiling;
      }
    } else if (i < G_MAX_BALLOONS + MAX_AERODROMES) {
      const int32_t j = i - G_MAX_BALLOONS;
      const GameAerodrome *a = j < gameNumAerodromes ? &gameAerodromes[j] : NULL;

      // one aloft bounds nothing, and one of no team's is no team's to defend
      o->valid = a && a->team && !a->air && a->entity->inUse;
      if (o->valid) {
        o->team = a->team;
        o->bounds = a->entity->absBounds;
        o->close = doctrine.aerodromeClose;
        o->ceiling = doctrine.aerodromeCeiling;
      }
    } else if (i < G_AI_CREW_FIRST) {
      const int32_t j = i - G_MAX_BALLOONS - MAX_AERODROMES;
      const GameGroundGun *a = j < gameNumGroundGuns ? &gameGroundGuns[j] : NULL;

      // a piece of a team's, while it stands, and while its loss is avenged
      o->valid = a && a->team && a->ent && a->ent->inUse &&
        (!a->destroyed || gameLevel.time - a->destroyedTime < (uint32_t) doctrine.lostMillis);
      if (o->valid) {
        o->team = a->team;
        o->bounds = a->ent->absBounds;
        o->close = doctrine.artilleryClose;
        o->ceiling = doctrine.artilleryCeiling;
      }
    } else {
      const int32_t j = i - G_AI_CREW_FIRST;
      const GameClient *crew = j < sv_maxClients->integer ? ge.clients[j] : NULL;

      // a bomber or an observation plane of a team's, in the air, that is no flight only passing by
      const bool valid = crew && crew->inUse && crew->entity && !crew->entity->dead && crew->persistent.team &&
        G_Ai_IsAirborne(crew) && G_Ai_IsCrewed(crew) && !G_Flight_Passes(crew);

      // it is one only from the moment it flies, and takes no account of what was done to it before
      if (valid != o->valid) {
        if (o->sounding) {
          G_Ai_Profile_Event(-1, "ALARM", "event=clear objective=%d kind=aircraft team=%d lost=0 threats=0 cap=0 threat=-1", i,
                             o->team ? (int32_t) o->team->id : -1);
        }
        *o = (GameObjective) { 0 };
        if (valid) {
          memcpy(o->damage, gameAircraft[j].damage, sizeof(o->damage));
        }
      }

      o->valid = valid;
      if (valid) {
        o->team = crew->persistent.team;
        o->bounds = MakeBox3(Vec3_Subtract(crew->entity->s.origin, Vec3_One()), Vec3_Add(crew->entity->s.origin, Vec3_One()));
      }
    }

    if (o->valid) {
      o->range = i < G_AI_CREW_FIRST ? doctrine.defendRange : doctrine.coverRange;
      G_Ai_UpdateObjective(o, i);
    }
  }
}

/**
 * @return True if the bot is in a fight that it can not leave: it clears an enemy off a teammate's
 * tail, or its target, which is not one that threatens the objective, is within the locked range.
 */
static bool G_Ai_Locked(const GameClient *cl, const GameAiPilot *p, const GameObjective *o) {

  if (p->rescueUntil > gameLevel.time) {
    return true;
  }

  const GameEntity *target = p->target;
  if (!target || !target->client || !G_Ai_Quarry(target->client) || o->threatening[target->client->ps.client]) {
    return false;
  }

  return Vec3_Distance(cl->entity->s.origin, target->s.origin) < doctrine.lockedRange;
}

/**
 * @return True if the pilot may answer the objective's alarm: none answers for its own aircraft, and an escort
 * never does, which holds to its station, and has the enemy that comes to its charge to fight there. An enemy
 * that a bomber's escorts met on their way in would otherwise draw them off it, and reach it behind them.
 */
static bool G_Ai_MayAnswer(const GameAiPilot *p, int32_t client, int32_t slot) {
  return !p->escort && slot != G_AI_CREW_FIRST + client;
}

/**
 * @brief Whether the bot answers an alarm, and which: the nearest objective of its team that an enemy
 * threatens, or that is lost and not yet avenged, within the defend range, or the cover range, for a
 * bomber or an observation plane that an enemy has shot at. Of the team's pilots who
 * could answer, only the nearest, as many as the alarm's cap allows, do, each flight counting as all of
 * its aircraft, so that the sky is not emptied of escorts for one enemy, and a bot that is already
 * answering holds its place. A bot in a fight it can not leave does not answer, a wingman follows its
 * leader, one with no guns of its own, a bomber or an observer, has none to answer with, and an escort holds to
 * its station.
 * @param p The bot's pilot, whose `defend` is set to the objective it answers, or cleared.
 * @return The enemy to go after, or NULL: with none, it flies to the objective, and guards it.
 */
static const GameEntity *G_Ai_Defend(const GameClient *cl, GameAiPilot *p) {

  G_Ai_UpdateObjectives();

  const int32_t previous = p->defend;
  p->defend = 0;

  const GameObjective *best = NULL;
  int32_t slot = -1;
  float nearest = FLT_MAX;

  if (!p->leader && cl->persistent.team && G_Ai_Aircraft(cl)->numGuns > 0) {

    const Vec3 origin = cl->entity->s.origin;

    for (int32_t i = 0; i < (int32_t) lengthof(objectives); i++) {
      const GameObjective *o = &objectives[i];

      if (!o->valid || o->team != cl->persistent.team || o->until <= gameLevel.time) {
        continue;
      }

      // an escort does not leave its station to answer an alarm
      if (!G_Ai_MayAnswer(p, cl->ps.client, i)) {
        continue;
      }

      const float mine = Vec3_Distance(origin, G_Ai_ObjectivePoint(o, origin));
      if (mine > o->range || mine >= nearest || G_Ai_Locked(cl, p, o)) {
        continue;
      }

      // those nearer to it answer first, a bot that already does as if it were nearer still, and their
      // flights count in full: the bot answers if the cap is not met before it
      const float key = mine * (previous == i + 1 ? .5f : 1.f);
      int32_t before = 0;

      G_ForEachClient(other, {
        if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
          continue;
        }

        const GameAiPilot *q = &gamePilots[other->ps.client];
        if (q->leader || q->landing || G_Ai_Aircraft(other)->numGuns == 0 || !G_Ai_MayAnswer(q, other->ps.client, i)) {
          continue;
        }

        const float theirs = Vec3_Distance(other->entity->s.origin, G_Ai_ObjectivePoint(o, other->entity->s.origin));
        if (theirs > o->range || G_Ai_Locked(other, q, o)) {
          continue;
        }

        const float theirKey = theirs * (q->defend == i + 1 ? .5f : 1.f);
        if (theirKey < key || (theirKey == key && other->ps.client < cl->ps.client)) {
          const GameClient *wingmen[G_AI_FLIGHT_SIZE];
          before += 1 + G_Ai_Wingmen(other, wingmen);
        }
      });

      if (before < o->cap) {
        nearest = mine;
        best = o;
        slot = i;
      }
    }
  }

  if (best) {
    p->defend = slot + 1;
  }

  if (p->defend != previous) {
    G_Ai_Profile_Event(cl->ps.client, "DEFEND", "event=%s objective=%d distance=%d threat=%d", best ? "begin" : "end",
                       best ? slot : previous - 1, best ? (int32_t) nearest : 0, best && best->threat ? best->threat->ps.client : -1);
  }

  return best && best->threat ? best->threat->entity : NULL;
}

/**
 * @brief Whether the bot patrols a combat air patrol, and which: the nearest that its team does not
 * hold, or with none such, the nearest, which it keeps. A fighter does, a leader or a bot alone, with
 * nothing else to do; a bomber and an observer have their own work.
 * @param p The bot's pilot, whose `patrol` is set to the patrol it flies, or cleared.
 * @return The patrol, or NULL.
 */
static const GameCap *G_Ai_Patrol(const GameClient *cl, GameAiPilot *p) {

  const int32_t previous = p->patrol;

  const GameCap *best = NULL;
  float nearest = FLT_MAX;
  bool wanted = false;

  if (!p->leader && !p->defend && cl->persistent.team && G_Ai_Aircraft(cl)->numGuns > 0) {
    const Vec3 origin = cl->entity->s.origin;

    for (int32_t i = 0; i < gameNumCaps; i++) {
      const GameCap *cap = &gameCaps[i];

      const bool want = cap->holder != cl->persistent.team;
      const float distance = Vec2_Distance(Vec3_XY(origin), Vec3_XY(cap->origin));

      if ((want && !wanted) || (want == wanted && distance < nearest)) {
        best = cap;
        nearest = distance;
        wanted = want;
      }
    }
  }

  p->patrol = best ? (int32_t) (best - gameCaps) + 1 : 0;

  if (p->patrol != previous) {
    G_Ai_Profile_Event(cl->ps.client, "PATROL", "event=%s cap=%d distance=%d", best ? "begin" : "end",
                       best ? p->patrol - 1 : previous - 1, best ? (int32_t) nearest : 0);
  }

  return best;
}

/**
 * @brief Whether the bot hunts an enemy balloon, and which: the nearest in the air within reach that fewer
 * than the doctrine's hunters already hunt, which it flies to until it sees it, and then attacks as any
 * target of opportunity. A fighter does, a leader or a bot alone, with nothing else to do; a flight hunts as its
 * leader does.
 * @param p The bot's pilot, whose `hunt` is set to the balloon it hunts, by its index plus one, or cleared.
 * @return The balloon's position, or NULL.
 */
static const GameBalloon *G_Ai_Hunt(const GameClient *cl, GameAiPilot *p) {

  const int32_t previous = p->hunt;

  const GameBalloon *best = NULL;
  float nearest = doctrine.huntRange;

  if (!p->leader && !p->defend && cl->persistent.team && G_Ai_Aircraft(cl)->numGuns > 0) {
    const Vec3 origin = cl->entity->s.origin;

    for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
      const GameBalloon *b = &gameBalloons[i];
      if (!G_Balloon_IsFlying(b) || !b->team || b->team == cl->persistent.team ||
          G_MissionKeeps(cl->persistent.team, b->objective)) {
        continue;
      }

      // a balloon that others hunt enough is theirs
      int32_t hunters = 0;
      G_ForEachClient(other, {
        if (other != cl && other->ai && G_OnSameTeam(cl, other) && gamePilots[other->ps.client].hunt == i + 1) {
          hunters++;
        }
      });

      if (hunters >= doctrine.huntMax && previous != i + 1) {
        continue;
      }

      const float distance = Vec2_Distance(Vec3_XY(origin), Vec3_XY(b->ent->s.origin));
      if (distance < nearest || (previous == i + 1 && distance < doctrine.huntRange)) {
        best = b;
        nearest = distance;
      }
    }
  }

  p->hunt = best ? (int32_t) (best - gameBalloons) + 1 : 0;

  if (p->hunt != previous) {
    G_Ai_Profile_Event(cl->ps.client, "HUNT", "event=%s balloon=%d distance=%d", best ? "begin" : "end",
                       best ? p->hunt - 1 : previous - 1, best ? (int32_t) nearest : 0);
  }

  return best;
}

/**
 * @brief A sign in the sky, which a bot with nothing else to do flies to look into: where an aircraft's guns
 * were last fired, or a flare burns, or a battery's flak bursts. A place and when, kept for the few that the
 * sky holds at once. A sign is every team's, but for flak, which is the gun's own team's alone, who are told
 * by it where the enemy flies; its maker is the client who fired, or -1, whose own flight does not go to it.
 */
typedef struct {
  bool used;
  Vec3 origin;
  uint32_t time;
  const GameTeam *team;
  int32_t maker;
} GameAiSign;

static struct {
  GameAiSign signs[8];
  uint32_t time;
} signs;

/**
 * @see g_aces.h
 */
void G_Ai_Sign(const Vec3 point, const GameTeam *team, int32_t maker) {

  // one fight is one sign, which is kept up by its firing, and follows it
  GameAiSign *sign = NULL;
  for (size_t i = 0; i < lengthof(signs.signs); i++) {
    GameAiSign *s = &signs.signs[i];

    if (s->used && s->team == team && Vec3_Distance(s->origin, point) < doctrine.signNear) {
      sign = s;
      break;
    }

    if (!sign || (sign->used && (!s->used || s->time < sign->time))) {
      sign = s;
    }
  }

  // or it takes a free place, or the oldest
  sign->used = true;
  sign->origin = point;
  sign->time = gameLevel.time;
  sign->team = team;
  sign->maker = maker;
}

/**
 * @brief Makes this frame's signs: where an aircraft has fired since the last, and where a flare burns. It is
 * called from every bot's decision, busy or not, so that what is fired is seen when it is, and a bot that comes
 * to it idle, long after, is not shown a sign of it, dated now, at where the aircraft has flown to since. Fire
 * older than a decision's span is no one's to see now, whatever the gap since the last scan.
 */
static void G_Ai_UpdateSigns(void) {

  if (signs.time == gameLevel.time) {
    return;
  }

  uint32_t since = signs.time;
  if (gameLevel.time > (uint32_t) doctrine.decisionMillis && gameLevel.time - since > (uint32_t) doctrine.decisionMillis) {
    since = gameLevel.time - (uint32_t) doctrine.decisionMillis;
  }

  signs.time = gameLevel.time;

  G_ForEachClient(cl, {
    if (G_IsFlying(cl) && gameAircraft[cl->ps.client].fireTime > since) {
      G_Ai_Sign(cl->entity->s.origin, NULL, cl->ps.client);
    }
  });

  G_Ai_CollectFlares();

  for (int32_t i = 0; i < flares.count; i++) {
    G_Ai_Sign(flares.origins[i], NULL, flares.owners[i]);
  }
}

/**
 * @return True if the sign is its own flight's: that the bot, a leader or a bot alone, or one of its wingmen, made.
 */
static bool G_Ai_OwnSign(const GameClient *cl, const GameAiSign *sign) {

  if (sign->maker < 0) {
    return false;
  }

  if (sign->maker == cl->ps.client) {
    return true;
  }

  const GameClient *maker = ge.clients[sign->maker];
  return maker->ai && gamePilots[sign->maker].leader == cl;
}

/**
 * @return True if the bot makes out the place in the sky, as it would an aircraft that stood there: not from
 * within a cloud, nor through weather or the ground, and within the range of a sign.
 */
static bool G_Ai_SeesSign(const GameClient *cl, const Vec3 point) {

  const Vec3 eye = cl->entity->s.origin;
  if (G_CloudDensity(eye) > doctrine.cloudInside) {
    return false;
  }

  if (Vec3_Distance(eye, point) > doctrine.signRange || !G_WeatherClear(eye, point)) {
    return false;
  }

  return gi.Trace(eye, point, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f;
}

/**
 * @brief Whether the bot flies to look into a sign in the sky, and where: the nearest that it makes out, that
 * is not its own flight's, nor the team's enemy's flak, and has been made in the last `signMillis`, and that
 * fewer than the doctrine's alarms' base of its team's aircraft, each flight counting as all of its aircraft,
 * already fly to. It is not handed what it finds there: it sees it, or does not, as it would anywhere. Once
 * it has set out, it flies to the place whatever becomes of the sign, and gives it up as it comes within
 * `signNear` of it, and finds nothing; or as a fight, an alarm or the flight home takes it from its course.
 * A fighter does, a leader or a bot alone, with nothing else to do; a crew does not, which fights only what is at its
 * elbow, and is no one to fly to a fight.
 * @param p The bot's pilot, whose `signing` and `sign` are set to where it flies, or cleared.
 * @return True if it flies to a sign.
 */
static bool G_Ai_Investigate(const GameClient *cl, GameAiPilot *p) {

  Vec3 route;
  float altitude;
  bool bomb;
  if (p->leader || p->defend || !cl->persistent.team || G_Ai_Aircraft(cl)->numGuns == 0 || G_Ai_IsCrewed(cl) ||
      G_Flight_Leg(cl, &route, &altitude, &bomb)) {
    return false;
  }

  const Vec3 origin = cl->entity->s.origin;

  if (p->signing) {
    if (Vec2_Distance(Vec3_XY(origin), Vec3_XY(p->sign)) >= doctrine.signNear) {
      return true;
    }

    p->signing = false;
    p->signGone = gameLevel.time;
    G_Ai_Profile_Event(cl->ps.client, "SIGN", "event=end reason=arrived distance=0");
    return false;
  }

  const GameAiSign *best = NULL;
  float nearest = FLT_MAX;

  for (size_t i = 0; i < lengthof(signs.signs); i++) {
    const GameAiSign *sign = &signs.signs[i];

    if (!sign->used || gameLevel.time - sign->time > (uint32_t) doctrine.signMillis ||
        (sign->team && sign->team != cl->persistent.team) || G_Ai_OwnSign(cl, sign)) {
      continue;
    }

    // not one that it has just been to, and found nothing at
    if (p->signGone && gameLevel.time - p->signGone < (uint32_t) doctrine.signMillis &&
        Vec2_Distance(Vec3_XY(p->sign), Vec3_XY(sign->origin)) < doctrine.signNear) {
      continue;
    }

    // nor one that it is already at: it is there, and sees what is
    const float distance = Vec3_Distance(origin, sign->origin);
    if (distance >= nearest || Vec2_Distance(Vec3_XY(origin), Vec3_XY(sign->origin)) < doctrine.signNear ||
        !G_Ai_SeesSign(cl, sign->origin)) {
      continue;
    }

    // as for an alarm, its flight counting in full, only so many go
    int32_t before = 0;

    G_ForEachClient(other, {
      const GameAiPilot *q = &gamePilots[other->ps.client];
      if (other != cl && other->ai && G_OnSameTeam(cl, other) && G_Ai_IsAirborne(other) && q->signing &&
          !q->landing && !q->leader && Vec2_Distance(Vec3_XY(q->sign), Vec3_XY(sign->origin)) < doctrine.signNear) {
        const GameClient *wingmen[G_AI_FLIGHT_SIZE];
        before += 1 + G_Ai_Wingmen(other, wingmen);
      }
    });

    if (before < doctrine.defendBase) {
      best = sign;
      nearest = distance;
    }
  }

  if (!best) {
    return false;
  }

  p->signing = true;
  p->sign = best->origin;

  G_Ai_Profile_Event(cl->ps.client, "SIGN", "event=begin x=%d y=%d distance=%d maker=%d", (int32_t) best->origin.x,
                     (int32_t) best->origin.y, (int32_t) nearest, best->maker);
  return true;
}

/**
 * @brief Readies the bot for its next pass: rolls how far off its reckoning of where its bombs will fall
 * is, at random within its skill's error, and forgets the trim that it learned for its guns.
 */
static void G_Ai_StrikeAim(const GameClient *cl, GameAiPilot *p) {

  const float error = G_Ai_Skilled(&doctrine.bombError, G_Ai_Skill(cl)) * sqrtf(Randomf());
  const float angle = RandomRangef(0.f, 2.f * (float) M_PI);

  p->strikeAim = MakeVec3(error * cosf(angle), error * sinf(angle), 0.f);
  p->strafeTrim = Vec3_Zero();
  p->diving = false;
}

/**
 * @brief Whether the bot strikes the enemy's artillery, and which piece. A fighter with no enemy in the
 * air to fight goes for the nearest piece of the enemy's that it sees, as it would for a balloon; but of
 * its team's fighters that strike, only those nearest their pieces, as many as the doctrine allows, each
 * flight counting in full, do, so that the guns do not empty the sky. A bomber with its bombs aboard goes
 * for the nearest piece wherever it is, as the chart shows it: bombing is its work. A bot holds the piece
 * it strikes while it may strike it, though it passes out of sight, or another comes nearer. A wingman
 * strikes with its leader, not alone.
 * @param p The bot's pilot, whose `strike` is set to the piece it strikes, or cleared.
 * @return The piece's entity, or NULL.
 */
static const GameEntity *G_Ai_Strike(const GameClient *cl, GameAiPilot *p) {

  const int32_t previous = p->strike;
  const bool bomber = G_Ai_IsBomber(cl);

  const GameGroundGun *best = NULL;
  float nearest = FLT_MAX;

  // an escort does not leave its station for the ground
  if (!p->leader && (bomber || !p->escort)) {
    const Vec3 origin = cl->entity->s.origin;

    for (int32_t i = 0; i < gameNumGroundGuns; i++) {
      const GameGroundGun *a = G_Ai_StrikePiece(cl, gameGroundGuns[i].ent);
      if (!a) {
        continue;
      }

      const float distance = Vec3_Distance(origin, Box3_Center(a->ent->absBounds));

      // the piece that it strikes it holds: going for the nearest, it would swap between the guns of a
      // battery as it flew past them, and turn back from each pull-out before it had flown out
      if (previous == i + 1) {
        nearest = distance;
        best = a;
        break;
      }

      if (distance >= nearest || (!bomber && !G_Ai_SeesPiece(cl, a))) {
        continue;
      }

      nearest = distance;
      best = a;
    }
  }

  // of the fighters that would strike, those nearest their pieces do, and their flights count in full
  if (best && !bomber) {
    int32_t before = 0;

    G_ForEachClient(other, {
      if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
        continue;
      }

      const GameAiPilot *q = &gamePilots[other->ps.client];
      if (!q->strike || q->leader || G_Ai_IsBomber(other)) {
        continue;
      }

      const float theirs = Vec3_Distance(other->entity->s.origin, Box3_Center(gameGroundGuns[q->strike - 1].ent->absBounds));
      if (theirs < nearest || (theirs == nearest && other->ps.client < cl->ps.client)) {
        const GameClient *wingmen[G_AI_FLIGHT_SIZE];
        before += 1 + G_Ai_Wingmen(other, wingmen);
      }
    });

    if (before >= doctrine.strikeMax) {
      best = NULL;
    }
  }

  p->strike = best ? (int32_t) (best - gameGroundGuns) + 1 : 0;

  if (p->strike != previous) {
    p->away = false;
    G_Ai_StrikeAim(cl, p);
    G_Ai_Profile_Event(cl->ps.client, "STRIKE", "event=%s piece=%d distance=%d bomber=%d", best ? "begin" : "end",
                       best ? p->strike - 1 : previous - 1, best ? (int32_t) nearest : 0, bomber);
  }

  return best ? best->ent : NULL;
}

/**
 * @brief Ends the bot's strike, if it strikes: it has another target, or none.
 */
static void G_Ai_EndStrike(const GameClient *cl, GameAiPilot *p) {

  if (p->strike) {
    G_Ai_Profile_Event(cl->ps.client, "STRIKE", "event=end piece=%d distance=0 bomber=%d", p->strike - 1, G_Ai_IsBomber(cl));
    p->strike = 0;
  }
}

/**
 * @return How many of the bot's teammates attack the enemy's aircraft on the ground about the point.
 */
static int32_t G_Ai_Strafers(const GameClient *cl, const Vec3 point) {
  int32_t count = 0;

  G_ForEachClient(other, {
    if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const GameEntity *target = gamePilots[other->ps.client].target;
    if (target && target->client && G_Ai_IsGrounded(target->client) &&
        Vec2_Distance(Vec3_XY(point), Vec3_XY(target->s.origin)) < doctrine.groundField) {
      count++;
    }
  });

  return count;
}

/**
 * @return The enemy aircraft on the ground that the bot strafes, or NULL: the one that it strafes already,
 * while it may, or else the nearest that it comes upon, unless enough of its team attack that field. Like
 * a strike, this is for a leader, or a bot on its own, and not for an escort.
 */
static const GameEntity *G_Ai_Strafe(const GameClient *cl, GameAiPilot *p) {

  if (p->leader || p->escort) {
    return NULL;
  }

  const Vec3 origin = cl->entity->s.origin;

  // the one that it strafes it holds through its passes, which take it farther off than it came upon it
  if (G_Ai_Strafable(cl, p->target) && Vec3_Distance(origin, p->target->s.origin) < 2.f * doctrine.groundRange) {
    return p->target;
  }

  const GameEntity *best = NULL;
  float nearest = doctrine.groundRange;

  G_ForEachClient(other, {
    // a client that is still loading the map has no entity
    if (!G_Ai_Strafable(cl, other->entity)) {
      continue;
    }

    const float distance = Vec3_Distance(origin, other->entity->s.origin);
    if (distance < nearest && G_Ai_Sees(cl, other) &&
        G_Ai_Strafers(cl, other->entity->s.origin) < doctrine.groundMax) {
      nearest = distance;
      best = other->entity;
    }
  });

  if (best) {
    p->away = false;
    G_Ai_StrikeAim(cl, p);
    G_Ai_Profile_Event(cl->ps.client, "STRAFE", "victim=%d distance=%d", best->client->ps.client, (int32_t) nearest);
  }

  return best;
}

/**
 * @return How many of the bot's teammates attack an enemy vehicle about the point.
 */
static int32_t G_Ai_VehicleStrafers(const GameClient *cl, const Vec3 point) {
  int32_t count = 0;

  G_ForEachClient(other, {
    if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const GameEntity *target = gamePilots[other->ps.client].target;
    if (target && G_Vehicle(target) && Vec2_Distance(Vec3_XY(point), Vec3_XY(target->s.origin)) < doctrine.groundField) {
      count++;
    }
  });

  return count;
}

/**
 * @return The enemy's vehicle, car or vessel that the bot strafes, or NULL: the one that it strafes already, while it
 * may, or else the nearest that it sees, unless enough of its team attack the convoy. It is what a bot does with no
 * enemy in the air to fight, no aircraft on the ground to strafe and no gun to strike: a vehicle is never a reason to
 * leave a fight. Like a strafe, it is for a leader, or a bot on its own, and not for an escort.
 */
static const GameEntity *G_Ai_StrafeVehicle(const GameClient *cl, GameAiPilot *p) {

  if (p->leader || p->escort) {
    return NULL;
  }

  const Vec3 origin = cl->entity->s.origin;

  if (G_Ai_StrafableVehicle(cl, p->target) && Vec3_Distance(origin, p->target->s.origin) < 2.f * doctrine.groundRange) {
    return p->target;
  }

  const GameEntity *best = NULL;
  float nearest = doctrine.groundRange;

  for (int32_t i = 0; i < PM_MAX_VEHICLES; i++) {
    const GameEntity *ent = gameVehicles[i].ent;

    const float distance = ent ? Vec3_Distance(origin, ent->s.origin) : FLT_MAX;
    if (distance < nearest && G_Ai_StrafableVehicle(cl, ent) &&
        G_Ai_SeesGround(cl, Box3_Center(ent->absBounds), false, ent) &&
        G_Ai_VehicleStrafers(cl, ent->s.origin) < doctrine.groundMax) {
      nearest = distance;
      best = ent;
    }
  }

  if (best && best != p->target) {
    p->away = false;
    G_Ai_StrikeAim(cl, p);
    G_Ai_Profile_Event(cl->ps.client, "STRAFE", "vehicle=%d distance=%d", best->s.number, (int32_t) nearest);
  }

  return best;
}

/**
 * @return The enemy the bot attacks, or NULL. An observer attacks nothing. A bomber with its bombs aboard
 * bombs the enemy's artillery. A teammate's pursuer comes first, and is cleared. A wingman attacks what
 * its leader does, or an enemy near it, as its nature bids, and a leader, or a bot on its own, hunts what
 * its flight is best to, and with no enemy in the air, strafes the enemy's aircraft on the ground that it
 * comes upon, or strikes the enemy's artillery, or else strafes the enemy's vehicles. A bot that has found
 * no flight, and has company that it waits for, fights only in its own defence until it has waited long
 * enough.
 */
static const GameEntity *G_Ai_ChooseTarget(const GameClient *cl, GameAiPilot *p) {

  // a crew of a scripted flight flies its route, and fights nothing on it but what is at its elbow: a fighter
  // that is shot at turns on its attacker, and returns to its route. A free flight has no route, and hunts
  const GameInfoFlight *flight = G_Flight(cl);
  const bool scripted = flight && !flight->free;
  if (scripted || (G_Ai_IsCrewed(cl) && G_Ai_Aircraft(cl)->numGuns > 0)) {
    const GameEntity *own = G_Ai_HasRounds(cl) ? G_Ai_SelectTarget(cl, p) : NULL;
    if (own && Vec3_Distance(cl->entity->s.origin, own->s.origin) < doctrine.selfDefence) {
      return own;
    }

    // a free crew with its bombs aboard has work of its own, the enemy's guns, that it flies to with no one at its
    // elbow; one with neither rounds nor bombs has none, and goes home
    return !scripted && cl->inventory[AMMO_BOMBS] > 0 ? G_Ai_Strike(cl, p) : NULL;
  }

  // an observer, with no guns, and no battery to bomb, fights nothing: it goes about its work, G_Ai_Observe
  if (G_Ai_IsObserver(cl)) {
    return NULL;
  }

  // with its guns out of rounds a bot has nothing to shoot an aircraft or a balloon down with, and answers no
  // alarm: what is left to it is what its bombs are for, alone as a bomber, or on a gun that its leader bombs
  if (G_Ai_Aircraft(cl)->numGuns > 0 && !G_Ai_HasRounds(cl)) {
    p->defend = 0;

    const GameEntity *shared = p->leader ? gamePilots[p->leader->ps.client].target : NULL;
    GameAiMark mark;
    return G_Ai_Mark(cl, shared, &mark) && mark.piece >= 0 ? shared : G_Ai_Strike(cl, p);
  }

  // a bomber with its bombs aboard flies to bomb the enemy's guns, whatever flies about it: it has no guns
  // to clear a teammate's tail with, or to answer an alarm, and its gunners defend it
  if (!p->leader && G_Ai_IsBomber(cl)) {
    const GameEntity *piece = G_Ai_Strike(cl, p);
    if (piece) {
      return piece;
    }
  }

  const GameEntity *rescue = G_Ai_Rescue(cl);
  if (rescue) {
    p->rescueUntil = gameLevel.time + 3000;
    return rescue;
  }

  if (p->rescueUntil > gameLevel.time && p->target && p->target->client && G_Ai_Quarry(p->target->client)) {
    return p->target;
  }

  // an alarm for its team's balloon or aerodrome breaks it off what it was at: it goes after the enemy
  // that threatens it, or flies to it and guards it
  const GameEntity *threat = G_Ai_Defend(cl, p);
  if (p->defend) {
    return threat;
  }

  if (p->leader) {
    const GameEntity *shared = gamePilots[p->leader->ps.client].target;

    // it attacks with its leader what is not in flight, in passes of its own, each after the one before:
    // held in formation on a leader that dives at one, it would dive faster than its aircraft stands to
    // keep up
    GameAiMark mark;
    if (G_Ai_Mark(cl, shared, &mark) &&
        (!shared->client || p->target == shared || G_Ai_Strafers(cl, shared->s.origin) < doctrine.groundMax)) {
      return shared;
    }

    if (shared && shared->client && G_Ai_Quarry(shared->client) &&
        Vec3_Distance(cl->entity->s.origin, shared->s.origin) < doctrine.sight + 500.f) {

      // a bold wingman takes the enemy next to the leader's, which it sees, rather than the same one
      if (p->independence > .6f) {
        const GameEntity *next = NULL;
        float distance = doctrine.clusterRange;

        G_ForEachClient(other, {
          if (other->entity == shared || !G_Ai_Quarry(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
            continue;
          }
          if (G_Ai_BelowDeck(other) && Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) > doctrine.selfDefence) {
            continue;
          }
          const float d = Vec3_Distance(shared->s.origin, other->entity->s.origin);
          if (d < distance) {
            distance = d;
            next = other->entity;
          }
        });

        if (next) {
          return next;
        }
      }

      return shared;
    }

    // with nothing to share, an enemy at its very elbow is its own to fight
    const GameEntity *own = G_Ai_SelectTarget(cl, p);
    if (own && Vec3_Distance(cl->entity->s.origin, own->s.origin) < doctrine.selfDefence) {
      return own;
    }

    return NULL;
  }

  const GameEntity *target = G_Ai_SelectTarget(cl, p);

  // an escort leaves its station only for an enemy that threatens the one it escorts, or itself
  const GameClient *escorted = G_Ai_Escorted(p);
  if (escorted && target &&
      Vec3_Distance(escorted->entity->s.origin, target->s.origin) >= doctrine.escortEngage &&
      Vec3_Distance(cl->entity->s.origin, target->s.origin) >= doctrine.selfDefence) {
    target = NULL;
  }

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const bool ready = G_Ai_Wingmen(cl, wingmen) > 0 || gameLevel.time - p->spawned > doctrine.formMillis || !G_Ai_HasCompany(cl);

  // with no enemy in the air to fight, it goes for what is on the ground, once its flight is ready: an
  // aircraft that it comes upon, or else a gun, or else a vehicle
  if (!target) {
    if (!ready) {
      return NULL;
    }

    return G_Ai_Strafe(cl, p) ?: G_Ai_Strike(cl, p) ?: G_Ai_StrafeVehicle(cl, p);
  }

  if (ready) {
    return target;
  }

  return Vec3_Distance(cl->entity->s.origin, target->s.origin) < doctrine.selfDefence ? target : NULL;
}

/**
 * @return How hard to turn away from the teammates the aircraft is near, as a vector of at most unit
 * length, for it to keep two wingspans clear of each.
 */
static Vec3 G_Ai_Avoid(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);
  Vec3 avoid = Vec3_Zero();

  G_ForEachClient(other, {
    if (other == cl || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) > doctrine.avoidRange) {
      continue;
    }

    const float keep = 3.f * Maxf(Pm_Wingspan(a), Pm_Wingspan(G_Ai_Aircraft(other)));
    avoid = Vec3_Add(avoid, Pm_Separation(cl->entity->s.origin, cl->ps.pmState.velocity,
                                          other->entity->s.origin, other->ps.pmState.velocity, keep));
  });

  return Vec3_Length(avoid) > 1.f ? Vec3_Normalize(avoid) : avoid;
}

/**
 * @return How the aircraft's velocity turns, in radians a second about an axis, from its last moves.
 */
static Vec3 G_Ai_Turning(const GameClient *cl) {

  GameAiPilot *p = &gamePilots[cl->ps.client];
  const Vec3 velocity = cl->ps.pmState.velocity;

  if (gameLevel.time - p->turnTime >= 200) {
    const float seconds = (gameLevel.time - p->turnTime) * .001f;
    if (seconds < 1.f && Vec3_Dot(p->lastVelocity, p->lastVelocity) > 1.f && Vec3_Dot(velocity, velocity) > 1.f) {
      p->turn = Vec3_Scale(Vec3_Cross(p->lastVelocity, velocity), 1.f / (Vec3_Dot(velocity, velocity) * seconds));
    } else {
      p->turn = Vec3_Zero();
    }
    p->lastVelocity = velocity;
    p->turnTime = gameLevel.time;
  }

  return p->turn;
}

/**
 * @return How much foresight the bot has, from 0, none, for a new pilot, to 1, all of it, for an ace.
 */
static float G_Ai_Foresight(const GameClient *cl) {
  return Clampf01((G_Ai_Skill(cl) - doctrine.turnJudgeNone) / (doctrine.turnJudgeAll - doctrine.turnJudgeNone));
}

/**
 * @brief Where the bot and the other come nearest, each carried on at the turn that it makes, as much of it as
 * the bot's skill carries on, rather than straight on.
 * @param when In, the time of their nearest approach on straight lines; out, on the turns, or unchanged if the
 * bot carries on none.
 * @param miss In and out, where the other lies from the bot then.
 */
static void G_Ai_TurnedApproach(const GameClient *cl, const GameClient *other, float horizon, float *when, Vec3 *miss) {

  const float share = G_Ai_Foresight(cl);
  if (share <= 0.f) {
    return;
  }

  Vec3 pa = cl->entity->s.origin, pb = other->entity->s.origin;
  Vec3 va = cl->ps.pmState.velocity, vb = other->ps.pmState.velocity;
  const float la = Vec3_Length(va), lb = Vec3_Length(vb);
  const Vec3 wa = Vec3_Scale(G_Ai_Turning(cl), share), wb = Vec3_Scale(G_Ai_Turning(other), share);

  float best = Vec3_Distance(pa, pb), bestTime = 0.f;
  Vec3 bestMiss = Vec3_Subtract(pb, pa);

  const float step = .1f;
  for (float u = step; u <= horizon; u += step) {
    va = Vec3_Scale(Vec3_Normalize(Vec3_Fmaf(va, step, Vec3_Cross(wa, va))), la);
    vb = Vec3_Scale(Vec3_Normalize(Vec3_Fmaf(vb, step, Vec3_Cross(wb, vb))), lb);
    pa = Vec3_Fmaf(pa, step, va);
    pb = Vec3_Fmaf(pb, step, vb);

    const float distance = Vec3_Distance(pa, pb);
    if (distance < best) {
      best = distance;
      bestTime = u;
      bestMiss = Vec3_Subtract(pb, pa);
    }
  }

  *when = bestTime;
  *miss = bestMiss;
}

/**
 * @brief Looks for an aircraft, of any team, that the bot will strike if neither turns. The closest
 * approach of two aircraft that fly straight on is where their relative position, along their relative
 * velocity, is least: at `t = -(r . v) / (v . v)` seconds, by as much as `|r + v t|`. If that is within a
 * few seconds, and by less than a margin of a few wingspans, more at a higher closing speed, the bot
 * breaks away: how soon, how wide, how hard and for how long, as its skill is, a novice early, wide and
 * long, and an ace late, close and briefly, as it overtakes an enemy; but from a teammate, or from an
 * aircraft that it meets, no later than a pilot of middling skill.
 * It breaks from the miss that it predicts: it turns away from where the other will pass, to the side
 * that opens the miss soonest, which, for the other aircraft that does the same, is the other side. For
 * a miss too small to tell sides by, a head-on pass, it breaks to its own right, up, as the pilots of the
 * day did, and so does the other, to its own, which is the other side of the pass. It holds a break for
 * a moment, so that it does not turn back into a pass that it has just opened, and breaks down only well
 * above the ground.
 * @return True if the bot breaks, or holds a break, and the direction it breaks to.
 */
static bool G_Ai_Collision(const GameClient *cl, GameAiPilot *p, float height, Vec3 *direction) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const float span = Pm_Wingspan(G_Ai_Aircraft(cl));

  float soonest = FLT_MAX, threatSkill = G_Ai_Skill(cl);
  Vec3 miss = Vec3_Zero();
  bool imminent = false;
  const GameClient *threat = NULL;
  float threatMargin = 0.f, threatClosing = 0.f;

  G_ForEachClient(other, {
    if (other == cl || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const Vec3 r = Vec3_Subtract(other->entity->s.origin, origin);
    if (Vec3_Length(r) > doctrine.collisionRange) {
      continue;
    }

    const Vec3 v = Vec3_Subtract(other->ps.pmState.velocity, velocity);
    const float vv = Vec3_Dot(v, v);
    if (vv < 1.f) {
      continue;
    }

    // as near as its skill lets it pass the other
    const float s = G_Ai_PassSkill(cl, other, v);

    // the aircraft it hunts is let closer, to gun range and a little within it, before it breaks from it
    const float t = -Vec3_Dot(r, v) / vv;
    const float horizon = G_Ai_Skilled(p->target == other->entity ? &doctrine.collisionTargetHorizon : &doctrine.collisionHorizon, s);

    // an airship is a long hull, rather than a point: it is how near the bot comes to any of it, over the seconds ahead
    if (G_Ai_IsAirship(other)) {
      const float radius = G_Ai_HullRadius(G_Ai_Aircraft(other));
      const float keep = radius + (p->target == other->entity ? doctrine.airshipClear :
                                   2.f * span + G_Ai_Skilled(&doctrine.collisionLag, s) * sqrtf(vv));

      for (float u = .25f; u < horizon && u < soonest; u += .25f) {
        // where the bot will be, as the hull now lies
        const Vec3 at = Vec3_Fmaf(origin, -u, v);
        const Vec3 m = Vec3_Subtract(G_Ai_Hull(other, at), at);

        if (Vec3_Length(m) < keep) {
          soonest = u;
          miss = m;
          imminent = true;
          threat = other;
          threatSkill = s;
          threatMargin = keep;
          threatClosing = sqrtf(vv);
          break;
        }
      }
      continue;
    }

    float when = t;
    Vec3 m = Vec3_Fmaf(r, t, v);
    G_Ai_TurnedApproach(cl, other, horizon, &when, &m);

    if (when <= 0.f || when >= soonest || when >= horizon) {
      continue;
    }

    const float margin = G_Ai_Skilled(&doctrine.collisionSpans, s) * Maxf(span, Pm_Wingspan(G_Ai_Aircraft(other))) +
      G_Ai_Skilled(&doctrine.collisionLag, s) * sqrtf(vv);

    if (Vec3_Length(m) < margin) {
      soonest = when;
      miss = m;
      imminent = true;
      threat = other;
      threatSkill = s;
      threatMargin = margin;
      threatClosing = sqrtf(vv);
    }
  });

  if (!imminent) {
    if (p->breakUntil > gameLevel.time) {
      *direction = p->breakDirection;
      return true;
    }
    return false;
  }

  // a break already made is held, rather than made again from where the bot now points
  if (p->breakUntil > gameLevel.time) {
    *direction = p->breakDirection;
    return true;
  }

  const Vec3 forward = G_Ai_Forward(cl);

  Vec3 right = Vec3_Cross(forward, Vec3_Up());
  right = Vec3_Length(right) > .01f ? Vec3_Normalize(right) : MakeVec3(0.f, -1.f, 0.f);
  const Vec3 up = Vec3_Normalize(Vec3_Cross(right, forward));

  // away from where the other passes, across the bot's heading
  Vec3 away = Vec3_Negate(miss);
  away = Vec3_Fmaf(away, -Vec3_Dot(away, forward), forward);

  if (Vec3_Length(away) < 2.f) {
    away = Vec3_Fmaf(right, .5f, up);
  }
  away = Vec3_Normalize(away);

  // not down, near the ground: across, the way it was going
  if (away.z < 0.f && height < doctrine.deck) {
    away = Vec3_Fmaf(away, -Vec3_Dot(away, up), up);
    away = Vec3_Length(away) > .01f ? Vec3_Normalize(away) : right;
  }

  p->breakDirection = Vec3_Normalize(Vec3_Fmaf(forward, G_Ai_Skilled(&doctrine.breakGain, threatSkill), away));
  p->breakUntil = gameLevel.time + (uint32_t) G_Ai_Skilled(&doctrine.breakMillis, threatSkill);

  G_Ai_Profile_Event(cl->ps.client, "BREAK", "other=%d target=%d same=%d t=%.2f miss=%.1f margin=%.1f closing=%d range=%d",
                     threat->ps.client, p->target == threat->entity, G_OnSameTeam(cl, threat), soonest, Vec3_Length(miss),
                     threatMargin, (int32_t) threatClosing, (int32_t) Vec3_Distance(origin, threat->entity->s.origin));

  *direction = p->breakDirection;
  return true;
}

/**
 * @return True if a teammate is in the bot's line of fire, near enough to be hit.
 */
static bool G_Ai_FriendInLine(const GameClient *cl, const Vec3 aim, float range) {

  G_ForEachClient(other, {
    if (other == cl || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    // an airship is a long hull, which the line of fire may meet anywhere along it, and far beyond the target,
    // where the rounds that miss go on to
    if (G_Ai_IsAirship(other)) {
      const PMoveAircraft *a = G_Ai_Aircraft(other);
      const float radius = G_Ai_HullRadius(a);
      for (float x = a->bounds.mins.x; x < a->bounds.maxs.x + radius; x += radius) {
        const Vec3 at = Vec3_Fmaf(other->entity->s.origin, Minf(x, a->bounds.maxs.x), G_Ai_Forward(other));
        const Vec3 off = Vec3_Subtract(at, cl->entity->s.origin);
        const float along = Clampf(Vec3_Dot(off, aim), 0.f, range + doctrine.fireRange);
        if (Vec3_Length(Vec3_Fmaf(off, -along, aim)) < 1.5f * radius) {
          return true;
        }
      }
      continue;
    }

    const Vec3 offset = Vec3_Subtract(other->entity->s.origin, cl->entity->s.origin);
    const float distance = Vec3_Length(offset);
    if (distance < range + 20.f && distance > 1.f && Vec3_Dot(Vec3_Scale(offset, 1.f / distance), aim) > cosf(atanf(8.f / distance))) {
      return true;
    }
  });

  return false;
}

/**
 * @return The bot's place among the wingmen of the leader's flight, from 1, or 1 if it is not in it.
 */
static int32_t G_Ai_Place(const GameClient *cl, const GameClient *leader) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  for (int32_t i = 0; i < count; i++) {
    if (wingmen[i] == cl) {
      return i + 1;
    }
  }

  return 1;
}

/**
 * @brief Keeps a bot out of a dive that it can not pull out of above the ground, and eases it out of one
 * as it nears its never-exceed speed, where its controls would flutter and tear. The direction is brought
 * up to the steepest dive left to it, or to the floor if that is higher; `level` is the way it goes if the
 * direction has no heading of its own.
 * @return The most throttle that it flies at, which closes as it nears that speed.
 */
static float G_Ai_LimitDive(const PMoveAircraft *a, const Vec3 velocity, float height, float floor, const Vec3 level,
                            Vec3 *direction) {

  const float dive = height < doctrine.diveHeight ? doctrine.diveLimit : doctrine.steepDive;
  const float overspeed = Clampf01((Vec3_Length(velocity) / a->vne - doctrine.diveSpeed) / (1.f - doctrine.diveSpeed));

  const float lowest = Maxf(floor, -dive * (1.f - overspeed));
  if (direction->z < lowest) {
    Vec3 across = MakeVec3(direction->x, direction->y, 0.f);
    if (Vec3_Length(across) < .01f) {
      across = level;
    }
    *direction = Vec3_Fmaf(Vec3_Scale(Vec3_Normalize(across), sqrtf(1.f - lowest * lowest)), lowest, Vec3_Up());
  }

  return 1.f - overspeed;
}

/**
 * @return True if the leader turns hard: a bot that steers well off the way that it goes, or a player who is
 * banked steeply, as a player's bank is all that says where the player means to go.
 */
static bool G_Ai_IsBreaking(const GameClient *leader) {

  if (leader->ai) {
    const Vec3 velocity = leader->ps.pmState.velocity;
    return Vec3_Length(velocity) > 5.f &&
      Vec3_Dot(Vec3_Normalize(velocity), gamePilots[leader->ps.client].direction) < cosf(Radians(doctrine.breakAngle));
  }

  Vec3 right, up;
  Vec3_Vectors(leader->ps.pmState.viewAngles, NULL, &right, &up);

  return fabsf(Pm_Roll(right, up)) > doctrine.breakBank;
}

/**
 * @brief Flies the bot at its station off its leader, as the formation law bids: the slot is back and
 * to the side of the leader, by its place in the flight, in an echelon or a line abreast as it likes.
 */
static void G_Ai_Formation(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, const GameClient *leader,
                           int32_t place, float height) {

  const Vec3 velocity = leader->ps.pmState.velocity;
  const Vec3 nose = Vec3_Length(velocity) > 5.f ? velocity : G_Ai_Forward(leader);
  const Vec3 forward = Vec3_Normalize(MakeVec3(nose.x, nose.y, 0.f));
  const Vec3 right = Vec3_Cross(forward, Vec3_Up());

  const float span = G_Ai_FlightSpan(leader);

  // wingmen take the leader's right and left in turn, and each rank sits further out and back
  const float rank = (float) ((place + 1) / 2);
  const float side = (place & 1) ? 1.f : -1.f;

  // a leader that turns hard, for an enemy, the ground or the edge, is not turned into: they stand off
  const float widen = G_Ai_IsBreaking(leader) ? doctrine.breakWiden : 1.f;

  const float back = (p->abreast ? .8f : 2.5f) * span * p->spacing * rank * widen;
  const float lateral = 4.f * span * p->spacing * rank * side * widen;

  Vec3 slot = Vec3_Fmaf(leader->entity->s.origin, -back, forward);
  slot = Vec3_Fmaf(slot, lateral, right);

  const Vec3 wind = G_WindAt(cl->entity->s.origin);
  Pm_FormationCourse(a, &cl->ps.pmState, slot, velocity, wind, G_Ai_Avoid(cl), doctrine.decisionMillis / 1000.f,
                     &p->formation, &p->direction, &p->throttle);

  // a slot far above is climbed to no steeper than the aircraft holds its speed: pitched straight at it, a
  // slow wingman under a fast leader stalls, noses down, pitches up again, and low down flies into the ground
  const float altitude = cl->entity->s.origin.z;
  const float climbSpeed = Pm_ClimbSpeed(a, altitude);
  const float rate = Pm_ClimbRate(a, altitude, climbSpeed, 1.f, gameAircraft[cl->ps.client].power);
  const float steepest = Pm_ClimbLimit(&cl->ps.pmState, wind, climbSpeed, rate) + Maxf(Pm_ClimbTrim(&cl->ps.pmState, wind, climbSpeed, &p->climb), 0.f);
  if (p->direction.z > sinf(steepest)) {
    const Vec3 across = MakeVec3(p->direction.x, p->direction.y, 0.f);
    const Vec3 along = Vec3_Length(across) > .01f ? Vec3_Normalize(across) : forward;
    p->direction = Vec3_Fmaf(Vec3_Scale(along, cosf(steepest)), sinf(steepest), Vec3_Up());
  }

  // a slot far below is come down to no steeper, and no faster, than an enemy is
  const Vec3 own = cl->ps.pmState.velocity;
  const float most = G_Ai_LimitDive(a, own, height, -1.f, forward, &p->direction);
  p->throttle = Minf(p->throttle, most);

  // nor does it turn hard near that speed: banked over, its nose falls, and it gathers speed whatever it
  // is asked for
  if (most < 1.f) {
    const Vec3 track = Vec3_Normalize(MakeVec3(own.x, own.y, 0.f));
    const Vec3 across = MakeVec3(p->direction.x, p->direction.y, 0.f);
    const Vec3 turned = Pm_LimitTurn(track, Vec3_Normalize(across), doctrine.climbingTurn + most * 45.f);
    p->direction = Vec3_Fmaf(Vec3_Scale(turned, Vec3_Length(across)), p->direction.z, Vec3_Up());
  }
}

/**
 * @brief Keeps the bot's engine from wearing in the cold: a rotary has no radiator to close, and the
 * thin, cold air of a height cools it, at the power that it cruises at, below the temperature at which
 * it runs well, and wears it. Its pilot leans it a little, which its levers do; a bot alone opens the
 * throttle, if `open`, which heats it as it is worked harder, where a leader's or a wingman's holds its
 * flight's speed; and if it still runs cold, at a power that wears it, it comes down to warmer air.
 * @return The throttle at which the bot cruises, from the one it would.
 */
static float G_Ai_CruiseThrottle(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float throttle, bool open) {

  const GameAircraftState *s = &gameAircraft[cl->ps.client];
  const float range = a->temperatureMax - a->temperatureMin;

  // within a tenth of its band of the bottom of it, it works the engine harder, to full power at the
  // bottom
  if (open) {
    const float cold = Clampf01((a->temperatureMin + .1f * range - s->temperature) / (.1f * range));
    throttle = Mixf(throttle, doctrine.climbThrottle, cold);
  }

  // and colder, at a power that wears it, it comes down, a little at a time, until it runs warm
  const PMoveControls levers = { .throttle = throttle, .mixture = Pm_IdealMixture(a, cl->entity->s.origin.z) };
  const float output = Pm_EngineOutput(a, &levers, cl->entity->s.origin.z, s->power);

  if (s->temperature < a->temperatureMin && output > .5f && p->cruise > doctrine.coldFloor) {
    p->cruise = Maxf(doctrine.coldFloor, p->cruise - doctrine.coldDescent * doctrine.decisionMillis / 1000.f);
  }

  return throttle;
}

/**
 * @brief The nose rides a few degrees off where it is flown, which an aircraft that crosses it does not
 * show, but a target that stands still does: the bot learns how far off, and flies as far the other way.
 * @return The direction to fly to put the guns on the lead, at a target on the ground, or a balloon.
 */
static Vec3 G_Ai_TrimmedLead(GameAiPilot *p, const Vec3 forward, const Vec3 lead) {

  const float most = sinf(Radians(doctrine.strafeSettled));

  if (Vec3_Dot(forward, lead) > cosf(Radians(doctrine.strafeSettled))) {
    p->strafeTrim = Vec3_Fmaf(p->strafeTrim, doctrine.strafeTrim, Vec3_Subtract(lead, forward));
    if (Vec3_Length(p->strafeTrim) > most) {
      p->strafeTrim = Vec3_Scale(Vec3_Normalize(p->strafeTrim), most);
    }
  }

  return Vec3_Normalize(Vec3_Add(lead, p->strafeTrim));
}

/**
 * @return True if the bot dives on a target on the ground to strafe it: it has no bombs aboard, has begun
 * its dive, and has not yet pulled out of it.
 */
static bool G_Ai_Strafing(const GameClient *cl, const GameAiPilot *p, bool grounded) {
  return grounded && p->diving && !p->away && cl->inventory[AMMO_BOMBS] < 1;
}

/**
 * @return The course that a bot climbs away from the ground on: the one given, if the ground along it
 * rises by less than half what its aircraft climbs, and otherwise the least turn from it, to one side or
 * the other, along which it does, or else the one that the ground falls away most along, so that it turns
 * away from a hill rather than flying into it. A light aircraft of little power climbs less steeply than
 * many a hill rises.
 */
static Vec3 G_Ai_ClearCourse(const GameClient *cl, const PMoveAircraft *a, const Vec3 course, float height) {

  static const float turns[] = { 0.f, 30.f, -30.f, 60.f, -60.f, 90.f, -90.f };

  const Vec3 origin = cl->entity->s.origin;
  const float speed = Pm_ClimbSpeed(a, origin.z);
  const float rate = Pm_ClimbRate(a, origin.z, speed, 1.f, gameAircraft[cl->ps.client].power);
  const float out = doctrine.climbLookAhead * speed, up = doctrine.climbLookAhead * Maxf(rate, 0.f);

  Vec3 best = course;
  float most = -FLT_MAX;

  for (size_t i = 0; i < lengthof(turns); i++) {
    const float sine = sinf(Radians(turns[i])), cosine = cosf(Radians(turns[i]));
    const Vec3 dir = MakeVec3(cosine * course.x - sine * course.y, sine * course.x + cosine * course.y, 0.f);
    const Vec3 end = Vec3_Add(origin, MakeVec3(dir.x * out, dir.y * out, up));

    // how high above the ground it comes to the end of its climb, or less than nothing if it flies into it
    const float fraction = gi.Trace(origin, end, Box3_Zero(), cl->entity, G_AI_GROUND).fraction;
    float margin = fraction - 1.f;
    if (fraction == 1.f) {
      const Vec3 below = Vec3_Fmaf(end, -doctrine.sounding, Vec3_Up());
      margin = gi.Trace(end, below, Box3_Zero(), cl->entity, G_AI_GROUND).fraction * doctrine.sounding;

      // and over the trees along the way, which it clears as it does the ground
      for (int32_t k = 1; k <= 4; k++) {
        const Vec3 point = Vec3_Mix(origin, end, .25f * k);
        margin = Minf(margin, point.z - G_Ai_TreeTop(point));
      }
    }

    if (margin >= height + .5f * up) {
      return dir;
    }

    if (margin > most) {
      most = margin;
      best = dir;
    }
  }

  return best;
}

/**
 * @brief A bot that attacks level flies out from its target after a pass, to come round for another, and
 * also from a pass that is not to be had: a target hanging still, flown at as an aircraft is, is circled
 * for good inside a fighter's turn, the nose never on it, and zoomed at to a stall from beneath. So it runs
 * in from far enough off, no lower than a little below the target nor so high that it would have to stand
 * on its nose.
 * @return True if the bot flies out from the target.
 */
static bool G_Ai_Away(GameAiPilot *p, const GameAiAttack *attack, const Vec3 toward, const Vec3 forward) {

  const float range = Vec2_Length(Vec3_XY(toward));
  const bool high = -toward.z > attack->slope * range;

  if (p->away) {
    p->away = range < attack->away || (range < attack->awayMost && (high || toward.z > .5f * attack->height));
  } else {
    const bool missed = range < doctrine.fireRange &&
      Vec3_Dot(forward, Vec3_Normalize(toward)) < cosf(Radians(doctrine.attackCone));
    p->away = missed || (range < attack->away && (high || toward.z > attack->height));
  }

  return p->away;
}

/**
 * @return True if the bot fires: at what it aims at, within range, its guns bearing on the lead's span,
 * and no teammate in the way.
 */
static bool G_Ai_Fires(const GameClient *cl, const Vec3 forward, const Vec3 lead, float distance) {

  const float range = doctrine.fireRange * Mixf(.78f, 1.08f, G_Ai_Aggression(cl));
  const float bearing = acosf(Clampf(Vec3_Dot(forward, lead), -1.f, 1.f));

  return distance < range && bearing < atanf(4.f / Maxf(distance, 1.f)) && !G_Ai_FriendInLine(cl, forward, distance);
}

/**
 * @brief Brings a bot to a target that a machine gun nest of the enemy's reaches, or all but, from its own
 * side of the line between them, so that it runs in across that line rather than over the nest, and pulls
 * out away from it. A target that hangs above the nest's reach is clear of it.
 * @return True if the bot has yet to get to that side, and flies there.
 */
static bool G_Ai_ClearNest(const GameClient *cl, GameAiPilot *p, const Vec3 point, float runIn, float altitude,
    float climbSpeed, float rate) {

  const GameGroundGun *nest = G_Ai_Nest(cl, point, doctrine.nestClear);
  if (!nest || point.z - nest->ent->s.origin.z > nest->range) {
    return false;
  }

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 line = Vec3_Normalize(MakeVec3(nest->ent->s.origin.x - point.x, nest->ent->s.origin.y - point.y, 0.f));
  const Vec3 from = Vec3_Normalize(MakeVec3(origin.x - point.x, origin.y - point.y, 0.f));

  Vec3 side = Vec3_Cross(line, Vec3_Up());
  if (Vec3_Dot(side, from) < 0.f) {
    side = Vec3_Negate(side);
  }

  if (Vec3_Dot(from, side) >= cosf(Radians(doctrine.nestAngle))) {
    return false;
  }

  const Vec3 entry = Vec3_Fmaf(point, runIn, side);
  p->direction = G_Ai_Climb(cl, p, MakeVec3(entry.x - origin.x, entry.y - origin.y, 0.f), altitude, climbSpeed, rate);
  return true;
}

/**
 * @brief Flies a bot's attack on a target that is not an aircraft in flight, in passes, as the target's
 * kind has them flown.
 *
 * A pass at one that hangs in the air is flown level: it turns toward it, coming down to it in a shallow
 * dive from well above, and near, with it ahead, it flies its guns onto it until it breaks off close to it.
 *
 * A pass at one that stands on the ground comes to it above the deck, and down to its run's height only on
 * its run in. With bombs aboard, the bot runs over it level, at the bombing height, its course laid so that
 * its bombs will fall on it, which it reckons as they will fall, through the wind, and releases one while
 * they will. With only its guns, it throttles back and runs in low until the target, near, lies at its
 * angle of dive below it, then dives on it, shallow and slow, firing as its guns bear, until it is down
 * near the floor, or near the target, or past it, and pulls out.
 *
 * Either way it then flies out, and comes round for another pass, until the target is destroyed, or its
 * bombs and bullets are spent.
 */
static void G_Ai_Attack(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, const GameAiMark *mark, float height) {

  const GameAiAttack *attack = mark->attack;

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const Vec3 wind = G_WindAt(origin);

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  const Vec3 level = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  Vec3 track = MakeVec3(velocity.x, velocity.y, 0.f);
  track = Vec3_Normalize(Vec3_Length(track) > 1.f ? track : level);

  const Vec3 toward = Vec3_Subtract(mark->point, origin);
  const Vec3 aim = Vec3_Normalize(toward);
  const float range = Vec2_Length(Vec3_XY(toward)), distance = Vec3_Length(toward);
  const Vec3 lead = Pm_GunLead(origin, velocity, mark->point, mark->velocity);

  const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
  const float rate = Pm_ClimbRate(a, origin.z, climbSpeed, 1.f, gameAircraft[cl->ps.client].power);

  // a wingman comes in a little behind its leader, and each after the one before, and so is not on its
  // tail as it breaks
  const float stagger = p->leader ? 1.f - doctrine.stagger * G_Ai_Place(cl, p->leader) : 1.f;

  if (attack->dive) {
    const bool bombs = cl->inventory[AMMO_BOMBS] > 0;
    const float run = mark->ground + (bombs ? doctrine.bombHeight : attack->height);

    // a bomber needs more room than a strafer to come round, and to lay its course; a strafer high above the
    // target needs the room that its dive takes to come down from there
    const float away = bombs ? doctrine.bombExtend
                             : Maxf(attack->away, (origin.z - mark->ground) / tanf(Radians(attack->dive)));

    // on its way, it flies above the deck over the ground beneath it, and comes down to its run's height
    // only on its run in: the target's ground may lie far below the ground between, and a bomber that came
    // down to its run over the valley before it could not climb again over the ridge beyond
    const float approach = range < away ? run : Maxf(run, origin.z - height + doctrine.deck);

    p->throttle = stagger;

    // its pass made, it flies on, and climbs to its run's height, until it is far enough to come round
    if (p->away) {
      if (range < away) {
        p->direction = G_Ai_Climb(cl, p, track, run, climbSpeed, rate);
        return;
      }
      p->away = false;
      G_Ai_StrikeAim(cl, p);
    }

    const Vec3 across = MakeVec3(toward.x, toward.y, 0.f);

    if (bombs) {
      Vec3 course = across;

      // near, it lays its course so that its bombs fall on the target, as well as it reckons their fall: it
      // steers where they would fall onto it, ahead of it along its track, and releases one while they
      // would fall near it
      Vec3 impact;
      if (range < away && G_BombImpact(cl, &impact)) {
        Vec3 miss = Vec3_Subtract(Vec3_Add(impact, p->strikeAim), mark->point);
        miss.z = 0.f;

        const Vec3 line = Vec3_Scale(across, 1.f / Maxf(range, 1.f));
        const float along = Vec3_Dot(miss, line);
        const float aside = Vec3_Length(Vec3_Fmaf(miss, -along, line));

        if (fabsf(along) < doctrine.bombAlong && aside < doctrine.bombAcross &&
            gameAircraft[cl->ps.client].bombTime <= gameLevel.time && !p->bomb) {
          p->bomb = true;
          G_Ai_Profile_Event(cl->ps.client, "BOMB", "piece=%d along=%.1f across=%.1f height=%d", mark->piece, along, aside,
                             (int32_t) (origin.z - mark->ground));
        }

        // its bombs would fall past the target: its pass is made
        if (along > doctrine.bombAlong) {
          p->away = true;
          G_Ai_Profile_Event(cl->ps.client, "STRIKE", "event=pass piece=%d bombs=1 across=%.1f", mark->piece, aside);
        }

        course = Vec3_Fmaf(Vec3_Negate(miss), 200.f, track);
      }

      p->direction = G_Ai_Climb(cl, p, course, approach, climbSpeed, rate);
      return;
    }

    const float dive = Radians(attack->dive);
    const float runIn = attack->height / tanf(dive);

    // how steeply it may come to dive, as the height of the aim's direction: from any steeper, it pulls out
    const float steepest = -sinf(dive + Radians(15.f));

    if (!p->diving && G_Ai_ClearNest(cl, p, mark->point, runIn, run, climbSpeed, rate)) {
      return;
    }

    // with its guns alone, it comes in with its throttle back
    if (!p->diving && range < away) {
      p->throttle *= attack->throttle;
    }

    // short of its dive, it runs in at its run's height, or holds the height it has below the line of its
    // dive, until the target lies at its angle of dive below it, near its nose, and near: a dive begun with
    // its guns far off the target would be pulled out of with nothing fired, and a long one, or a steep one,
    // would carry it past the speed that its controls stand, and be pulled out of too. Once it dives, it holds
    // its dive
    if (!p->diving) {
      const float diveRange = 1.5f * runIn;

      // near, but so high above the target that its dive would be too steep, it flies out, to come in lower
      if (range < diveRange && aim.z < -sinf(dive + Radians(8.f))) {
        p->away = true;
        p->direction = G_Ai_Climb(cl, p, track, run, climbSpeed, rate);
        return;
      }

      if (range >= diveRange || origin.z - mark->ground < range * tanf(dive) ||
          Vec3_Dot(forward, aim) < cosf(Radians(attack->cone))) {
        const float altitude = range < runIn ? Minf(origin.z, run) : approach;
        p->direction = G_Ai_Climb(cl, p, across, altitude, climbSpeed, rate);
        return;
      }
    }

    p->diving = true;

    // on its dive, it aims its guns at the target; beyond their reach, it dives at the target itself, as the
    // lead of a shot that far, which allows for its bullets' drop, would fly it flatter
    p->aiming = true;
    p->direction = G_Ai_TrimmedLead(p, forward, distance < 2.f * doctrine.fireRange ? lead : aim);

    // and it pulls out near the floor, or as soon as its sink would take it there, or near the target, or
    // once the target is behind it, or if it can not dive at it but far more steeply than it means to, or
    // nears the speed that would tear its controls away
    const float floor = Maxf(1.5f * attack->floor, -velocity.z * doctrine.strafePullOut);
    const float airspeed = Vec3_Length(Vec3_Subtract(velocity, wind));
    if (height < floor || distance < attack->close || Vec3_Dot(forward, aim) < .5f ||
        aim.z < steepest || airspeed > doctrine.strafeSpeed * a->vne) {
      p->away = true;
      p->diving = p->aiming = false;
      p->direction = G_Ai_Climb(cl, p, track, run, climbSpeed, rate);
      G_Ai_Profile_Event(cl->ps.client, "STRIKE", "event=pass piece=%d bombs=0 height=%d distance=%d", mark->piece,
                         (int32_t) height, (int32_t) distance);
      return;
    }

    // and it keeps its throttle back down the dive, and closes it as it nears its never-exceed speed
    const float overspeed = Clampf01((airspeed / a->vne - doctrine.diveSpeed) / (1.f - doctrine.diveSpeed));
    p->throttle *= attack->throttle * (1.f - overspeed);

    p->fire = G_Ai_Fires(cl, forward, lead, distance);
    return;
  }

  // too near, and closing, it breaks away to its side and up, rather than colliding
  if (distance < attack->close && Vec3_Dot(Vec3_Subtract(velocity, mark->velocity), aim) > 0.f) {
    p->away = true;
    p->direction = Vec3_Normalize(Vec3_Fmaf(Vec3_Cross(aim, Vec3_Up()), .5f, Vec3_Up()));
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, G_Ai_Avoid(cl)));
    p->throttle = 1.f;
    return;
  }

  // the deck that it keeps above, which a target that hangs lower draws it below: it could never make a
  // pass at one from above it
  const float ground = height < doctrine.sounding ? origin.z - height : -FLT_MAX;
  const float deck = Minf(doctrine.deck, Maxf(mark->point.z - ground, doctrine.clearance));

  const float pursuit = height < deck ? doctrine.fireRange : doctrine.pursuitRange;
  if (G_Ai_Away(p, attack, toward, forward)) {

    // it flies out straight, wherever it is headed, climbing or descending to just above the target
    const float above = Maxf(mark->point.z + attack->height, ground + deck);
    p->direction = G_Ai_Climb(cl, p, Vec3_Length(track) > 0.f ? track : level, above, climbSpeed, rate);

  } else if (distance < pursuit && Vec3_Dot(forward, aim) > cosf(Radians(doctrine.attackCone))) {
    p->direction = G_Ai_TrimmedLead(p, forward, lead);

    const float speed = Vec3_Length(Vec3_Subtract(velocity, wind));
    const float zoom = doctrine.zoom * Clampf01((speed - climbSpeed) / doctrine.zoomSpeed);
    const float steepest = Pm_ClimbLimit(&cl->ps.pmState, wind, climbSpeed, rate) + Maxf(Pm_ClimbTrim(&cl->ps.pmState, wind, climbSpeed, &p->climb), 0.f) + zoom;
    if (p->direction.z > sinf(Minf(steepest, (float) M_PI_2))) {
      const Vec3 across = Vec3_Normalize(MakeVec3(p->direction.x, p->direction.y, 0.f));
      p->direction = Vec3_Fmaf(Vec3_Scale(across, cosf(steepest)), sinf(steepest), Vec3_Up());
    }
  } else {

    // and otherwise it turns toward it, climbing as it turns, to come in above it; below the deck, it
    // turns gently, which costs it no height
    const float lift = Clampf01((distance - 400.f) / 400.f) * Minf(doctrine.approachHeight, .15f * distance);
    const float above = Maxf(mark->point.z + lift, ground + deck);

    // a balloon that a nest reaches, it comes to clear of the nest
    if (G_Ai_ClearNest(cl, p, mark->point, doctrine.pursuitRange, above, climbSpeed, rate)) {
      return;
    }

    Vec3 course = lead;
    if (height < deck && Vec3_Length(track) > 0.f) {
      course = Pm_LimitTurn(track, Vec3_Normalize(MakeVec3(lead.x, lead.y, 0.f)), doctrine.climbingTurn);
    }

    p->direction = G_Ai_Climb(cl, p, course, above, climbSpeed, rate);
  }

  // well above it, as one that hunts it from its cruising height comes, it loses height in a shallow dive,
  // rather than glide down to it for minutes, circling overhead, its throttle back
  const bool sinking = origin.z - mark->point.z > attack->height && height > deck;
  if (sinking && p->direction.z > -attack->sink) {
    const Vec3 across = Vec3_Normalize(MakeVec3(p->direction.x, p->direction.y, 0.f));
    p->direction = Vec3_Fmaf(Vec3_Scale(across, sqrtf(1.f - attack->sink * attack->sink)), -attack->sink, Vec3_Up());
  }

  // and clear of its teammates
  const Vec3 avoid = G_Ai_Avoid(cl);
  if (Vec3_Length(avoid) > 0.f) {
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
  }

  float floor = -1.f;
  if (p->rescueUntil <= gameLevel.time && distance > doctrine.fireRange) {
    floor = height < deck ? 0.f : Clampf((ground + deck - origin.z) / Maxf(distance, 1.f), -1.f, 0.f);
  }

  const float most = G_Ai_LimitDive(a, velocity, height, floor, level, &p->direction);
  p->throttle = (sinking ? Minf(most, attack->throttle) : most) * stagger;

  p->fire = G_Ai_Fires(cl, forward, lead, distance);
}

/**
 * @return The section of the airship's hull that the bot aims at: the hottest that does not yet burn, which a burst
 * has heated and its own may set alight, or else the one that it picked for this pass.
 */
static int32_t G_Ai_Section(const GameAiPilot *p, const GameClient *ship) {

  const GameAirshipHull *hull = &gameAircraft[ship->ps.client].hull;

  int32_t section = p->section;
  float heat = 0.f;

  for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {
    if (hull->burnt[i] <= 0.f && hull->heat[i] > heat) {
      heat = hull->heat[i];
      section = i;
    }
  }

  return section;
}

/**
 * @brief Flies a bot's attack on an enemy airship, in passes from its beam, a little ahead of it and below, where none
 * of its gunners bear: it comes to a point out there, turns in onto the section it aims at, firing as its guns bear, and
 * breaks away under the hull as it comes near, to fly out and come in again.
 */
static void G_Ai_AttackAirship(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, const GameClient *ship) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const Vec3 wind = G_WindAt(origin);
  const Vec3 forward = G_Ai_Forward(cl);
  const Vec3 axis = G_Ai_Forward(ship);

  const PMoveAircraft *hull = G_Ai_Aircraft(ship);
  const float radius = G_Ai_HullRadius(hull);

  // the underside of the section it aims at, the hull's sections counted from its nose
  const Box3 gas = Pm_AirshipGas(hull);
  const float length = gas.maxs.x - gas.mins.x;
  const float along = gas.maxs.x - (G_Ai_Section(p, ship) + .5f) * length / G_AIRSHIP_SECTIONS;
  const Vec3 point = Vec3_Fmaf(Vec3_Fmaf(ship->entity->s.origin, along, axis), -.5f * radius, Vec3_Up());

  const Vec3 toward = Vec3_Subtract(point, origin);
  const float distance = Vec3_Length(toward);
  const Vec3 aim = Vec3_Normalize(toward);
  const Vec3 lead = Pm_GunLead(origin, velocity, point, ship->ps.pmState.velocity);

  // out on whichever beam the bot is on
  Vec3 beam = Vec3_Normalize(Vec3_Cross(axis, Vec3_Up()));
  if (Vec3_Dot(toward, beam) > 0.f) {
    beam = Vec3_Negate(beam);
  }
  beam = Vec3_Normalize(Vec3_Fmaf(beam, doctrine.airshipLead, axis));

  const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
  const float rate = Pm_ClimbRate(a, origin.z, climbSpeed, 1.f, gameAircraft[cl->ps.client].power);

  p->throttle = 1.f;
  p->aiming = false;

  // too near the hull, and closing on it, its pass is made
  const Vec3 off = Vec3_Subtract(origin, G_Ai_Hull(ship, origin));
  if (Vec3_Length(off) < radius + doctrine.airshipClear &&
      Vec3_Dot(Vec3_Subtract(velocity, ship->ps.pmState.velocity), off) < 0.f) {
    p->away = true;
  }

  if (p->away) {
    if (Vec2_Distance(Vec3_XY(origin), Vec3_XY(point)) < .8f * doctrine.airshipOut) {
      const Vec3 exit = Vec3_Fmaf(Vec3_Fmaf(point, doctrine.airshipOut, beam), -doctrine.airshipUnder, Vec3_Up());
      const Vec3 course = MakeVec3(exit.x - origin.x, exit.y - origin.y, 0.f);
      p->direction = G_Ai_Climb(cl, p, course, exit.z, climbSpeed, rate);

      // and down and away from the hull while it is near
      if (Vec3_Length(off) < 2.f * (radius + doctrine.airshipClear)) {
        p->direction = Vec3_Normalize(Vec3_Add(p->direction, Vec3_Normalize(Vec3_Fmaf(off, -radius, Vec3_Up()))));
      }
      return;
    }

    p->away = false;
    p->section = RandomRangei(1, G_AIRSHIP_SECTIONS - 1);
  }

  // far below it, the bot climbs in a wide circle that goes along with the ship: turning tightly about the point that
  // its pass begins at, or nosing up at the ship, it would gain little height, and the ship climbs as it bombs
  if (point.z - origin.z > 2.f * doctrine.airshipUnder) {
    const Vec3 radial = MakeVec3(origin.x - point.x, origin.y - point.y, 0.f);
    const float out = Vec3_Length(radial);
    const Vec3 outward = out > FLT_EPSILON ? Vec3_Scale(radial, 1.f / out) : beam;
    const float error = Clampf((doctrine.airshipOut - out) / doctrine.airshipOut, -1.f, 1.f);
    const Vec3 course = Vec3_Fmaf(MakeVec3(-outward.y, outward.x, 0.f), 2.f * error, outward);
    p->direction = G_Ai_Climb(cl, p, Vec3_Scale(course, doctrine.airshipOut), point.z - doctrine.airshipUnder,
                              climbSpeed, rate);
    return;
  }

  if (distance < doctrine.pursuitRange && Vec3_Dot(forward, aim) > cosf(Radians(doctrine.attackCone))) {
    p->aiming = true;
    p->direction = G_Ai_TrimmedLead(p, forward, lead);

    const float speed = Vec3_Length(Vec3_Subtract(velocity, wind));
    const float zoom = doctrine.zoom * Clampf01((speed - climbSpeed) / doctrine.zoomSpeed);
    const float steepest = Pm_ClimbLimit(&cl->ps.pmState, wind, climbSpeed, rate) +
      Maxf(Pm_ClimbTrim(&cl->ps.pmState, wind, climbSpeed, &p->climb), 0.f) + zoom;

    if (p->direction.z > sinf(Minf(steepest, (float) M_PI_2))) {
      const Vec3 across = Vec3_Normalize(MakeVec3(p->direction.x, p->direction.y, 0.f));
      p->direction = Vec3_Fmaf(Vec3_Scale(across, cosf(steepest)), sinf(steepest), Vec3_Up());
    }

    // its hull is a far larger mark than a fighter: it fires while its guns bear on the section
    const float bearing = acosf(Clampf(Vec3_Dot(forward, lead), -1.f, 1.f));
    p->fire = distance < doctrine.fireRange && bearing < atanf(.5f * radius / Maxf(distance, 1.f)) &&
      !G_Ai_FriendInLine(cl, forward, distance);
    return;
  }

  // not yet in place, it comes to the point that its pass begins at, or, nearer than that, turns in on the hull
  const Vec3 run = Vec3_Fmaf(Vec3_Fmaf(point, doctrine.airshipRunIn, beam), -doctrine.airshipUnder, Vec3_Up());
  const Vec3 goal = Vec2_Distance(Vec3_XY(origin), Vec3_XY(point)) > doctrine.airshipRunIn ? run : point;

  p->direction = G_Ai_Climb(cl, p, MakeVec3(goal.x - origin.x, goal.y - origin.y, 0.f), run.z, climbSpeed, rate);

  const Vec3 avoid = G_Ai_Avoid(cl);
  if (Vec3_Length(avoid) > 0.f) {
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
  }
}

/**
 * @return True if the bot's pilot is wounded badly enough to give up its work and go home.
 */
static bool G_Ai_PilotIsWounded(const GameClient *cl) {
  return cl->entity->health < doctrine.woundedHealth * cl->entity->maxHealth;
}

/**
 * @return True if the bot's aircraft is damaged badly enough to give up its work and go home: its engine,
 * its airframe or a control surface. Whether it burns is another matter, for a dive may put that out.
 */
static bool G_Ai_AircraftIsDamaged(const GameClient *cl) {

  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  return s->engine < doctrine.damagedCondition || s->airframe < doctrine.damagedCondition ||
    s->elevator < doctrine.damagedCondition || s->ailerons < doctrine.damagedCondition ||
    s->rudder < doctrine.damagedCondition;
}

/**
 * @return True if the bot's fuel will see it back to where its flight began, and little longer: what its tank
 * holds, at full power, as against its way there at a cruising speed, with some minutes to land.
 */
static bool G_Ai_IsLowOnFuel(const GameClient *cl, const GameAiPilot *p) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  // what it burns, in the tank's decilitres a second
  const float burn = 10.f * a->powerplant->fuelBurn * a->power / 3600.f;
  const float way = Vec2_Distance(Vec3_XY(cl->entity->s.origin), Vec3_XY(p->origin)) / (.6f * a->maxSpeed);

  return cl->inventory[AMMO_FUEL] < burn * (way + doctrine.fuelReserve);
}

/**
 * @return The enemy fighter that threatens the bot, which an observer evades, or NULL: the nearest enemy
 * aircraft with guns of its own that it sees, within the evade range.
 */
static const GameClient *G_Ai_Threat(const GameClient *cl) {

  const GameClient *threat = NULL;
  float nearest = doctrine.evadeRange;

  G_ForEachClient(other, {
    if (other == cl || G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other) || G_Ai_Aircraft(other)->numGuns == 0) {
      continue;
    }

    const float distance = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
    if (distance < nearest && G_Ai_Sees(cl, other)) {
      nearest = distance;
      threat = other;
    }
  });

  return threat;
}

/**
 * @brief The sites of the enemy's that an observer spots, by their kind, each kind's numbers following the
 * one before's: its field guns and howitzers, the winches of its balloons, which stand behind its lines,
 * and its fields.
 */
#define G_AI_SITE_BALLOON G_MAX_GROUND_GUNS
#define G_AI_SITE_AERODROME (G_AI_SITE_BALLOON + G_MAX_BALLOONS)
#define G_AI_SITES (G_AI_SITE_AERODROME + MAX_AERODROMES)

/**
 * @return True if the site is the enemy's, and stands, with its point on the ground in `point`.
 */
static bool G_Ai_Site(const GameClient *cl, int32_t site, Vec3 *point) {

  const GameTeam *team = NULL;

  if (site < G_AI_SITE_BALLOON) {
    const GameGroundGun *a = site < gameNumGroundGuns ? &gameGroundGuns[site] : NULL;
    if (!a || !G_GroundGun_IsStanding(a) || a->piece->role != ARTILLERY_FIELD) {
      return false;
    }
    team = a->team;
    *point = a->ent->s.origin;
  } else if (site < G_AI_SITE_AERODROME) {
    const GameBalloon *b = &gameBalloons[site - G_AI_SITE_BALLOON];
    if (!G_Balloon_IsInUse(b)) {
      return false;
    }
    team = b->team;
    *point = b->ground;
  } else {
    const int32_t i = site - G_AI_SITE_AERODROME;
    const GameAerodrome *a = i < gameNumAerodromes ? &gameAerodromes[i] : NULL;
    if (!a || a->air || !a->entity || !a->entity->inUse) {
      return false;
    }
    team = a->team;
    *point = Box3_Center(a->entity->absBounds);
  }

  return team && team != cl->persistent.team;
}

/**
 * @return The site of the enemy's that the observer spots, or -1, and its point in `point`: the one that it
 * spots while it stands, or else one of them at random, for each sortie to see another part of the
 * enemy's lines, wherever it is, as the chart shows it, as a bomber goes for the guns that it bombs. Its
 * guns, which it spots for its own, it goes for first, where the level has them.
 */
static int32_t G_Ai_SpotSite(const GameClient *cl, const GameAiPilot *p, Vec3 *point) {

  if (p->spot && G_Ai_Site(cl, p->spot - 1, point)) {
    return p->spot - 1;
  }

  const int32_t passes[][2] = { { 0, G_AI_SITE_BALLOON }, { G_AI_SITE_BALLOON, G_AI_SITES } };

  for (size_t j = 0; j < lengthof(passes); j++) {

    int32_t count = 0;
    for (int32_t i = passes[j][0]; i < passes[j][1]; i++) {
      count += G_Ai_Site(cl, i, point);
    }

    if (!count) {
      continue;
    }

    int32_t pick = (int32_t) RandomRangeu(0, (uint32_t) count);
    for (int32_t i = passes[j][0]; i < passes[j][1]; i++) {
      if (G_Ai_Site(cl, i, point) && pick-- == 0) {
        return i;
      }
    }
  }

  return -1;
}

/**
 * @brief Flies a bot that fights nothing on its course, at the altitude, clear of the aircraft about it; or, if
 * an enemy fighter threatens it, away from that and toward home, diving for the speed, though no lower than the
 * deck: the fighter is faster, but the nearer home, the nearer the bot's own guns and fighters, and the further
 * the fighter's.
 */
static void G_Ai_FlyClear(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, Vec3 course, float altitude,
                          float ground, const Vec3 home, const GameClient *threat) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const Vec3 track = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));

  float turn = doctrine.patrolTurn;

  if (threat) {
    const Vec3 enemy = threat->entity->s.origin;
    const Vec3 away = Vec3_Normalize(MakeVec3(origin.x - enemy.x, origin.y - enemy.y, 0.f));

    course = Vec3_Add(away, Vec3_Normalize(MakeVec3(home.x - origin.x, home.y - origin.y, 0.f)));
    course = Vec3_Length(course) > .1f ? Vec3_Normalize(course) : away;

    altitude = Maxf(ground + doctrine.deck, origin.z - doctrine.deck);
    turn = doctrine.evadeTurn;

    if (p->evadeUntil < gameLevel.time) {
      G_Ai_Profile_Event(cl->ps.client, "EVADE", "event=begin other=%d range=%d", threat->ps.client,
                         (int32_t) Vec3_Distance(origin, enemy));
    }
    p->evadeUntil = gameLevel.time + (uint32_t) doctrine.evadeMillis;
  }

  if (Vec3_Length(track) > 0.f) {
    course = Pm_LimitTurn(track, course, turn);
  }

  const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
  const float rate = Pm_ClimbRate(a, origin.z, climbSpeed, doctrine.climbThrottle, gameAircraft[cl->ps.client].power);

  p->direction = G_Ai_Climb(cl, p, course, altitude, climbSpeed, rate);

  const Vec3 avoid = G_Ai_Avoid(cl);
  if (Vec3_Length(avoid) > 0.f) {
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
  }

  const bool climbing = origin.z < altitude - doctrine.cruiseBand;
  p->throttle = threat || climbing ? doctrine.climbThrottle : G_Ai_CruiseThrottle(cl, p, a, doctrine.cruiseThrottle, true);
}

/**
 * @brief Flies an observer's sortie, as a bomber flies its strike: it flies to a site of the enemy's, a
 * battery, a balloon's winch or a field, wherever it is, climbing to its spotting height above it, and
 * circles over it a while, spotting for its own guns, or seeing what the enemy has there; then it takes what
 * it has seen home, to where its flight began, and goes out again to another; one that it can not reach in
 * twenty minutes, it gives up, and goes home. An enemy fighter that it sees near it, it turns away from
 * for home (`G_Ai_FlyClear`).
 * @return True if the bot observes, and has its direction and throttle; false with no site to spot, when
 * it patrols as any bot does.
 */
static bool G_Ai_Observe(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float ground, float cruise) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const Vec3 track = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));

  Vec3 goal = p->origin;
  float altitude = cruise;
  bool circling = false;

  if (p->homeward) {
    circling = Vec2_Distance(Vec3_XY(origin), Vec3_XY(goal)) < doctrine.homeRange;
    if (circling) {
      G_Ai_Profile_Event(cl->ps.client, "RECON", "event=home site=%d", p->spot - 1);
      p->homeward = false;
      p->spot = 0;
    }
  }

  if (!p->homeward) {
    const int32_t site = G_Ai_SpotSite(cl, p, &goal);
    if (site < 0) {
      p->spot = 0;
      return false;
    }

    if (p->spot != site + 1) {
      p->spot = site + 1;
      p->spotUntil = 0;
      p->sortieUntil = gameLevel.time + doctrine.sortieMillis;
      G_Ai_Profile_Event(cl->ps.client, "RECON", "event=begin site=%d distance=%d", site, (int32_t) Vec3_Distance(origin, goal));
    }

    altitude = Maxf(ground + doctrine.deck, goal.z + doctrine.spotHeight);

    circling = Vec2_Distance(Vec3_XY(origin), Vec3_XY(goal)) < doctrine.spotRange;
    if (circling && !p->spotUntil) {
      p->spotUntil = gameLevel.time + doctrine.spotMillis;
      G_Ai_Profile_Event(cl->ps.client, "RECON", "event=spotting site=%d height=%d", site, (int32_t) (origin.z - goal.z));
    } else if (p->spotUntil && gameLevel.time >= p->spotUntil) {
      G_Ai_Profile_Event(cl->ps.client, "RECON", "event=spotted site=%d", site);
      p->homeward = true;
      p->spotUntil = 0;
    } else if (!p->spotUntil && gameLevel.time >= p->sortieUntil) {
      G_Ai_Profile_Event(cl->ps.client, "RECON", "event=abandon site=%d", site);
      p->homeward = true;
    }

    // its work done, it turns for home at once
    if (p->homeward) {
      goal = p->origin;
      altitude = cruise;
      circling = false;
    }
  }

  // toward its goal, or round it, at the range, as it spots, or waits at home
  Vec3 course = MakeVec3(goal.x - origin.x, goal.y - origin.y, 0.f);
  const float range = Vec3_Length(course);
  course = range > 1.f ? Vec3_Scale(course, 1.f / range) : track;

  if (circling) {
    const float radius = p->homeward ? doctrine.homeRange : doctrine.spotRange;
    course = Vec3_Normalize(Vec3_Fmaf(Vec3_Cross(Vec3_Up(), course), (range - .7f * radius) / radius, course));
  }

  G_Ai_FlyClear(cl, p, a, course, altitude, ground, p->origin, G_Ai_Threat(cl));
  return true;
}

/**
 * @brief Breaks a crew on a route away from an attacker, which it has no guns to fight: an armed enemy near it
 * that it sees, and whose nose is on it. It flies its route again a few seconds after.
 * @return True if the pilot breaks away, and has its direction and throttle.
 */
static bool G_Ai_Evade(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float ground) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;

  const GameClient *threat = G_Ai_Threat(cl);
  if (threat) {
    const Vec3 toward = Vec3_Normalize(Vec3_Subtract(origin, threat->entity->s.origin));
    if (Vec3_Dot(G_Ai_Forward(threat), toward) <= .5f) {
      threat = NULL;
    }
  }

  if (!threat && p->evadeUntil < gameLevel.time) {
    return false;
  }

  G_Ai_FlyClear(cl, p, a, Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f)),
                Maxf(ground + doctrine.deck, origin.z - doctrine.deck), ground, p->origin, threat);
  p->fire = false;
  return true;
}

/**
 * @see g_aces.h
 */
bool G_Ai_UpdateEvade(const GameClient *cl, GameAiPilot *p, float ground) {

  const GameInfoFlight *flight = G_Flight(cl);
  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  // a bomber with its bombs aboard holds its course, which its gunners defend
  if (!flight || flight->free || p->target || a->numGuns > 0 || cl->inventory[AMMO_BOMBS] > 0) {
    return false;
  }

  return G_Ai_Evade(cl, p, a, ground);
}

static bool G_Ai_HomeField(const GameClient *cl, GameAiPilot *p);

/**
 * @return The rate, in metres per second, at which the bot's aircraft sinks near the ground, `height` beneath it,
 * at full throttle and the best that its engine has left, or 0 if that holds it up.
 */
static float G_Ai_SinkRate(const GameClient *cl, const PMoveAircraft *a, float height) {

  if (a->airship) {
    return 0.f;
  }

  const float altitude = cl->entity->s.origin.z - height;
  return Maxf(0.f, -Pm_ClimbRate(a, altitude, Pm_ClimbSpeed(a, altitude), 1.f, gameAircraft[cl->ps.client].engine));
}

/**
 * @return True if the bot has nothing left to fight with: the guns of its pilot are out of rounds, whatever its
 * gunners have, and it has no work left without them. A flight with a route finishes its bombing and its
 * observing first, and takes home what it has seen; any other bot first drops its bombs on a gun of the
 * enemy's. One with no gun for its pilot is not: its work is not its pilot's to shoot.
 */
static bool G_Ai_IsSpent(const GameClient *cl) {

  if (G_Ai_Aircraft(cl)->numGuns == 0 || G_Ai_HasRounds(cl)) {
    return false;
  }

  const GameInfoFlight *flight = G_Flight(cl);
  if (!flight || flight->free) {
    return !G_Ai_IsBomber(cl);
  }

  // a route with no waypoint left takes it home as it is, and what it has seen counts only once it is there
  if (flight->waypoint < 0 || flight->spotted > 0) {
    return false;
  }

  const int32_t work = G_WAYPOINT_SPOT | (cl->inventory[AMMO_BOMBS] > 0 ? G_WAYPOINT_BOMB : 0);
  for (int32_t i = flight->waypoint, n = 0; i >= 0 && n < gameScenario.numWaypoints; i = gameScenario.waypoints[i].next, n++) {
    if (gameScenario.waypoints[i].flags & work) {
      return false;
    }
  }

  return true;
}

/**
 * @brief Turns a bot for home whose pilot is wounded, or whose aircraft is damaged, low on fuel, too weak to
 * hold itself up, or with nothing left to fight with. It turns for its team's field, to land there, or, with
 * none, for where its flight began, and G_Ai_Decide then has it give up its flight and its work. This is decided
 * apart from the flying there, which keeping clear of the ground and of the map's edge comes before: a crippled
 * aircraft that cannot climb clear of either would otherwise never turn for home, and go on taking targets.
 */
static void G_Ai_TurnHome(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float height) {

  if (p->landing) {
    return;
  }

  // a trial of take-offs and landings sends it home after its sortie, whatever it is about
  const float sortie = g_aiSortie->value * (.5f + .1f * (cl->ps.client % 8)) * 1000.f;
  const bool sorties = sortie > 0.f && !a->airship && p->lifted && gameLevel.time - p->liftedTime > (uint32_t) sortie;

  const char *reason = G_Ai_PilotIsWounded(cl) ? "wounded" : G_Ai_AircraftIsDamaged(cl) ? "damaged" :
                       G_Ai_IsLowOnFuel(cl, p) ? "fuel" : G_Ai_SinkRate(cl, a, height) ? "sinking" :
                       G_Ai_IsSpent(cl) ? "empty" : sorties ? "sortie" : NULL;
  if (!reason) {
    return;
  }

  p->departed = true;
  p->landing = G_Ai_HomeField(cl, p) ? G_AI_LANDING_JOIN : G_AI_LANDING_CIRCLE;
  G_Ai_Profile_Event(cl->ps.client, "HOME", "event=begin health=%d fuel=%d reason=%s", (int32_t) cl->entity->health,
                     cl->inventory[AMMO_FUEL], reason);
}

/**
 * @see g_aces.h
 */
bool G_Ai_LandHome(const GameClient *cl) {

  GameAiPilot *p = &gamePilots[cl->ps.client];

  if (!p->landing) {
    if (!G_Ai_HomeField(cl, p)) {
      return false;
    }

    p->departed = true;
    p->landing = G_AI_LANDING_JOIN;
    p->leader = NULL;
    G_Ai_Profile_Event(cl->ps.client, "HOME", "event=flight");
  }

  return p->landing != G_AI_LANDING_CIRCLE;
}

/**
 * @return The slope of an aircraft's final at the altitude, as its tangent: the doctrine's, or no steeper than it
 * glides at the speed of its approach with its throttle closed, since on a steeper one it only gains speed, and
 * floats far past its aim point. Few aeroplanes are so clean.
 */
static float G_Ai_Glide(const PMoveAircraft *a, float altitude) {

  if (a->airship) {
    return doctrine.glide;
  }

  const float speed = doctrine.approachSpeed * a->stallSpeed;

  return Minf(doctrine.glide, -Pm_ClimbRate(a, altitude, speed, 0.f, 1.f) / speed);
}

/**
 * @brief Flies a bot home that has turned for it, which does not seek a fight on the way: to its team's field,
 * to land there, or to where its flight began, over which it circles. It may still defend itself: an enemy
 * that its nose happens to bear on within range, it fires on as it passes. A burning aircraft is not its concern:
 * that dives to put out the fire.
 * @return True if the pilot flies home, and has its direction and throttle.
 */
static bool G_Ai_FlyHome(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float ground, float cruise) {

  if (!p->landing) {
    return false;
  }

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const Vec3 forward = G_Ai_Forward(cl);
  const Vec3 track = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));

  // home is its field's approach, if it lands there, and where its flight began, over which it circles, if not
  Vec3 home = p->origin;
  float altitude = cruise;
  if (p->landing == G_AI_LANDING_JOIN) {
    home = Vec3_Fmaf(p->touchdown, -p->finalRange, p->approach);

    // it comes down toward its approach from afar, by a shallow slope, and so is not high when it gets there,
    // and comes down below the deck as it nears it: held at the deck, it circled there, too high to turn onto
    // its final
    const float distance = Vec2_Distance(Vec3_XY(origin), Vec3_XY(home));
    const float slope = p->touchdown.z + p->finalRange * G_Ai_Glide(a, p->touchdown.z) +
      .06f * Maxf(distance - 500.f, 0.f);
    const float floor = ground + Clampf(.1f * distance, doctrine.clearance, doctrine.deck);
    altitude = Minf(cruise, Maxf(slope, floor));
  }

  Vec3 course = MakeVec3(home.x - origin.x, home.y - origin.y, 0.f);
  const float range = Vec3_Length(course);
  course = range > 1.f ? Vec3_Scale(course, 1.f / range) : track;

  // squared to its runway's line, within reach of its approach, it turns onto its final; but one so clean that it
  // glides flatter than its final waits until it is slow, as it can not lose speed on it, and floated far past its
  // aim point. The others lose it there, and some of them, held to the same, circled for good
  const float airspeed = Vec3_Length(Vec3_Subtract(velocity, G_WindAt(origin)));
  if (p->landing == G_AI_LANDING_JOIN) {
    const Vec3 rel = MakeVec3(origin.x - p->touchdown.x, origin.y - p->touchdown.y, 0.f);
    const float along = Vec3_Dot(rel, p->approach), across = Vec3_Dot(rel, Vec3_Cross(p->approach, Vec3_Up()));
    const bool low = origin.z - p->touchdown.z < -along * PM_CLIMB_DESCENT + 2.f * doctrine.flareHeight;
    const bool slow = airspeed < doctrine.finalSpeed * a->stallSpeed ||
      G_Ai_Glide(a, p->touchdown.z) == doctrine.glide;
    if (low && slow && (range < 500.f || (along < -800.f && along > -2.f * doctrine.finalRange && fabsf(across) < 300.f))) {
      p->landing = G_AI_LANDING_FINAL;
      G_Ai_Profile_Event(cl->ps.client, "LAND", "event=final across=%d along=%d height=%d pos=%d,%d,%d aim=%d,%d,%d", (int32_t) across, (int32_t) along, (int32_t) (origin.z - p->touchdown.z),
                         (int32_t) origin.x, (int32_t) origin.y, (int32_t) origin.z, (int32_t) p->touchdown.x, (int32_t) p->touchdown.y, (int32_t) p->touchdown.z);
    }
  } else if (range < doctrine.homeRange) {
    course = Vec3_Normalize(Vec3_Fmaf(Vec3_Cross(Vec3_Up(), course), (range - .7f * doctrine.homeRange) / doctrine.homeRange, course));
  }

  const GameClient *threat = G_Ai_Threat(cl);
  G_Ai_FlyClear(cl, p, a, course, altitude, ground, home, threat);

  if (p->landing == G_AI_LANDING_JOIN && !threat) {
    p->throttle = Mixf(p->throttle, doctrine.descentThrottle, Clampf01((origin.z - altitude) / doctrine.cruiseBand));

    // and it loses its speed level, before its final: gliding down it, throttle closed, it barely slowed, and
    // came over its aim point so fast that it floated far past it, and ran off the end of its field
    if (range < doctrine.finalRange && origin.z > altitude - .5f * doctrine.cruiseBand) {
      p->throttle = Minf(p->throttle, Clampf(.45f + .08f * (doctrine.joinSpeed * a->stallSpeed - airspeed), 0.f, 1.f));
    }
  }

  // and it defends itself, firing on an enemy that its nose happens to bear on
  p->fire = false;
  if (p->target) {
    const float distance = Vec3_Distance(origin, p->target->s.origin);
    const Vec3 toward = Vec3_Normalize(Vec3_Subtract(p->target->s.origin, origin));
    p->fire = distance < doctrine.fireRange && Vec3_Dot(forward, toward) > cosf(atanf(4.f / Maxf(distance, 1.f))) &&
      !G_Ai_FriendInLine(cl, forward, distance);
  }

  return true;
}

/**
 * @return The part of a run from the start along the heading, of the length, that is clear: nothing stands in
 * the way of the bot's middle, or of either wingtip.
 */
static float G_Ai_ClearRun(const GameClient *cl, const PMoveAircraft *a, const Vec3 start, const Vec3 heading, float length) {

  const Vec3 across = Vec3_Cross(heading, Vec3_Up());
  const float half = .5f * Pm_Wingspan(a);
  float clear = 1.f;

  for (int32_t i = -1; i <= 1; i++) {
    const Vec3 from = Vec3_Fmaf(start, i * half, across);
    const Vec3 to = Vec3_Fmaf(from, length, heading);
    clear = Minf(clear, gi.Trace(from, to, Box3_Zero(), cl->entity, G_AI_GROUND).fraction);
  }

  return clear;
}

/**
 * @return How far short of the aim point, in metres, a bot starts a final that it can get down to and fly clear
 * of the ground, heading that way; or 0 if there is none. It starts one further out where the ground stands too
 * high: the bot keeps its clearance above the ground until its final, which can only come down so steeply.
 */
static float G_Ai_FinalRange(const GameClient *cl, const PMoveAircraft *a, const Vec3 aim, const Vec3 approach) {

  static const float shares[] = { 1.f, 4.f / 3.f, 5.f / 3.f };

  const Box3 inside = G_Ai_Inside();
  const float glide = G_Ai_Glide(a, aim.z);

  // the glide is looked over down to twice the flare's height: lower than that, ground that stands a little
  // above the aim point, as on a sloping field, is met by the flare, which goes by the height above it
  const Vec3 end = Vec3_Fmaf(Vec3_Fmaf(aim, -2.f * doctrine.flareHeight / glide, approach), 2.f * doctrine.flareHeight, Vec3_Up());

  for (size_t i = 0; i < lengthof(shares); i++) {
    const float range = shares[i] * doctrine.finalRange;
    Vec3 start = Vec3_Fmaf(aim, -range, approach);

    // a final that starts off the map is never flown: the bot turns back from the edge first
    start.z = inside.mins.z;
    if (!Box3_ContainsPoint(inside, start)) {
      continue;
    }

    const Vec3 above = MakeVec3(start.x, start.y, aim.z + doctrine.sounding);
    const Vec3 below = MakeVec3(start.x, start.y, aim.z - doctrine.sounding);
    const float ground = gi.Trace(above, below, Box3_Zero(), cl->entity, G_AI_GROUND).end.z;
    if (ground + doctrine.clearance > aim.z + range * PM_CLIMB_DESCENT) {
      continue;
    }

    start.z = aim.z + range * glide;
    const Vec3 down = Vec3_Subtract(end, start);
    if (G_Ai_ClearRun(cl, a, start, Vec3_Normalize(down), Vec3_Length(down)) == 1.f) {
      return range;
    }
  }

  return 0.f;
}

/**
 * @brief Lays a bot's landing at the field. Its runway is the longer way across it, laid into the wind, or, in
 * none, the way that the pilot comes to it, unless the other way has more room, or only the other has a final
 * clear of the ground and as much room; and it touches down well in along it, to have the field's length to
 * stop in.
 * @param range Set to how far short of the aim point its final starts, or to 0 if neither way has a clear one.
 * @return True if there is ground to aim for, and the aim point and heading of its approach are set.
 */
static bool G_Ai_LayLanding(const GameClient *cl, const PMoveAircraft *a, const GameAerodrome *field, Vec3 *aim,
                            Vec3 *approach, float *range) {

  const Vec3 origin = cl->entity->s.origin;
  const Box3 bounds = field->entity->absBounds;
  const Vec3 middle = Box3_Center(bounds);
  const float dx = bounds.maxs.x - bounds.mins.x, dy = bounds.maxs.y - bounds.mins.y;

  Vec3 axis = dx >= dy ? MakeVec3(1.f, 0.f, 0.f) : MakeVec3(0.f, 1.f, 0.f);
  const float length = Maxf(dx, dy);

  const Vec3 wind = G_WindAt(middle);
  const Vec3 headwind = MakeVec3(-wind.x, -wind.y, 0.f);
  const Vec3 comes = MakeVec3(middle.x - origin.x, middle.y - origin.y, 0.f);

  if (Vec3_Length(headwind) >= 1.f ? Vec3_Dot(axis, headwind) < 0.f : Vec3_Dot(axis, comes) < 0.f) {
    axis = Vec3_Scale(axis, -1.f);
  }

  // the ground at the aim point, below the field's top
  const float back = .5f * length * doctrine.touchdownShare;
  Vec3 point = Vec3_Fmaf(middle, -back, axis);
  const Vec3 top = MakeVec3(point.x, point.y, bounds.maxs.z + 100.f);
  const Vec3 bottom = MakeVec3(point.x, point.y, bounds.mins.z - 3000.f);
  const CollisionTrace trace = gi.Trace(top, bottom, Box3_Zero(), cl->entity, G_AI_GROUND);
  if (trace.fraction >= 1.f) {
    return false;
  }

  // its final starts well out from the field, and a field near the map's edge may have no room for one from that
  // end: a bot made for a start beyond the edge turned back from it for ever, so it lands the other way. And it
  // rolls out toward the far end, where the field's hangars may stand: it lands the way with the longer clear run
  const Box3 inside = G_Ai_Inside();
  const float out = doctrine.finalRange + back;
  Vec3 start = Vec3_Fmaf(middle, -out, axis), other = Vec3_Fmaf(middle, out, axis);
  start.z = other.z = inside.mins.z;
  const bool onMap = Box3_ContainsPoint(inside, start), otherOnMap = Box3_ContainsPoint(inside, other);

  const float run = back + .5f * length, height = trace.end.z + 2.f;
  const Vec3 from = MakeVec3(point.x, point.y, height);
  const Vec3 opposite = Vec3_Fmaf(MakeVec3(middle.x, middle.y, height), back, axis);

  // the room to roll out this way, and the other
  float room = G_Ai_ClearRun(cl, a, from, axis, run);
  float otherRoom = G_Ai_ClearRun(cl, a, opposite, Vec3_Scale(axis, -1.f), run);

  if (onMap != otherOnMap ? otherOnMap : otherRoom > room) {
    axis = Vec3_Scale(axis, -1.f);
    point = Vec3_Fmaf(middle, -back, axis);

    const float swap = room;
    room = otherRoom;
    otherRoom = swap;
  }
  point.z = trace.end.z;

  // it turns about for a clear final only where it has as much room to roll out that way: a final over a hill is
  // flown over more often than a roll into a house is lived through
  *range = G_Ai_FinalRange(cl, a, point, axis);
  if (*range == 0.f && otherRoom >= room) {
    Vec3 reverse = Vec3_Fmaf(middle, back, axis);
    reverse.z = trace.end.z;

    *range = G_Ai_FinalRange(cl, a, reverse, Vec3_Scale(axis, -1.f));
    if (*range > 0.f) {
      point = reverse;
      axis = Vec3_Scale(axis, -1.f);
    }
  }

  *aim = point;
  *approach = axis;
  return true;
}

/**
 * @brief Finds the field that a bot flying home lands at: the nearest open field of its team's, or of no
 * team's, that is on the ground and has a final clear of it, or, where none has, the nearest.
 * @return True if there is such a field, and the pilot has its aim point, heading and the start of its final.
 */
static bool G_Ai_HomeField(const GameClient *cl, GameAiPilot *p) {

  const Vec3 origin = cl->entity->s.origin;
  const PMoveAircraft *a = G_Ai_Aircraft(cl);
  float nearest = FLT_MAX;
  bool clear = false;

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    const GameAerodrome *aerodrome = &gameAerodromes[i];

    if (aerodrome->air || !aerodrome->entity || !aerodrome->entity->inUse || G_Aerodrome_IsClosed(aerodrome)) {
      continue;
    }
    if (gameLevel.teams && aerodrome->team && aerodrome->team != cl->persistent.team) {
      continue;
    }

    const float distance = Vec2_Distance(Vec3_XY(origin), Vec3_XY(Box3_Center(aerodrome->entity->absBounds)));
    if (clear && distance >= nearest) {
      continue;
    }

    Vec3 aim, approach;
    float range;
    if (!G_Ai_LayLanding(cl, a, aerodrome, &aim, &approach, &range)) {
      continue;
    }
    if (range == 0.f && (clear || distance >= nearest)) {
      continue;
    }

    clear = range > 0.f;
    nearest = distance;
    p->touchdown = aim;
    p->approach = approach;
    p->finalRange = clear ? range : doctrine.finalRange;
  }

  return nearest < FLT_MAX;
}

/**
 * @brief A bot at rest on its field finishes its flight as a human pilot does, which clears its aircraft from the
 * runway, and spawns again at a field in a fresh aircraft, and flies; a crew whose flight has come home leaves
 * instead.
 */
static void G_Ai_FinishFlight(GameClient *cl, GameAiPilot *p) {

  G_FinishFlight(cl);
  if (!G_IsBetweenFlights(cl) || G_Flight_Landed(cl)) {
    return;
  }

  G_ClientRespawn(cl, false);

  *p = (GameAiPilot) { 0 };
  p->direction = G_Ai_Forward(cl);
}

/**
 * @return True if the bot's engine has stopped for good: it is dead, or its tank is dry.
 */
static bool G_Ai_IsGliding(const GameClient *cl) {
  return cl->inventory[AMMO_FUEL] < 1 || gameAircraft[cl->ps.client].engine <= 0.f;
}

/**
 * @return True if the bot has to put down short of its field: its engine has stopped for good, or is too weak to
 * hold it up, and it is not twice as high as it takes to glide there.
 */
static bool G_Ai_IsComingDown(const GameClient *cl, const GameAiPilot *p, const PMoveAircraft *a, float height) {

  if (G_Ai_IsGliding(cl)) {
    return true;
  }

  const float sink = G_Ai_SinkRate(cl, a, height);
  if (!sink) {
    return false;
  }

  const Vec3 origin = cl->entity->s.origin;
  return p->landing != G_AI_LANDING_JOIN ||
    2.f * sink * Vec2_Distance(Vec3_XY(origin), Vec3_XY(p->touchdown)) >
      (origin.z - p->touchdown.z) * Pm_ClimbSpeed(a, origin.z);
}

/**
 * @brief A bot that is down with no fuel, or with its engine dead, would sit where it stopped for good, and keep
 * its place in its team: once it has sat a while with no enemy near to finish it, it finishes its flight, as a
 * human pilot may, and takes its next aircraft. No one is credited, and no death is counted.
 * @return True if the bot gave up its aircraft.
 */
static bool G_Ai_Abandon(GameClient *cl, GameAiPilot *p) {

  // down on a wingtip or its nose, it is as much on the ground as on its wheels
  const uint32_t mishap = gameAircraft[cl->ps.client].mishapTime;
  const bool down = (cl->ps.pmState.flags & PMF_ON_GROUND) || (mishap && gameLevel.time - mishap < 500);

  bool stranded = down &&
    Vec3_Length(cl->ps.pmState.velocity) < doctrine.groundRest &&
    G_Ai_IsGliding(cl);

  if (stranded) {
    G_ForEachClient(other, {
      if (other != cl && !G_OnSameTeam(cl, other) && G_IsFlying(other) &&
          Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) < doctrine.selfDefence) {
        stranded = false;
      }
    });
  }

  if (!stranded) {
    p->strandedSince = 0;
    return false;
  }

  if (!p->strandedSince) {
    p->strandedSince = gameLevel.time;
  }

  if (gameLevel.time - p->strandedSince < (uint32_t) doctrine.strandedMillis) {
    return false;
  }

  G_Ai_Profile_Event(cl->ps.client, "ABANDON", "fuel=%d", cl->inventory[AMMO_FUEL]);
  G_Ai_FinishFlight(cl, p);
  return true;
}

/**
 * @return How far, in metres, the ground rises and falls along the run from `start` toward `heading`, and in
 * `ground` its height at the start of it; or FLT_MAX where there is none beneath it, or there is water.
 */
static float G_Ai_Roughness(const GameClient *cl, const Vec3 start, const Vec3 heading, float *ground) {

  float low = FLT_MAX, high = -FLT_MAX;
  for (float along = 0.f; along <= doctrine.forcedRun; along += 25.f) {
    const Vec3 above = Vec3_Fmaf(start, along, heading);
    const CollisionTrace tr = gi.Trace(above, Vec3_Fmaf(above, -doctrine.sounding, Vec3_Up()), Box3_Zero(), cl->entity,
                                       G_AI_GROUND);
    if (tr.fraction == 1.f || tr.startSolid || (tr.contents & CONTENTS_MASK_LIQUID)) {
      return FLT_MAX;
    }

    const float height = above.z - tr.fraction * doctrine.sounding;
    if (along == 0.f) {
      *ground = height;
    }
    low = Minf(low, height);
    high = Maxf(high, height);
  }

  return high - low;
}

/**
 * @brief Chooses where a bot that can not stay up puts its aircraft down, as a pilot chooses: on flat ground that
 * its glide, with its throttle closed, reaches, into the wind if that lies ahead of its wings, and otherwise the
 * way it flies, or a turn to either side; and on the flattest that there is, if none is flat. It glides down to it
 * as to a field.
 */
static void G_Ai_ForceLand(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float height) {

  static const float turns[] = { 0.f, 30.f, -30.f, 60.f, -60.f };

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 wind = G_WindAt(origin);

  const Vec3 forward = G_Ai_Forward(cl);
  const Vec3 nose = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));

  Vec3 ways[lengthof(turns) + 1];
  int32_t numWays = 0;

  const Vec3 upwind = MakeVec3(-wind.x, -wind.y, 0.f);
  if (Vec3_Length(upwind) > doctrine.forcedWind && Vec3_Dot(Vec3_Normalize(upwind), nose) > 0.f) {
    ways[numWays++] = Vec3_Normalize(upwind);
  }
  for (size_t i = 0; i < lengthof(turns); i++) {
    const float sine = sinf(Radians(turns[i])), cosine = cosf(Radians(turns[i]));
    ways[numWays++] = MakeVec3(cosine * nose.x - sine * nose.y, sine * nose.x + cosine * nose.y, 0.f);
  }

  // how fast it glides, and sinks as it does
  const float speed = Pm_ClimbSpeed(a, origin.z);
  const float sink = Maxf(-Pm_ClimbRate(a, origin.z - height, speed, 0.f, gameAircraft[cl->ps.client].engine), 1.f);

  float roughest = FLT_MAX;
  p->approach = nose;
  p->touchdown = Vec3_Fmaf(origin, -height, Vec3_Up());

  for (int32_t i = 0; i < numWays && roughest > doctrine.forcedRough; i++) {
    for (float share = 1.f; share >= .5f && roughest > doctrine.forcedRough; share -= .25f) {
      const float over = Maxf(speed + Vec3_Dot(wind, ways[i]), .5f * speed);
      Vec3 point = Vec3_Fmaf(origin, height * over / sink * share, ways[i]);

      float ground = 0.f;
      const float rough = G_Ai_Roughness(cl, point, ways[i], &ground);
      if (rough >= roughest) {
        continue;
      }

      // and the way down to it is clear of hills
      point.z = ground + doctrine.flareHeight;
      if (gi.Trace(origin, point, Box3_Zero(), cl->entity, G_AI_GROUND).fraction < 1.f) {
        continue;
      }

      roughest = rough;
      p->approach = ways[i];
      p->touchdown = MakeVec3(point.x, point.y, ground);
    }
  }

  p->departed = true;
  p->forced = true;
  p->landing = G_AI_LANDING_FINAL;

  G_Ai_Profile_Event(cl->ps.client, "GLIDE", "height=%d rough=%d pos=%d,%d aim=%d,%d,%d", (int32_t) height,
                     roughest < FLT_MAX ? (int32_t) roughest : -1, (int32_t) origin.x, (int32_t) origin.y,
                     (int32_t) p->touchdown.x, (int32_t) p->touchdown.y, (int32_t) p->touchdown.z);
}

/**
 * @brief Flies the pilot's final approach, flare, touchdown and roll out, once it has joined its runway's centre
 * line. It flies down the line, toward a point on it ahead, on a glide to the aim point, at a speed a margin
 * above its stall, which its throttle holds; flares over the ground, its throttle closed, to settle its wheels; and
 * rolls along the line, its throttle closed, until it stops. It comes to rest where it stands.
 * @return True if the pilot is landing, and has its direction and throttle.
 */
static bool G_Ai_Land(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float height) {

  if (p->landing < G_AI_LANDING_FINAL) {
    return false;
  }

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const Vec3 wind = G_WindAt(origin);
  const bool ground = cl->ps.pmState.flags & PMF_ON_GROUND;
  const float speed = Vec3_Length(velocity);

  p->aiming = p->fire = false;

  const Vec3 rel = MakeVec3(origin.x - p->touchdown.x, origin.y - p->touchdown.y, 0.f);
  const Vec3 right = Vec3_Cross(p->approach, Vec3_Up());
  const float along = Vec3_Dot(rel, p->approach), across = Vec3_Dot(rel, right);

  // on its wheels it rolls out along its runway, its throttle closed, until it stops
  if (ground) {
    if (p->landing == G_AI_LANDING_FINAL) {
      G_Ai_Profile_Event(cl->ps.client, "LAND", "event=touchdown speed=%d across=%d along=%d pos=%d,%d,%d aim=%d,%d,%d", (int32_t) speed, (int32_t) across, (int32_t) along,
                         (int32_t) origin.x, (int32_t) origin.y, (int32_t) origin.z, (int32_t) p->touchdown.x, (int32_t) p->touchdown.y, (int32_t) p->touchdown.z);
      p->landing = G_AI_LANDING_ROLLOUT;
      p->restSince = 0;
    }

    p->throttle = 0.f;
    p->direction = p->approach;

    if (speed < 2.f) {
      if (!p->restSince) {
        p->restSince = gameLevel.time;
      } else if (gameLevel.time - p->restSince > (uint32_t) doctrine.restMillis && p->landing != G_AI_LANDING_STOPPED) {
        p->landing = G_AI_LANDING_STOPPED;
        G_Ai_Profile_Event(cl->ps.client, "LAND", "event=stopped along=%d", (int32_t) along);

        G_Ai_FinishFlight(cl, p);
      }
    } else {
      p->restSince = 0;
    }
    return true;
  }

  // a bounce, or a go-around that the roll out was cut short by, is flown on its final again
  if (p->landing >= G_AI_LANDING_ROLLOUT) {
    p->landing = G_AI_LANDING_FINAL;
  }

  // past its aim point and still high, or far off its line, it goes around, to join again
  if (!p->forced && ((along > 0.f && height > 2.f * doctrine.flareHeight) || (fabsf(across) > 600.f && along > -400.f))) {
    G_Ai_Profile_Event(cl->ps.client, "LAND", "event=around across=%d along=%d height=%d", (int32_t) across, (int32_t) along, (int32_t) height);
    p->landing = G_AI_LANDING_JOIN;
    return false;
  }

  // toward a point ahead on the centre line, which squares it to it as it nears it
  const float ahead = Clampf(-.4f * along + 100.f, 150.f, 500.f);
  Vec3 course = Vec3_Fmaf(Vec3_Scale(p->approach, ahead), -across, right);
  course = Vec3_Normalize(course);

  const Vec3 track = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));
  if (Vec3_Length(track) > 0.f) {
    course = Pm_LimitTurn(track, course, doctrine.patrolTurn);
  }

  // down a glide to the aim point, held there by how far above or below it it is, and flared over the ground
  const float glide = G_Ai_Glide(a, p->touchdown.z);
  const float desired = p->touchdown.z + Maxf(0.f, -along) * glide + 10.f;
  float path = -glide + Clampf(.004f * (desired - origin.z), -.015f, .09f);
  if (height < doctrine.flareHeight) {
    path = -.02f;
  }

  const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
  const float rate = Pm_ClimbRate(a, origin.z, climbSpeed, G_Ai_IsGliding(cl) ? 0.f : 1.f, gameAircraft[cl->ps.client].power);
  p->direction = G_Ai_Climb(cl, p, course, origin.z + path / .002f, climbSpeed, rate);

  // forced down, it has no power to hold off the ground with, and flares as a glider does: it raises its
  // nose to sink ever more slowly as it nears the ground. Held to its approach's path, and then to a shallow
  // one, its nose came down as it flared, and it struck the ground
  if (p->forced && height < doctrine.forcedFlare) {
    const float angle = Pm_FlareAngle(a, &cl->ps.pmState, wind, doctrine.touchdownSink + height / doctrine.flareSeconds);
    p->direction = Vec3_Normalize(Vec3_Fmaf(Vec3_Scale(course, cosf(angle)), sinf(angle), Vec3_Up()));
  }

  const float approach = doctrine.approachSpeed * a->stallSpeed;
  const float airspeed = Vec3_Length(Vec3_Subtract(velocity, wind));
  p->throttle = height < doctrine.flareHeight ? 0.f : Clampf(.45f + .08f * (approach - airspeed) + Clampf((desired - origin.z) / 60.f, 0.f, .5f), 0.f, 1.f);

  return true;
}

/**
 * @return True if the bot's take-off run along the heading is clear, as far as the doctrine's run.
 */
static bool G_Ai_RunClear(const GameClient *cl, const PMoveAircraft *a, const Vec3 heading) {

  return G_Ai_ClearRun(cl, a, cl->entity->s.origin, heading, doctrine.takeOffRun) == 1.f;
}

/**
 * @return True if the ground along the heading, beyond the bot's run and as far as the doctrine's reach, lies
 * below half of what the aircraft climbs, which is what a heavy one has left to it off the ground.
 */
static bool G_Ai_ClimbClear(const GameClient *cl, const PMoveAircraft *a, const Vec3 heading) {

  const Vec3 origin = cl->entity->s.origin;
  const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
  const float gradient = .5f * Pm_ClimbRate(a, origin.z, climbSpeed, 1.f, gameAircraft[cl->ps.client].power) / climbSpeed;

  const Vec3 start = Vec3_Fmaf(Vec3_Fmaf(origin, doctrine.takeOffRun, heading), 2.f, Vec3_Up());
  const Vec3 end = Vec3_Fmaf(Vec3_Fmaf(origin, doctrine.climbReach, heading),
                             2.f + (doctrine.climbReach - doctrine.takeOffRun) * gradient, Vec3_Up());

  return gi.Trace(start, end, Box3_Zero(), cl->entity, G_AI_GROUND).fraction == 1.f;
}

/**
 * @return The bot's runway, the heading that it takes off along from where it was set down on its field:
 * into a wind from ahead or abeam, as far as the doctrine's turn, which shortens its run; and not into one
 * from behind, which would turn it back across its field toward the sheds. It turns only as far as its run
 * is clear: set down at the end of a row, a turn into the wind ran it into what stands beside the field.
 * Nor does it turn toward ground that rises faster than it climbs. The wind it turns into is the level's
 * mean, as a windsock tells a pilot, and not the gust where it stands, so that the bots of a field turn
 * alike: turned each by its own gust, their runs crossed.
 */
static Vec3 G_Ai_Runway(const GameClient *cl, const PMoveAircraft *a) {

  const Vec3 forward = G_Ai_Forward(cl);
  const Vec3 ahead = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));

  const PMoveWind *wind = Pm_GetWind();
  const float yaw = Radians(wind->angle);
  const Vec3 headwind = MakeVec3(-cosf(yaw) * wind->speed, -sinf(yaw) * wind->speed, 0.f);

  float turn = 0.f;
  if (Vec3_Length(headwind) >= PM_FLY_WIND_TAKEOFF) {
    const float into = Degrees(atan2f(ahead.x * headwind.y - ahead.y * headwind.x, Vec3_Dot(ahead, headwind)));
    if (fabsf(into) <= 90.f) {
      turn = Clampf(into, -PM_FLY_WIND_TAKEOFF_TURN, PM_FLY_WIND_TAKEOFF_TURN);
    }
  }

  for (;; turn -= copysignf(Minf(5.f, fabsf(turn)), turn)) {
    const float r = Radians(turn);
    const Vec3 heading = MakeVec3(ahead.x * cosf(r) - ahead.y * sinf(r), ahead.x * sinf(r) + ahead.y * cosf(r), 0.f);
    if (turn == 0.f || (G_Ai_RunClear(cl, a, heading) && G_Ai_ClimbClear(cl, a, heading))) {
      return heading;
    }
  }
}

/**
 * @brief Flies the bot's take-off from a field. It rolls along its runway, which G_Ai_Runway lays into the
 * wind as far as its field lets it, and holds it: not the way that its nose points, which a swing or a gust
 * turns it from, and which, steered for, turned it further, until it rolled across its field, or round in a
 * circle, sliding sideways as it lifted off; nor away from a teammate rolling beside it, which each holding
 * its own runway keeps clear of, and a turn on the ground drove into. Once it lifts off, it climbs out the
 * way that its nose points, wings level unless the ground ahead rises faster than it climbs, which it
 * turns away from as it gets clear of the ground, as steeply as its airspeed lets it, and never back down
 * onto the ground, until it is the climb-out height above it, where a turn does not put a wingtip into it,
 * or for as long as the doctrine allows, should the ground rise as fast as it climbs. Until it
 * is clear of the ground, it holds its stick back as it flew off: Pm_FlyTowardInWind works the stick by how far
 * the nose is from where it is asked for, and a heavy aircraft holds its nose well above its flight path to
 * climb, so that asked for its climb alone, or pulled up as from ground ahead, it lowered its nose, and
 * skimmed the ground, or settled back onto it, until the ground rose into it, or a wing dropped.
 * @return True if the bot is taking off, and has its direction and throttle.
 */
static bool G_Ai_TakeOff(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, float height) {

  const PMoveState *s = &cl->ps.pmState;

  // its take-off is the first time that it rolls after it spawns: a bounce or a forced landing later is
  // no take-off, and is not flown as one
  if ((s->flags & PMF_ON_GROUND) && !p->departed) {
    if (Vec3_Equal(p->runway, Vec3_Zero())) {
      p->runway = G_Ai_Runway(cl, a);
    }
  } else if (Vec3_Equal(p->runway, Vec3_Zero())) {
    return false;
  } else if (height >= doctrine.climbOut || (p->lifted && gameLevel.time - p->liftedTime > (uint32_t) doctrine.climbOutMillis)) {
    p->runway = Vec3_Zero();
    p->departed = true;
    return false;
  }

  p->aiming = p->fire = false;
  p->throttle = 1.f;

  // on its wheels it steers along its runway, and G_Ai_PrepareCommand_Aces works the stick; but its nose
  // is asked for where it is, so that if it bounces into the air before it decides again, it holds it
  // there, rather than pushing it down onto the ground
  p->rolling = s->flags & PMF_ON_GROUND;
  if (p->rolling) {
    const float pitch = asinf(Clampf(G_Ai_Forward(cl).z, -1.f, 1.f));
    p->direction = Vec3_Fmaf(Vec3_Scale(p->runway, cosf(pitch)), sinf(pitch), Vec3_Up());
    return true;
  }

  // in the air, it climbs out the way that its nose points, wings level: steered for its runway, or its
  // track, a few degrees off, it banked toward them, its wingtip near the ground. Should it bounce back
  // onto its wheels, it rolls on the way that it flew off
  const Vec3 forward = G_Ai_Forward(cl);
  const Vec3 heading = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));

  if (!p->lifted) {
    p->lifted = true;
    p->liftedTime = gameLevel.time;
    p->runway = heading;
  }

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 wind = G_WindAt(origin);

  const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
  const float rate = Pm_ClimbRate(a, origin.z, climbSpeed, 1.f, gameAircraft[cl->ps.client].power);

  // where the ground ahead rises faster than it climbs, it turns away: not at all until its wingtips are
  // clear of the ground, and further as it climbs, from a share of its span to half of it, so that the
  // bank of its turn does not put one into the ground
  const float clear = Clampf01((height / Pm_Wingspan(a) - .15f) / .35f);
  const Vec3 course = Pm_LimitTurn(heading, G_Ai_ClearCourse(cl, a, heading, height), doctrine.climbingTurn * clear);

  p->direction = G_Ai_Climb(cl, p, course, origin.z + doctrine.deck, climbSpeed, rate);

  // until it is clear of the ground, it holds the stick back as it flew off, and eases it only as it
  // climbs, rather than diving for the speed into the ground: its nose asked for above where it is, by
  // as much as the stick lacks there, less twice its climb. And it learns that much of its climb's
  // trim at once, which it would learn over seconds, so that the climb takes its nose on from there
  const Vec3 air = Vec3_Subtract(s->velocity, wind);
  const float airspeed = Maxf(Vec3_Length(air), 1.f);
  const float pitch = asinf(Clampf(forward.z, -1.f, 1.f));
  const float path = asinf(Clampf(air.z / airspeed, -1.f, 1.f));
  const float pull = doctrine.liftOffPull * Clampf01(1.f - height / doctrine.liftOffClear);

  const float floor = pitch + pull - 2.f * path;
  if (p->direction.z < sinf(floor)) {
    p->direction = Vec3_Fmaf(Vec3_Scale(course, cosf(floor)), sinf(floor), Vec3_Up());
    p->climb.trim = Maxf(p->climb.trim, floor - path);
  }

  return true;
}

/**
 * @brief How a bot leaves a fight that has gained it nothing.
 */
typedef enum {
  G_AI_CIRCLE_NONE,
  G_AI_CIRCLE_REVERSE,
  G_AI_CIRCLE_EXTEND
} GameAiCircleMove;

/**
 * @return The nearest enemy aircraft in flight to the bot, or NULL if there is none.
 */
static const GameClient *G_Ai_NearestEnemy(const GameClient *cl) {

  const GameClient *nearest = NULL;
  float nearestDistance = FLT_MAX;

  G_ForEachClient(other, {
    if (other != cl && G_IsFlying(other) && !G_OnSameTeam(cl, other)) {
      const float distance = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
      if (distance < nearestDistance) {
        nearest = other;
        nearestDistance = distance;
      }
    }
  });

  return nearest;
}

/**
 * @brief Judges whether the bot is circling to no end, and if it is, takes it out of the circle.
 *
 * A fight is an enemy within gun range, whoever the bot has chosen to go after, and the bot gains in it when its
 * guns hit an enemy, or its nose comes within a few degrees of one. A bot that has fought as long as `noGainMillis`
 * with no gain is circling to no end, however it has weaved: the long fights are many
 * aircraft turning both ways, whose net turn never comes to two circles, and a count of the turn does not find them.
 * It leaves by turning the other way, which breaks the circle and sets the fight up afresh; or, if it is slow and low,
 * and has not the energy for anything else, it flies out of it, straight away from the nearest enemy at full throttle,
 * until it has the speed and the height to turn back in from above.
 *
 * @param course Receives the course of the way out of the circle.
 * @return The way out of the circle that the bot is taking, or `G_AI_CIRCLE_NONE`.
 */
static GameAiCircleMove G_Ai_Circle(const GameClient *cl, GameAiPilot *p, const Vec3 forward, const Vec3 track, const Vec3 toward,
                                    float distance, float speed, float climbSpeed, float height, Vec3 *course) {

  const uint32_t now = gameLevel.time;
  const uint32_t elapsed = p->circleTime ? now - p->circleTime : 0;

  // the way that it has turned since it last judged it, to its left, which is positive, as its track has
  const float yaw = atan2f(track.y, track.x);
  const float turned = elapsed && elapsed < 500 && Vec3_Length(track) > 0.f ? remainderf(yaw - p->circleYaw, 2.f * (float) M_PI) : 0.f;
  p->circleYaw = yaw;
  p->circleTime = now;

  // the fight begins again when the bot has been out of range of every enemy for a moment, or has gained
  const GameClient *nearest = G_Ai_NearestEnemy(cl);
  if (nearest && Vec3_Distance(cl->entity->s.origin, nearest->entity->s.origin) < doctrine.fireRange) {
    p->noGainSeen = now;
  }

  const bool gained = distance < doctrine.fireRange && Vec3_Dot(forward, toward) > cosf(Radians(doctrine.gainNose));
  if (!p->noGainSince || now - p->noGainSeen > (uint32_t) doctrine.fightGapMillis || gained) {
    p->noGainSince = now;
  }
  if (p->hitTime > p->noGainSince) {
    p->noGainSince = p->hitTime;
  }

  // a bot that has not judged for a moment is not leaving a fight, and has not turned
  if (!elapsed || elapsed >= 2000) {
    p->circleMove = G_AI_CIRCLE_NONE;
    p->circleRate = p->circleSwing = 0.f;
    return G_AI_CIRCLE_NONE;
  }

  // how fast it is turning now, smoothed over a second, and how far it has turned since it began to leave
  p->circleRate = Mixf(p->circleRate, turned / (elapsed / 1000.f), Clampf01(elapsed / 1000.f));
  p->circleSwing += turned;

  // it has fought as long as it may with nothing gained: a bot with the speed and height to spare turns the other way
  // from the way that it has been turning, and one without them gets out
  if (p->circleMove == G_AI_CIRCLE_NONE) {
    if (now - p->noGainSince <= (uint32_t) doctrine.noGainMillis) {
      return G_AI_CIRCLE_NONE;
    }

    const bool extend = speed < doctrine.extendSlow * climbSpeed && height < doctrine.deck + doctrine.extendNear && G_Ai_NearestEnemy(cl);

    G_Ai_Profile_Event(cl->ps.client, "CIRCLE", "event=%s distance=%d speed=%d height=%d climb=%d", extend ? "extend" : "reverse",
                       (int32_t) distance, (int32_t) speed, (int32_t) height, (int32_t) climbSpeed);

    p->circleMove = extend ? G_AI_CIRCLE_EXTEND : G_AI_CIRCLE_REVERSE;
    p->circleMoveSince = now;
    p->circleSide = p->circleRate > 0.f ? -1.f : 1.f;
    p->circleSwing = 0.f;
  }

  // it is leaving the fight until it has turned round, or is out of it, or the time is up
  const uint32_t since = now - p->circleMoveSince;
  bool done;

  if (p->circleMove == G_AI_CIRCLE_EXTEND) {
    const GameClient *enemy = G_Ai_NearestEnemy(cl);
    const Vec3 away = enemy ? Vec3_Subtract(cl->entity->s.origin, enemy->entity->s.origin) : track;
    *course = Vec3_Normalize(MakeVec3(away.x, away.y, 0.f));

    done = (speed >= doctrine.extendFast * climbSpeed && height >= doctrine.deck + doctrine.extendHeight) ||
           since >= (uint32_t) doctrine.extendMillis;
  } else {
    *course = Vec3_Fmaf(Vec3_Scale(track, .3f), p->circleSide, Vec3_Cross(Vec3_Up(), track));

    done = p->circleSwing * p->circleSide >= Radians(doctrine.reverseOut) || since >= (uint32_t) doctrine.reverseMillis;
  }

  if (!done) {
    return (GameAiCircleMove) p->circleMove;
  }

  p->circleMove = G_AI_CIRCLE_NONE;
  p->noGainSince = now;
  return G_AI_CIRCLE_NONE;
}

/**
 * @brief Decides where the bot flies, how fast, and whether it fires: away from the ground first,
 * then back from the map's edge, then after the enemy its flight hunts, and otherwise in formation
 * with its leader, or on patrol with its wingmen, or by itself. With nothing to fight, it climbs to
 * its cruising altitude, as steadily as its aircraft climbs, and holds it there; and it comes in to a
 * fight from above, or climbing, and dives only on a target that it is near.
 */
static void G_Ai_Decide(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const Vec3 wind = G_WindAt(origin);

  // what flies it is its airspeed, and what it makes good is its ground track
  const float speed = Vec3_Length(Vec3_Subtract(velocity, wind));

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  const Vec3 level = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  const Vec3 track = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));
  const float bestClimb = asinf(Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f));

  p->fire = false;
  p->bankLimit = 0.f;
  p->urgent = p->clearing = false;

  G_Ai_UpdateSigns();

  if (G_Ai_Abandon(cl, p)) {
    return;
  }

  const float height = G_Ai_Height(cl);

  // taking off from a field, it holds its runway, and climbs out along it, before all else; and otherwise it
  // turns for home if it is wounded, damaged or low on fuel, however low or near the map's edge it is, which
  // it decides before what else it is about
  const bool takingOff = G_Ai_TakeOff(cl, p, a, height);
  if (!takingOff) {
    G_Ai_TurnHome(cl, p, a, height);

    // its engine stopped in the air, or too weak to take it home, it puts down where it can, but for an
    // airship, which floats
    if (!a->airship && p->landing < G_AI_LANDING_FINAL && !(cl->ps.pmState.flags & PMF_ON_GROUND) &&
        G_Ai_IsComingDown(cl, p, a, height)) {
      G_Ai_ForceLand(cl, p, a, height);
    }
  }

  // going home, or coming down, it leads no one, follows no one and answers nothing: all it fights is an
  // aircraft at its elbow. On the ground, it flies off alone: it joins a flight in the air
  if (p->landing) {
    p->leader = NULL;
    p->formation = (PMoveFormation) { 0 };
    p->defend = p->escort = p->hunt = p->patrol = 0;
    p->signing = false;
    p->bomb = false;

    const GameEntity *own = G_Ai_HasRounds(cl) ? G_Ai_SelectTarget(cl, p) : NULL;
    p->target = own && own->client && Vec3_Distance(origin, own->s.origin) < doctrine.selfDefence ? own : NULL;
  } else if (cl->ps.pmState.flags & PMF_ON_GROUND) {
    p->leader = NULL;
    p->defend = 0;
    p->target = G_Ai_SelectTarget(cl, p);
  } else {
    G_Ai_UpdateFlight(cl, p);
    G_Ai_UpdateEscort(cl, p);
    p->target = G_Ai_ChooseTarget(cl, p);
  }

  // g_aiNoTarget leaves it nothing to fight, as it does a bot on foot
  if (g_aiNoTarget->integer) {
    p->target = NULL;
  }

  // what it attacks that is not in flight, if anything
  GameAiMark mark;
  const bool marked = G_Ai_Mark(cl, p->target, &mark);

  // what it has done of a pass at a target of one kind is of no account to one of another
  const GameAiAttack *attack = marked ? mark.attack : NULL;
  if (p->attack != attack) {
    p->attack = attack;
    p->away = false;
  }

  // a strike that it has given up, for another target or for none, is over
  const GameGroundGun *piece = marked && mark.piece >= 0 ? &gameGroundGuns[mark.piece] : NULL;
  if (!piece) {
    G_Ai_EndStrike(cl, p);
  }

  // a dive on a target on the ground is over once the bot has another, or none
  const bool grounded = marked && mark.attack->dive;
  if (!grounded) {
    p->diving = false;
  }

  // it aims its guns at what it fights, and makes good its course over the ground to a target on the
  // ground, until it dives on it
  p->aiming = !takingOff && p->target && !grounded;

  if (takingOff) {
    return;
  }

  // flying home to its field, it lands, on its final and after, before all else but its take-off
  if (G_Ai_Land(cl, p, a, height)) {
    return;
  }

  const bool strafing = G_Ai_Strafing(cl, p, grounded);
  const float clearance = strafing ? doctrine.gunAttack.floor : doctrine.clearance;

  // near the ground, whatever it flies for but its take-off and landing, which are flown their own way, it
  // banks no more than it can without sinking into it, which is eased off as it climbs clear: a slow or
  // heavy aircraft, with little power to spare, banked steeply to turn from a hill or back over the map,
  // sank into the ground
  if (!strafing && height < 2.f * doctrine.clearance) {
    const float limit = Pm_BankLimit(a, origin.z, speed, gameAircraft[cl->ps.client].power);
    p->bankLimit = Mixf(limit, (float) M_PI_2, Clampf01(height / doctrine.clearance - 1.f));
  }

  const Vec3 ahead = Vec3_Fmaf(origin, strafing ? doctrine.strafeLookAhead : doctrine.lookAhead, velocity);
  const bool closing = gi.Trace(origin, ahead, Box3_Expand(Box3_Zero(), 3.f), cl->entity, G_AI_GROUND).fraction < 1.f ||
                       G_Ai_TreesAhead(origin, ahead);

  // a collision that is about to happen is avoided before anything else, but the ground: it is the
  // bot's own aircraft, and its pilot's own life, that it has to save
  if (height >= clearance && !closing && G_Ai_Collision(cl, p, height, &p->direction)) {
    p->throttle = 1.f;
    p->urgent = true;

    // and it fires as it goes into the break, while its guns still bear on its target: the pass that it
    // breaks from is the one it fires on
    if (p->target) {
      const Vec3 targetVelocity = p->target->client ? p->target->client->ps.pmState.velocity : Vec3_Zero();
      const float distance = Vec3_Distance(origin, p->target->s.origin);
      const Vec3 lead = Pm_GunLead(origin, velocity, p->target->s.origin, targetVelocity);
      const float bearing = acosf(Clampf(Vec3_Dot(forward, lead), -1.f, 1.f));
      p->fire = distance < doctrine.fireRange && bearing < atanf(4.f / Maxf(distance, 1.f)) && !G_Ai_FriendInLine(cl, forward, distance);
    }
    return;
  }

  // near the map's edge it turns for the middle as it climbs, rather than climbing straight out over it
  const Box3 edge = G_Ai_Edge();
  const Vec3 middle = Vec3_Scale(Vec3_Add(edge.mins, edge.maxs), .5f);

  const Box3 inside = G_Ai_Inside();
  const Vec3 margin = Vec3_Subtract(inside.mins, edge.mins);
  const bool nearEdge = origin.x < inside.mins.x || origin.x > inside.maxs.x || origin.y < inside.mins.y || origin.y > inside.maxs.y;

  if (height < clearance || closing) {
    p->clearing = true;

    // it turns away from a hill that rises faster than its aircraft climbs from the first, while there is
    // room to turn gently: left until it was half way down to the ground, a slow aircraft flew into the
    // hill, or banked so steeply to turn from it that it dived in. It turns for the middle only well past
    // the margin, near the map's edge itself: a turn for it, fought by a turn from a hill, wound a slow
    // aircraft down into the ground
    const Vec3 half = Vec3_Scale(margin, .5f);
    const bool atEdge = origin.x < inside.mins.x - half.x || origin.x > inside.maxs.x + half.x ||
                        origin.y < inside.mins.y - half.y || origin.y > inside.maxs.y + half.y;

    Vec3 course = atEdge && Vec3_Length(track) > 0.f ?
      Pm_LimitTurn(track, Vec3_Normalize(MakeVec3(middle.x - origin.x, middle.y - origin.y, 0.f)), doctrine.climbingTurn) : level;
    course = G_Ai_ClearCourse(cl, a, course, height);

    // closing on the ground ahead, and fast, it pulls up hard, its nose as far above the climb as it
    // has learned the stick leaves it short; and otherwise it climbs away as steadily as its aircraft
    // climbs, by its airspeed, rather than mushing along the ground short of its climb
    if (closing && speed > 1.3f * a->stallSpeed) {
      const float climb = 2.f * bestClimb + Maxf(Pm_ClimbTrim(&cl->ps.pmState, wind, Pm_ClimbSpeed(a, origin.z), &p->climb), 0.f);
      p->direction = Vec3_Fmaf(Vec3_Scale(course, cosf(climb)), sinf(climb), Vec3_Up());
    } else {
      const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
      const float rate = Pm_ClimbRate(a, origin.z, climbSpeed, 1.f, gameAircraft[cl->ps.client].power);
      p->direction = G_Ai_Climb(cl, p, course, origin.z + doctrine.deck, climbSpeed, rate);
    }

    // it keeps clear of its teammates as it pulls up, but never turns down toward the ground for one
    Vec3 avoid = G_Ai_Avoid(cl);
    avoid.z = Maxf(avoid.z, 0.f);
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
    p->throttle = 1.f;
    return;
  }

  // a fighter with nothing else to do escorts, or hunts an enemy balloon, or patrols a combat air patrol,
  // and flies at its height, within it
  const GameCap *patrol = NULL;
  const GameBalloon *hunt = NULL;
  const GameClient *escortee = NULL;
  bool sign = false;
  if (!p->target && !piece && !p->landing) {
    escortee = G_Ai_Escorted(p);
    if (!escortee) {
      sign = G_Ai_Investigate(cl, p);
    }
    if (!escortee && !sign) {
      hunt = G_Ai_Hunt(cl, p);
    }
    if (!escortee && !sign && !hunt) {
      patrol = G_Ai_Patrol(cl, p);
    }
  }

  if (!sign && p->signing) {
    G_Ai_Profile_Event(cl->ps.client, "SIGN", "event=end reason=left distance=0");
    p->signing = false;
  }

  if (!hunt && p->hunt) {
    G_Ai_Profile_Event(cl->ps.client, "HUNT", "event=end balloon=%d distance=0", p->hunt - 1);
    p->hunt = 0;
  }

  if (!patrol && p->patrol) {
    G_Ai_Profile_Event(cl->ps.client, "PATROL", "event=end cap=%d distance=0", p->patrol - 1);
    p->patrol = 0;
  }

  // the altitude it climbs to, which is its flight's, and keeps it well above the ground beneath it
  const float ground = height < doctrine.sounding ? origin.z - height : -FLT_MAX;
  float cruise = Maxf(G_Ai_FlightCruise(cl), ground + doctrine.cruiseHeight);
  if (patrol) {
    const float band = .3f * patrol->height;
    cruise = Maxf(Clampf(cruise, patrol->origin.z - band, patrol->origin.z + band), ground + doctrine.deck);
  }
  const bool climbing = origin.z < cruise - doctrine.cruiseBand;

  // it turns back for the middle before it reaches the edge, rather than at it, climbing as it turns
  if (nearEdge) {
    float climbSpeed, rate;
    G_Ai_FlightClimb(cl, origin.z, doctrine.climbThrottle, &climbSpeed, &rate);

    p->direction = G_Ai_Climb(cl, p, MakeVec3(middle.x - origin.x, middle.y - origin.y, 0.f), cruise, climbSpeed, rate);
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, G_Ai_Avoid(cl)));
    p->throttle = climbing ? doctrine.climbThrottle : .9f;
    return;
  }

  // a pilot that is wounded, or whose aircraft is damaged, gives up its work, and goes home, whatever its objective
  if (G_Ai_FlyHome(cl, p, a, ground, cruise)) {
    return;
  }

  // a crew of a scripted flight that has no guns to fight an attacker with breaks away from it, and then flies on
  if (G_Ai_UpdateEvade(cl, p, ground)) {
    return;
  }

  // a leader of a scripted flight flies its route, circling each waypoint for its wait, and bombs over those
  // that are bombed; its wingmen fly on it, as the formation below has them
  Vec3 route;
  float routeAltitude;
  bool bomb;
  if (!p->target && G_Flight_Leg(cl, &route, &routeAltitude, &bomb)) {
    const Vec3 course = MakeVec3(route.x - origin.x, route.y - origin.y, 0.f);
    const Vec3 heading = speed > 10.f && Vec3_Length(track) > 0.f ? Pm_LimitTurn(track, Vec3_Normalize(course), doctrine.leaderTurn) : course;

    float climbSpeed, rate;
    G_Ai_FlightClimb(cl, origin.z, doctrine.flightThrottle, &climbSpeed, &rate);

    p->direction = G_Ai_Climb(cl, p, heading, Maxf(routeAltitude, ground + doctrine.deck), climbSpeed, rate);
    p->throttle = doctrine.flightThrottle;
    p->bomb = p->bomb || bomb;
    return;
  }

  // an observer goes about its work: it spots the enemy's guns, and takes home what it has seen
  if (G_Ai_IsObserver(cl) && G_Ai_Observe(cl, p, a, ground, cruise)) {
    return;
  }

  if (marked) {
    G_Ai_Attack(cl, p, a, &mark, height);
    return;
  }

  if (p->target && p->target->client && G_Ai_IsAirship(p->target->client)) {
    G_Ai_AttackAirship(cl, p, a, p->target->client);
    return;
  }

  if (p->target) {
    const Vec3 targetVelocity = p->target->client ? p->target->client->ps.pmState.velocity : Vec3_Zero();
    const float distance = Vec3_Distance(origin, p->target->s.origin);
    const Vec3 lead = Pm_GunLead(origin, velocity, p->target->s.origin, targetVelocity);

    // too near, and closing, it breaks away to its side and up, rather than colliding, as near as its
    // skill lets it pass its target, and no nearer than it closes in a second and a half
    const Vec3 toward = Vec3_Normalize(Vec3_Subtract(p->target->s.origin, origin));
    const Vec3 approach = Vec3_Subtract(velocity, targetVelocity);
    const float closing = Vec3_Dot(approach, toward);
    const float breakOff = Maxf(G_Ai_Skilled(&doctrine.breakOffRange, G_Ai_PassSkill(cl, p->target->client, approach)),
                                doctrine.breakOffTime * closing);
    if (distance < breakOff && closing > 0.f) {

      // up, and to the side that passes astern of the target, rather than across its nose
      Vec3 side = Vec3_Cross(toward, Vec3_Up());
      if (p->target->client && Vec3_Dot(side, G_Ai_Forward(p->target->client)) > 0.f) {
        side = Vec3_Negate(side);
      }
      p->direction = Vec3_Normalize(Vec3_Fmaf(side, .5f, Vec3_Up()));
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, G_Ai_Avoid(cl)));
      p->throttle = 1.f;
      return;
    }

    // what it climbs at, at full throttle, with what its engine has left
    const float climbSpeed = Pm_ClimbSpeed(a, origin.z);
    const float rate = Pm_ClimbRate(a, origin.z, climbSpeed, 1.f, gameAircraft[cl->ps.client].power);

    // circling to no end, it leaves the circle, but for a shot at its target that it has
    Vec3 circleCourse = Vec3_Zero();
    const GameAiCircleMove circle = G_Ai_Circle(cl, p, forward, track, toward, distance, speed, climbSpeed, height, &circleCourse);
    const bool leaving = circle != G_AI_CIRCLE_NONE && !(distance < doctrine.fireRange && Vec3_Dot(forward, toward) > cosf(Radians(15.f)));

    // near, and ahead of it, it attacks, and flies onto the target's lead, down to it if it must, and up
    // to it no more steeply than its speed carries it: zooming when it is fast, and when it is not,
    // turning as it climbs, so that it does not stall below its enemy. Within range of its guns, and clear
    // of the ground, it does so whatever its bearing. Below the deck, it attacks only within range of its
    // guns, and otherwise climbs as it turns
    const float pursuit = height < doctrine.deck ? doctrine.fireRange : doctrine.pursuitRange;
    const bool turnsOn = distance < doctrine.fireRange && height >= doctrine.turnOnHeight;
    const float cone = turnsOn ? Mixf(doctrine.attackCone, 180.f, G_Ai_Foresight(cl)) : doctrine.attackCone;
    if (!leaving && distance < pursuit && Vec3_Dot(forward, toward) > cosf(Radians(cone))) {
      p->direction = lead;

      const float zoom = doctrine.zoom * Clampf01((speed - climbSpeed) / doctrine.zoomSpeed);
      const float steepest = Pm_ClimbLimit(&cl->ps.pmState, wind, climbSpeed, rate) + Maxf(Pm_ClimbTrim(&cl->ps.pmState, wind, climbSpeed, &p->climb), 0.f) + zoom;
      if (p->direction.z > sinf(Minf(steepest, (float) M_PI_2))) {
        const Vec3 across = Vec3_Normalize(MakeVec3(p->direction.x, p->direction.y, 0.f));
        p->direction = Vec3_Fmaf(Vec3_Scale(across, cosf(steepest)), sinf(steepest), Vec3_Up());
      }
    } else {

      // and otherwise it turns toward it, climbing as it turns, to come in above it, from where it
      // dives on it, and above the deck; below the deck, it turns gently, which costs it no height
      const float lift = Clampf01((distance - 400.f) / 400.f) * Minf(doctrine.approachHeight, .15f * distance);
      const float above = Maxf(p->target->s.origin.z + lift, ground + doctrine.deck);

      Vec3 course = lead;
      if (height < doctrine.deck && Vec3_Length(track) > 0.f) {
        course = Pm_LimitTurn(track, Vec3_Normalize(MakeVec3(lead.x, lead.y, 0.f)), doctrine.climbingTurn);
      }

      // or it leaves a circle, out of it to the height that it takes the deck to be, or above it
      if (leaving) {
        course = circleCourse;
      }

      p->direction = G_Ai_Climb(cl, p, course, circle == G_AI_CIRCLE_EXTEND ? origin.z - height + doctrine.deck + doctrine.extendHeight : above,
                                climbSpeed, rate);
    }

    // a wingman comes in to its side of the target, which spreads the flight across its tail, rather
    // than all of it on one point
    if (p->leader && distance > doctrine.fanRange) {
      const Vec3 across = Vec3_Normalize(Vec3_Cross(p->direction, Vec3_Up()));
      const float side = (G_Ai_Place(cl, p->leader) & 1) ? 1.f : -1.f;
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, side * Minf(doctrine.fan, .1f * distance) / distance, across));
    }

    // and clear of its teammates, who fly the same enemy down
    const Vec3 avoid = G_Ai_Avoid(cl);
    if (Vec3_Length(avoid) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
    }

    // it follows an enemy down below the deck only within range of its guns, to fire, or to clear one
    // off a teammate's tail: short of that, above the deck it dives no lower than it, and below it, it
    // comes down no further. An enemy it would follow down to the ground is one that it can meet at the
    // end of its dive, and the fight stays up
    float floor = -1.f;
    if (p->rescueUntil <= gameLevel.time && distance > doctrine.fireRange) {
      floor = height < doctrine.deck ? 0.f : Clampf((ground + doctrine.deck - origin.z) / Maxf(distance, 1.f), -1.f, 0.f);
    }

    // and whatever it follows, or keeps clear of, it keeps its dive within what it and its aircraft stand
    const float most = G_Ai_LimitDive(a, velocity, height, floor, level, &p->direction);
    p->throttle = most;

    // a wingman arrives a little behind its leader, and each after the one before, and so is not on its
    // tail as it breaks
    if (p->leader) {
      p->throttle *= 1.f - doctrine.stagger * G_Ai_Place(cl, p->leader);
    }

    p->fire = G_Ai_Fires(cl, forward, lead, distance);
    return;
  }

  if (p->leader) {
    G_Ai_Formation(cl, p, a, p->leader, G_Ai_Place(cl, p->leader), height);
    G_Ai_CruiseThrottle(cl, p, a, p->throttle, false);
    return;
  }

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(cl, wingmen);

  // a leader that has lost its wingmen turns back for them, as they fly back to it
  Vec3 gather = Vec3_Zero();
  float straggler = 0.f;

  for (int32_t i = 0; i < count; i++) {
    gather = Vec3_Add(gather, wingmen[i]->entity->s.origin);
    straggler = Maxf(straggler, Vec3_Distance(origin, wingmen[i]->entity->s.origin));
  }

  if (p->defend) {

    // it guards the objective it answers for, over it, and climbs to its cruise as it goes
    const GameObjective *o = &objectives[p->defend - 1];
    p->waypoint = Vec3_Scale(Vec3_Add(o->bounds.mins, o->bounds.maxs), .5f);
    p->waypoint.z = 0.f;
  } else if (straggler > doctrine.regroup && !escortee) {
    p->waypoint = Vec3_Scale(gather, 1.f / count);
  } else if (escortee) {

    // near the one it escorts, it keeps a station off it, outside the places of that one's own wingmen
    if (Vec3_Distance(origin, escortee->entity->s.origin) < doctrine.joinRange) {
      const GameClient *others[G_AI_FLIGHT_SIZE];
      G_Ai_Formation(cl, p, a, escortee, G_Ai_Wingmen(escortee, others) + 1, height);
      G_Ai_CruiseThrottle(cl, p, a, p->throttle, false);
      return;
    }

    // and otherwise it flies to it
    p->waypoint = MakeVec3(escortee->entity->s.origin.x, escortee->entity->s.origin.y, 0.f);
  } else if (sign) {

    // and to the sign in the sky that it saw, which it looks into as it comes
    p->waypoint = MakeVec3(p->sign.x, p->sign.y, 0.f);
  } else if (hunt) {

    // and to the balloon that it hunts, which it attacks as it sees it
    p->waypoint = MakeVec3(hunt->ent->s.origin.x, hunt->ent->s.origin.y, 0.f);
  } else if (patrol) {

    // it flies from one point to another within the patrol, at random, as it would over the level
    const float reach = .6f * patrol->radius;
    if (Vec2_Distance(Vec3_XY(p->waypoint), Vec3_XY(patrol->origin)) > reach ||
        Vec2_Distance(Vec3_XY(origin), Vec3_XY(p->waypoint)) < Minf(doctrine.waypointReach, .5f * reach)) {
      const float angle = RandomRangef(0.f, 2.f * (float) M_PI), r = reach * sqrtf(Randomf());
      p->waypoint = MakeVec3(patrol->origin.x + r * cosf(angle), patrol->origin.y + r * sinf(angle), 0.f);
    }
  } else if (Vec3_Equal(p->waypoint, Vec3_Zero()) || Vec2_Distance(Vec3_XY(origin), Vec3_XY(p->waypoint)) < doctrine.waypointReach) {
    const Vec3 reach = Vec3_Scale(Vec3_Subtract(inside.maxs, inside.mins), .5f * doctrine.waypointMargin);
    p->waypoint = MakeVec3(RandomRangef(middle.x - reach.x, middle.x + reach.x),
                           RandomRangef(middle.y - reach.y, middle.y + reach.y), 0.f);
  }

  // it turns gently toward its waypoint over the ground, and a leader more gently still, which its
  // wingmen can follow; and it climbs to its cruising altitude as it goes, at its flight's pace, or
  // holds it there
  Vec3 course = MakeVec3(p->waypoint.x - origin.x, p->waypoint.y - origin.y, 0.f);
  if (speed > 10.f && Vec3_Length(track) > 0.f) {
    course = Pm_LimitTurn(track, Vec3_Normalize(course), count > 0 ? doctrine.leaderTurn : doctrine.patrolTurn);
  }

  // and flat out to an objective that it answers for
  const float throttle = (p->defend || escortee || sign || hunt) ? doctrine.climbThrottle : climbing ? (count > 0 ? doctrine.flightThrottle : doctrine.climbThrottle) : doctrine.cruiseThrottle;

  float climbSpeed, rate;
  G_Ai_FlightClimb(cl, origin.z, throttle, &climbSpeed, &rate);

  p->direction = G_Ai_Climb(cl, p, course, cruise, climbSpeed, rate);
  p->throttle = throttle;

  const Vec3 avoid = G_Ai_Avoid(cl);
  if (Vec3_Length(avoid) > 0.f) {
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
  }

  if (count > 0 && speed > 10.f) {
    if (climbing) {

      // a leader climbs its flight at the speed and the rate that G_Ai_FlightClimb gives it, its own
      // throttle set for that climb and holding the speed, so that what its own aircraft has to spare
      // goes to none of its height, which its wingmen would lose station to
      p->throttle = Pm_LeadThrottle(a, origin.z, speed, climbSpeed, rate, gameAircraft[cl->ps.client].power, doctrine.flightThrottle);
    } else {

      // and cruises at a speed that its wingmen can keep, which they can not if it runs from them: its
      // throttle is set for that speed, level, as its climb is, so that a powerful aircraft holds it
      float cruiseSpeed = G_Ai_FlightSpeed(cl, NULL);
      if (cruiseSpeed == 0.f) {
        cruiseSpeed = .75f * a->maxSpeed;
      }
      if (straggler > doctrine.straggler) {
        cruiseSpeed *= .92f;
      }

      p->throttle = Pm_LeadThrottle(a, origin.z, speed, cruiseSpeed, 0.f, gameAircraft[cl->ps.client].power, 1.f);
      G_Ai_CruiseThrottle(cl, p, a, p->throttle, false);
    }
  } else if (!climbing && !p->defend) {

    // alone, with others to wait for, it loiters
    p->throttle = G_Ai_CruiseThrottle(cl, p, a, count == 0 && G_Ai_HasCompany(cl) ? .7f : doctrine.cruiseThrottle, true);
  }
}

/**
 * @see g_aces.h
 */
bool G_Ai_RosterFlies_Aces(const GameAiRoster *entry, const GameTeam *team) {

  // any of its machines will do, and one that names none, or none that there is, is as good as any
  bool any = true;

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(entry->info, "aircraft", aircraft, sizeof(aircraft));

  int32_t index;
  for (int32_t n = 0; G_AircraftChoice(aircraft, n, &index, NULL, 0); n++) {
    if (index >= 0) {
      any = false;
      if (G_AircraftOffered(team, index)) {
        return true;
      }
    }
  }

  return any;
}

/**
 * @brief The draw of the level's AI players: its `aces` and `airmen` keys.
 */
static struct {
  char aces[MAX_STRING_CHARS], airmen[MAX_STRING_CHARS];
} draw;

/**
 * @see g_aces.h
 */
void G_Ai_InitDraw(void) {

  memset(&draw, 0, sizeof(draw));

  const Entity *world = ge.entities[0]->def;
  Str_Copy(draw.aces, gi.EntityValue(world, "aces")->string, sizeof(draw.aces));
  Str_Copy(draw.airmen, gi.EntityValue(world, "airmen")->string, sizeof(draw.airmen));
}

/**
 * @return True if the list of words, separated by spaces, has the word, ignoring case.
 */
static bool G_Ai_Lists(const char *list, const char *word) {

  char words[MAX_STRING_CHARS];
  Str_Copy(words, list, sizeof(words));

  char *save;
  for (char *w = Str_Tokenize(words, " \t", &save); w; w = Str_Tokenize(NULL, " \t", &save)) {
    if (!Str_CaseCompare(w, word)) {
      return true;
    }
  }

  return false;
}

/**
 * @return True if the roster entry flies a livery of its own on an aircraft that the level offers the team,
 * with those of its `aircraft`'s choices in `choices`.
 */
static bool G_Ai_Liveried(const GameAiRoster *entry, const GameTeam *team, char *choices, size_t size) {

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(entry->info, "aircraft", aircraft, sizeof(aircraft));

  *choices = '\0';

  int32_t index;
  char livery[MAX_QPATH];
  for (int32_t n = 0; G_AircraftChoice(aircraft, n, &index, livery, sizeof(livery)); n++) {
    if (index >= 0 && *livery && Str_CaseCompare(livery, "default") && G_AircraftOffered(team, index)) {
      Str_Append(choices, va("%s%s/%s", *choices ? " " : "", Pm_Aircraft(index)->name, livery), size);
    }
  }

  return *choices;
}

/**
 * @return True if the client may be the ace: a crew flies its seat's aircraft, which must be one of the ace's.
 */
static bool G_Ai_SeatSuits(const GameClient *cl, const GameAiRoster *ace) {

  const GameInfoFlight *flight = G_Flight(cl);
  if (!flight) {
    return true;
  }

  char livery[MAX_QPATH];
  const int32_t seat = G_Flight_Aircraft(flight, cl, livery, sizeof(livery));

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(ace->info, "aircraft", aircraft, sizeof(aircraft));

  int32_t index;
  for (int32_t n = 0; G_AircraftChoice(aircraft, n, &index, NULL, 0); n++) {
    if (index == seat) {
      return true;
    }
  }

  return seat < 0;
}

/**
 * @return True if every one of the roster entry's liveries is one that an ace of the team's, in the game
 * already, may fly: two aces whose schemes are the same, as Scaroni's and Piccio's Nieuport are, cannot be told
 * apart by it.
 */
static bool G_Ai_SchemeTaken(const GameAiRoster *entry, const GameTeam *team, const char *choices) {

  char taken[MAX_INFO_STRING_VALUE] = "";

  G_ForEachClient(cl, {
    const GameAiRoster *other = cl->ai ? cl->ai->roster : NULL;
    char theirs[MAX_INFO_STRING_VALUE];

    if (other && other != entry && !*other->group && G_TeamByName(other->team) == team &&
        G_Ai_Liveried(other, team, theirs, sizeof(theirs))) {
      Str_Append(taken, va("%s%s", *taken ? " " : "", theirs), sizeof(taken));
    }
  });

  char words[MAX_INFO_STRING_VALUE];
  Str_Copy(words, choices, sizeof(words));

  char *save;
  for (char *w = Str_Tokenize(words, " \t", &save); w; w = Str_Tokenize(NULL, " \t", &save)) {
    if (!G_Ai_Lists(taken, w)) {
      return false;
    }
  }

  return true;
}

/**
 * @brief Chooses an ace for the client: a pilot of the team that is not in the game, whom the level's `aces`
 * names, or, where the level has no `aces`, any named one who flies its aircraft. One who flies a livery of
 * their own from a field of the team's comes before any other, so that players can tell an ace apart, and, of
 * those, one whose livery no other ace in the game flies before one whose livery is flown already.
 * @return The ace, or NULL if the team has none to give.
 */
static const GameAiRoster *G_Ai_ChooseAce(const GameClient *cl, const GameTeam *team) {

  // without a livery, with one that another ace flies, and with one that none does
  const GameAiRoster *pick[3] = { NULL, NULL, NULL };
  uint32_t count[3] = { 0, 0, 0 };

  for (uint32_t i = 0; i < G_Ai_RosterCount(); i++) {
    const GameAiRoster *entry = G_Ai_RosterAt(i);

    if (*entry->group || G_TeamByName(entry->team) != team || !G_Ai_IsAllowed(entry) || G_Ai_RosterInGame(entry) ||
        !G_Ai_SeatSuits(cl, entry) ||
        !(*draw.aces ? G_Ai_Lists(draw.aces, entry->name) : G_Ai_RosterFlies(entry, team))) {
      continue;
    }

    char choices[MAX_INFO_STRING_VALUE];
    const int32_t liveried = G_Ai_Liveried(entry, team, choices, sizeof(choices))
                                 ? 1 + !G_Ai_SchemeTaken(entry, team, choices)
                                 : 0;

    // each of its kind is as likely as another
    if (RandomRangeu(0, ++count[liveried]) == 0) {
      pick[liveried] = entry;
    }
  }

  return pick[2] ?: pick[1] ?: pick[0];
}

/**
 * @return True if the next AI player of the team is to be an ace, a named pilot, one of no group: roughly one
 * in eight of a team's is, and a team has one at least.
 */
static bool G_Ai_WantsAce(const GameTeam *team) {

  // counting the one that is drawn
  int32_t pilots = 1, aces = 0;

  G_ForEachClient(cl, {
    if (cl->ai && cl->ai->roster && G_TeamByName(cl->ai->roster->team) == team) {
      pilots++;
      aces += !*cl->ai->roster->group;
    }
  });

  return aces < Maxi(1, (pilots + 4) / 8);
}

/**
 * @return An airman of the team's that is not in the game, at random: of a group that the level's `airmen`
 * names, or, where none of those is free, of any; or NULL if the team has none free.
 */
static const GameAiRoster *G_Ai_Airman(const GameTeam *team) {

  const GameAiRoster *ours = NULL, *other = NULL;
  uint32_t numOurs = 0, numOthers = 0;

  for (uint32_t i = 0; i < G_Ai_RosterCount(); i++) {
    const GameAiRoster *entry = G_Ai_RosterAt(i);

    if (!*entry->group || G_TeamByName(entry->team) != team || !G_Ai_IsAllowed(entry) || G_Ai_RosterInGame(entry)) {
      continue;
    }

    // each of the free is as likely as another
    if (G_Ai_Lists(draw.airmen, entry->group)) {
      if (RandomRangeu(0, ++numOurs) == 0) {
        ours = entry;
      }
    } else if (RandomRangeu(0, ++numOthers) == 0) {
      other = entry;
    }
  }

  return ours ?: other;
}

/**
 * @see g_aces.h
 */
const GameAiRoster *G_Ai_DrawRoster_Aces(const GameClient *cl, const GameTeam *team, char *info) {

  const GameTeam *wanted = gameLevel.teams ? (team ?: G_SmallestTeam()) : NULL;
  if (!wanted) {
    return gamePrevious.DrawRoster(cl, team, info);
  }

  // the named pilots who fly already, as those that a player or the level names, count as the team's aces; a
  // mission draws none, as its flights name its aces
  const GameAiRoster *entry = !G_MissionTeam() && G_Ai_WantsAce(wanted) ? G_Ai_ChooseAce(cl, wanted) : NULL;

  entry = entry ?: G_Ai_Airman(wanted);
  if (!entry) {
    return gamePrevious.DrawRoster(cl, team, info);
  }

  G_Ai_GetRosterInfo(cl, entry, info);

  // an ace flies their own livery, and so spawns at a field that keeps an aircraft of it
  char choices[MAX_INFO_STRING_VALUE];
  if (!*entry->group && G_Ai_Liveried(entry, wanted, choices, sizeof(choices))) {
    InfoString_Set(info, "aircraft", choices);
  }

  return entry;
}

/**
 * @brief How often, in milliseconds, the bot profile records a bot's take-off, and for how long after it
 * lifts off at the most.
 */
#define G_AI_ROLL_MILLIS 250
#define G_AI_CLIMB_OUT_MILLIS 30000

/**
 * @brief Records a bot's take-off from a field in the bot profile: its roll along the ground, and its
 * climb out once it lifts off, until it has climbed out, or for G_AI_CLIMB_OUT_MILLIS, each
 * G_AI_ROLL_MILLIS, as a ROLL event, with
 * whether it is on the ground and its height above it, its ground speed, airspeed and climb, its heading,
 * its track over the ground and the course that it steers for, in degrees, its attitude, how fast its nose
 * swings, in degrees a second, the wind from ahead and from its left, and its controls; and its lift-off,
 * as a LIFTOFF event, with how long and how far it rolled, and how fast it flew. A spawn in the air
 * records neither.
 */
static void G_Ai_ProfileRoll(const GameClient *cl, GameAiPilot *p, const PMoveControls *controls, const Vec3 direction,
                             const Vec3 wind) {

  const PMoveState *s = &cl->ps.pmState;

  if (!G_Ai_Profile_Recording() || p->airborne || (s->flags & PMF_TIME_TELEPORT)) {
    return;
  }

  const bool ground = s->flags & PMF_ON_GROUND;
  const Vec3 origin = cl->entity->s.origin;
  const Vec3 air = Vec3_Subtract(s->velocity, wind);

  if (ground) {
    p->rolled = true;
  } else if (!p->rolled) {
    p->airborne = true;
    return;
  } else if (!p->liftoff) {
    p->liftoff = gameLevel.time ?: 1;
    G_Ai_Profile_Event(cl->ps.client, "LIFTOFF", "millis=%u distance=%d speed=%.1f air=%.1f", gameLevel.time - p->spawned,
                       (int32_t) Vec2_Distance(Vec3_XY(origin), Vec3_XY(p->origin)), Vec3_Length(s->velocity), Vec3_Length(air));
  } else if (Vec3_Equal(p->runway, Vec3_Zero()) || gameLevel.time - p->liftoff > G_AI_CLIMB_OUT_MILLIS) {
    p->airborne = true;
    return;
  }

  if (p->rollTime && gameLevel.time - p->rollTime < G_AI_ROLL_MILLIS) {
    return;
  }
  p->rollTime = gameLevel.time ?: 1;

  Vec3 forward, right, up;
  Vec3_Vectors(s->viewAngles, &forward, &right, &up);

  const float height = G_Ai_Height(cl);

  G_Ai_Profile_Event(cl->ps.client, "ROLL", "pos=%d,%d,%d ground=%d height=%.1f speed=%.1f air=%.1f climb=%.1f yaw=%d track=%d "
                     "steer=%d pitch=%.1f roll=%.1f swing=%.1f headwind=%.1f crosswind=%.1f throttle=%.2f rudder=%.2f "
                     "elevator=%.2f aileron=%.2f", (int32_t) origin.x, (int32_t) origin.y, (int32_t) origin.z, ground, height,
                     Vec3_Length(s->velocity), Vec3_Length(air), s->velocity.z, (int32_t) Degrees(atan2f(forward.y, forward.x)),
                     (int32_t) Degrees(atan2f(s->velocity.y, s->velocity.x)), (int32_t) Degrees(atan2f(direction.y, direction.x)),
                     Pm_Pitch(forward), Pm_Roll(right, up), Degrees(s->angularVelocity.y), -Vec3_Dot(wind, forward),
                     Vec3_Dot(wind, right), controls->throttle, controls->rudder, controls->elevator, controls->aileron);
}

/**
 * @brief Rotates the direction about the vertical, leaving its climb as it is.
 */
static Vec3 G_Ai_Yaw(const Vec3 direction, float radians) {

  const float c = cosf(radians), s = sinf(radians);

  return MakeVec3(direction.x * c - direction.y * s, direction.x * s + direction.y * c, direction.z);
}

/**
 * @brief Flies the bot by the clouds, after it has decided. A bot does not see through a cloud, nor hunt
 * in one: it holds its fire. It skirts the clouds on its way, turning from one that lies ahead, to the
 * side that it turned to before, and it flies into one only to hide, when it has been hit, in the nearest
 * within reach. And in a cloud, it loses its bearings, as a pilot without instruments did: the longer it
 * is there, the further it wanders from its course, its nose falling as it does.
 * @see g_aces.h
 */
void G_Ai_Clouds(const GameClient *cl, GameAiPilot *p) {

  const Vec3 origin = cl->entity->s.origin;
  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  // a bot hit counts itself attacked for a while
  const float soundness = cl->entity->health / Maxf(cl->entity->maxHealth, 1.f) + s->engine + s->airframe;
  if (soundness < p->soundness - .001f && gameLevel.time >= p->hideReady) {
    bool chased = false;
    G_ForEachClient(other, {
      chased = chased || (!G_OnSameTeam(cl, other) && G_Ai_IsAirborne(other) && G_Ai_Aircraft(other)->numGuns > 0 &&
                          Vec3_Distance(origin, other->entity->s.origin) < doctrine.cloudChase);
    });
    if (chased) {
      p->attackedUntil = gameLevel.time + doctrine.cloudHideMillis;
      p->hideReady = p->attackedUntil + doctrine.cloudHideCooldown;
    }
  }
  p->soundness = soundness;

  const bool inside = G_CloudDensity(origin) > doctrine.cloudInside;
  if (inside) {
    if (!p->cloudSince) {
      p->cloudSince = gameLevel.time ?: 1;
      G_Ai_Profile_Event(cl->ps.client, "CLOUD", "event=enter hiding=%d", p->attackedUntil > gameLevel.time);
    }
    p->fire = false;
    p->bomb = false;
  } else {
    if (p->cloudSince) {
      G_Ai_Profile_Event(cl->ps.client, "CLOUD", "event=leave millis=%u", gameLevel.time - p->cloudSince);
    }
    p->cloudSince = 0;
  }

  Vec3 direction = p->direction;
  if (Vec3_Length(direction) < .01f) {
    return;
  }
  direction = Vec3_Normalize(direction);

  // a wingman follows its leader, wherever it flies
  const bool follows = p->leader != NULL;

  Vec3 heart;
  if (p->attackedUntil > gameLevel.time && !follows && G_CloudNear(origin, doctrine.cloudHideRange, &heart)) {

    // hit and chased, it makes for the cloud, flat out, level or climbing, for a few seconds
    if (!inside) {
      Vec3 toward = Vec3_Normalize(Vec3_Subtract(heart, origin));
      toward.z = Clampf(toward.z, -.3f, .5f);
      p->direction = Vec3_Normalize(toward);
      p->throttle = 1.f;
    }
  } else if (!follows) {

    // otherwise it keeps clear, and out of a cloud that it is in, the shortest way
    const float depth = G_CloudDepth(origin, Vec3_Fmaf(origin, doctrine.cloudLook, direction));
    if (depth > (inside ? 0.f : doctrine.cloudDepth)) {

      static const float turns[] = { 20.f, 40.f, 60.f, 90.f, 120.f, 150.f, 180.f };

      const float side = p->cloudSide != 0.f ? p->cloudSide : (cl->ps.client & 1 ? 1.f : -1.f);
      float least = depth;
      Vec3 best = direction;

      for (size_t i = 0; i < lengthof(turns) && least > 0.f; i++) {
        for (int32_t j = 0; j < 2; j++) {
          const float turn = Radians(turns[i]) * (j ? -side : side);
          const Vec3 course = G_Ai_Yaw(direction, turn);
          const float d = G_CloudDepth(origin, Vec3_Fmaf(origin, doctrine.cloudLook, course));
          if (d < least) {
            least = d;
            best = course;
            p->cloudSide = turn < 0.f ? -1.f : 1.f;
          }
          if (d < 1.f) {
            break;
          }
        }
        if (least < 1.f) {
          break;
        }
      }

      if (least < depth) {
        p->direction = best;
        p->fire = false;
      }
    }
  }

  // lost in a cloud, it wanders off its course, and goes down by the nose, as long as it is high enough
  // to do it
  if (inside) {
    const float lost = Clampf01((gameLevel.time - p->cloudSince) / (float) doctrine.cloudLoseMillis);
    const float t = gameLevel.time * .001f, phase = cl->ps.client * 1.7f;
    const float wander = sinf(t * .9f + phase) * .6f + sinf(t * 2.3f + 2.f * phase) * .4f;

    const float height = G_Ai_Height(cl);

    if (height > doctrine.cloudHeight) {
      Vec3 lose = G_Ai_Yaw(p->direction, lost * Radians(doctrine.cloudYaw) * wander);
      lose.z -= lost * sinf(Radians(doctrine.cloudPitch)) * (.5f + .5f * sinf(t * .7f + phase));
      p->direction = Vec3_Normalize(lose);
    }
  }
}

/**
 * @brief Fills an airship's cells, as it sets out, so that its helmsman holds it at the height that its route first flies
 * at: below the height that its gas carries it to, it can not be held far.
 */
static void G_Ai_FillAirship(const GameClient *cl, const PMoveAircraft *a, float height) {

  const float mass = cl->ps.stats[STAT_MASS] * PM_AIRSHIP_MASS_UNIT;
  const float full = Pm_AirshipHeight(a, mass, 1.f);

  if (height + doctrine.airshipBelow < full) {
    // the gas that carries it to a height is less, by the air's thinning there, than what carries it to a higher one
    gameAircraft[cl->ps.client].hull.leaked = 1.f - expf((height + doctrine.airshipBelow - full) / 9500.f);
  }
}

/**
 * @brief Flies an airship as its helmsman does, by `Pm_AirshipCourse`: toward the place that its flight's route takes it
 * to, at the height where its gas holds it, and at its cruising speed. Over a bombing waypoint, it releases a stick
 * while its bombs would fall within the waypoint's radius. It has no stick, no guns of its own to point, and nothing to
 * avoid or to dive from.
 */
static void G_Ai_FlyAirship(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a, PMoveCmd *cmd) {

  const GameAircraftState *s = &gameAircraft[cl->ps.client];
  const Vec3 origin = cl->entity->s.origin;

  // where its route takes it, or with none, straight on
  Vec3 point = Vec3_Fmaf(origin, 1000.f, G_Ai_Forward(cl));
  float altitude = origin.z;
  bool bomb;
  const bool routed = G_Flight_Leg(cl, &point, &altitude, &bomb);

  if (!p->flying) {
    *p = (GameAiPilot) { .flying = true };
    if (routed) {
      G_Ai_FillAirship(cl, a, altitude);
    }
  }

  const float mass = cl->ps.stats[STAT_MASS] * PM_AIRSHIP_MASS_UNIT;
  const float gas = G_AirshipGas(&s->hull);
  const float height = Pm_AirshipHeight(a, mass, gas) - doctrine.airshipBelow;

  PMoveControls controls;
  Pm_AirshipCourse(a, &cl->ps.pmState, mass, gas, Vec3_Subtract(point, origin), G_WindAt(origin), height,
                   doctrine.airshipSpeed * a->maxSpeed, &controls);
  Pm_EncodeControls(&controls, cmd);
  G_SetSwitches(cl, true, false);

  const GameInfoFlight *flight = G_Flight(cl);
  const GameWaypoint *waypoint = flight ? G_Flight_Waypoint(flight) : NULL;

  Vec3 impact;
  if (waypoint && (waypoint->flags & G_WAYPOINT_BOMB) && cl->inventory[AMMO_BOMBS] > 0 && s->bombTime <= gameLevel.time &&
      !(cl->buttons & BUTTON_ATTACK3) && G_BombImpact(cl, &impact) &&
      Vec2_Distance(Vec3_XY(impact), Vec3_XY(waypoint->origin)) < waypoint->radius) {
    cmd->buttons |= BUTTON_ATTACK3;
    G_Ai_Profile_Event(cl->ps.client, "BOMB", "piece=-1 along=0 across=%.1f height=%d",
                       Vec2_Distance(Vec3_XY(impact), Vec3_XY(waypoint->origin)), (int32_t) (origin.z - waypoint->origin.z));
  }
}

/**
 * @return The enemy fighter that has the bot in its sights, or NULL: the nearest armed enemy aircraft that
 * the bot sees within the panic range, behind it, with its nose on it.
 */
static const GameClient *G_Ai_Hunter(const GameClient *cl) {

  const GameClient *hunter = NULL;
  float nearest = doctrine.panicRange;

  const Vec3 forward = G_Ai_Forward(cl);

  G_ForEachClient(other, {
    if (other == cl || G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other) || G_Ai_Aircraft(other)->numGuns == 0) {
      continue;
    }

    const Vec3 to = Vec3_Subtract(cl->entity->s.origin, other->entity->s.origin);
    const float distance = Vec3_Length(to);
    if (distance >= nearest || !G_Ai_Sees(cl, other)) {
      continue;
    }

    // it lies behind the bot, and points its nose at it
    const Vec3 dir = Vec3_Scale(to, 1.f / Maxf(distance, 1.f));
    if (Vec3_Dot(dir, forward) < 0.f) {
      continue;
    }

    if (Vec3_Dot(dir, G_Ai_Forward(other)) > doctrine.panicAim) {
      nearest = distance;
      hunter = other;
    }
  });

  return hunter;
}

/**
 * @return The handling that the bot flies its aircraft with, from 0, a novice's, to 1, an ace's: its skill's,
 * but an ace's wherever it is near the ground, with the ground ahead, or coming in to land, whose room was
 * tuned for the best that its aircraft does.
 */
static float G_Ai_Handling(const GameClient *cl, const GameAiPilot *p) {

  // a pilot at the skill that flies it as well as it can be flown always does, and need look no further
  if (G_Ai_Skill(cl) >= doctrine.handlingSkill) {
    return 1.f;
  }

  if (p->landing != G_AI_LANDING_NONE || (cl->ps.pmState.flags & PMF_ON_GROUND) || p->rolling ||
      G_Ai_Height(cl) < doctrine.carefulHeight) {
    return 1.f;
  }

  const Vec3 origin = cl->entity->s.origin, ahead = Vec3_Fmaf(origin, doctrine.lookAhead, cl->ps.pmState.velocity);
  if (gi.Trace(origin, ahead, Box3_Expand(Box3_Zero(), 3.f), cl->entity, G_AI_GROUND).fraction < 1.f ||
      G_Ai_TreesAhead(origin, ahead)) {
    return 1.f;
  }

  return Clampf01(G_Ai_Skill(cl) / doctrine.handlingSkill);
}

/**
 * @return How far a frightened pilot hauls the stick back, from 0 to 1: a fighter's pilot, below the skill
 * that keeps a head, with an enemy on its tail, high above the ground, may panic, as often as its skill is
 * low, and holds the stick back for a moment, which stalls it and may spin it.
 */
static float G_Ai_Panic(const GameClient *cl, GameAiPilot *p) {

  if (gameLevel.time < p->panicUntil) {
    return 1.f;
  }

  if (gameLevel.time < p->panicCheck || (cl->ps.pmState.flags & PMF_ON_GROUND) || p->landing != G_AI_LANDING_NONE ||
      G_Ai_Aircraft(cl)->numGuns == 0) {
    return 0.f;
  }

  p->panicCheck = gameLevel.time + 250;

  const float skill = G_Ai_Skill(cl);
  if (skill >= doctrine.panicSkill || !G_Ai_Hunter(cl) || G_Ai_Height(cl) < doctrine.panicHeight) {
    return 0.f;
  }

  if (Randomf() < .25f * doctrine.panicRate * (1.f - skill / doctrine.panicSkill)) {
    p->panicUntil = gameLevel.time + doctrine.panicMillis;
    G_Ai_Profile_Event(cl->ps.client, "PANIC", "skill=%.2f height=%d", skill, (int32_t) G_Ai_Height(cl));
    return 1.f;
  }

  return 0.f;
}

/**
 * @return The furthest, in radians, that the pilot of the bot's aircraft banks it, or 0 for as far as its
 * aircraft takes: an aircraft with a crew is not thrown about as a scout is, and the more of them it carries
 * the gentler it is flown. A single-seater's pilot is not limited, nor is a heavy fighter's, which is flown as
 * one, nor an airship's, which does not bank, nor any pilot's turning from the ground ahead, which no crew's
 * limit may cost it: a Gotha limited to 45 degrees there flew into the hills that it cleared before. The limit
 * is the wider when the pilot is pressed, turning from another aircraft or with an enemy on its tail: it may not
 * turn gently from them.
 */
static float G_Ai_CrewBank(const GameClient *cl, const GameAiPilot *p) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);
  if (a->airship || !G_Ai_IsCrewed(cl) || p->clearing) {
    return 0.f;
  }

  const bool pressed = p->urgent || G_Ai_Hunter(cl);
  if (a->numSeats > 2) {
    return Radians(pressed ? doctrine.bomberPressedBank : doctrine.bomberBank);
  }

  return Radians(pressed ? doctrine.twoSeatPressedBank : doctrine.twoSeatBank);
}

/**
 * @brief A fighter that an enemy attacks, by hitting it or by coming onto its tail, lets its bombs go, all of
 * them, one release after another, to fight the lighter and the nimbler. It holds them over its own side of the
 * lines, where they would fall among its own, and near the ground.
 * @return True if the bot releases a bomb.
 */
static bool G_Ai_Jettison(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a) {

  // a fighter is flown by one man, with guns of his own: a two-seater's bombs, and a bomber's, are what it flies
  // to drop
  if (a->numGuns == 0 || a->numMounts > 0 || cl->inventory[AMMO_BOMBS] < 1 || (cl->ps.pmState.flags & PMF_ON_GROUND)) {
    return false;
  }

  if (!p->jettison) {
    const bool hit = Pm_MostDamage(gameAircraft[cl->ps.client].damage, MAX_CLIENTS) >= 0;
    if (!hit && !G_Ai_Hunter(cl)) {
      return false;
    }

    p->jettison = true;
    G_Ai_Profile_Event(cl->ps.client, "JETTISON", "bombs=%d hit=%d", cl->inventory[AMMO_BOMBS], hit);
  }

  const bool home = cl->persistent.team && G_GroundTeam(cl->entity->s.origin) == cl->persistent.team->id + 1;

  return !home && G_Ai_Height(cl) >= doctrine.jettisonHeight;
}

/**
 * @see g_aces.h
 */
void G_Ai_PrepareCommand_Aces(GameClient *cl, PMoveCmd *cmd) {

  GameAiPilot *p = &gamePilots[cl->ps.client];

  // it keeps nothing of the life that has ended, so that no teammate counts on it while it waits for the next
  if (cl->entity->dead) {
    G_Ai_EndStrike(cl, p);
    *p = (GameAiPilot) { 0 };

    // an airship brought down is lost, and asks for no other, as neither a crew of a flight of a single life does,
    // nor one brought down after its flight came home
    const GameInfoFlight *flight = G_Flight(cl);
    if ((gameLevel.frameNum & 1) && !Pm_Aircraft(gameAircraft[cl->ps.client].index)->airship &&
        !(flight && flight->singleLife) && !G_Flight_IsHome(cl)) {
      cmd->buttons = BUTTON_ATTACK;
    }
    return;
  }

  if (cl->ps.pmState.type != PM_NORMAL) {
    return;
  }

  const GameAircraftState *s = &gameAircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  // an airship is flown by its helmsman, and none of a pilot's ways are its own
  if (a->airship) {
    G_Ai_FlyAirship(cl, p, a, cmd);
    return;
  }

  // a new life begins with nothing of the last: its take-off, its strike and its sortie, and its nature
  if (!p->flying) {
    *p = (GameAiPilot) { .flying = true };
    p->spawned = gameLevel.time;
    p->origin = cl->entity->s.origin;
    p->spacing = RandomRangef(.9f, 1.3f);
    p->independence = RandomRangef(0.f, 1.f);
    p->abreast = RandomRangef(0.f, 1.f) < .3f;

    // it cruises where it likes in the band, if its aircraft climbs there, and else as high as it does
    const float climb = Minf(doctrine.ceilingClimb, doctrine.ceilingShare * a->climbRate);
    p->cruise = Minf(RandomRangef(doctrine.cruiseLow, doctrine.cruiseHigh), Pm_Ceiling(a, doctrine.climbThrottle, climb));
  }

  // the moment it lifts off, it decides again: the course that it steered on its wheels is a degree or
  // two from the way that its nose points, and flown in the air for a moment, it banks for it, its
  // wingtip near the ground
  const bool lifting = !Vec3_Equal(p->runway, Vec3_Zero()) && p->rolling &&
    !(cl->ps.pmState.flags & (PMF_ON_GROUND | PMF_TIME_TELEPORT));

  if (gameLevel.time >= p->nextDecision || lifting) {
    G_Ai_Decide(cl, p, a);

    // it banks no further than its crew's limit, or the ground's, whichever is the less
    const float crewBank = G_Ai_CrewBank(cl, p);
    if (crewBank > 0.f && (p->bankLimit <= 0.f || crewBank < p->bankLimit)) {
      p->bankLimit = crewBank;
    }

    if (!(cl->ps.pmState.flags & PMF_ON_GROUND) && Vec3_Equal(p->runway, Vec3_Zero())) {
      G_Ai_Clouds(cl, p);
    }

    p->nextDecision = gameLevel.time + doctrine.decisionMillis;
  }

  const float middle = .5f * (a->temperatureMin + a->temperatureMax);
  const float range = a->temperatureMax - a->temperatureMin;

  PMoveControls controls = {
    .throttle = p->throttle,
    .mixture = Pm_IdealMixture(a, cl->entity->s.origin.z),
    .radiator = Clampf(.5f + 2.f * (s->temperature - middle) / range, 0.f, 1.f),
  };

  // an engine without a radiator is kept in its band by its mixture: leaned a little, short of wearing
  // it, it burns hotter, and richened, cooler
  if (a->engine != PM_ENGINE_INLINE) {
    controls.mixture += Clampf(2.f * doctrine.mixtureTrim * (s->temperature - middle) / range, -doctrine.mixtureLean, doctrine.mixtureRich);
  }

  // on its wheels and not landing, it takes off: one that touches down on its final may bounce before it next
  // decides, and given full throttle then, it slid on along its field, touching and bouncing, without stopping
  if ((cl->ps.pmState.flags & PMF_ON_GROUND) && p->landing < G_AI_LANDING_FINAL) {
    controls.throttle = 1.f;
  }

  // it flies by the air and navigates by the ground: toward a place it crabs into the wind, and at a
  // target it points its guns, whose bullets the wind does not carry, straight at the lead. Taking off,
  // it does not crab: on its wheels it goes where it points, and at a walking pace, a crosswind of any
  // strength would turn it nearly across its way; and climbing out into a headwind, the crab would lower
  // its nose, which it holds up off the ground, by a degree or two
  const Vec3 wind = G_WindAt(cl->entity->s.origin);
  const float airspeed = Vec3_Length(Vec3_Subtract(cl->ps.pmState.velocity, wind));
  Vec3 direction = p->direction;
  if (!p->aiming && Vec3_Equal(p->runway, Vec3_Zero()) && !(cl->ps.pmState.flags & PMF_ON_GROUND)) {
    direction = Pm_CrabCourse(direction, wind, airspeed);
  }

  // whatever it is about, it eases its engine as its airspeed nears the most that its surfaces stand: a heavy
  // one, easing down to its cruising altitude at full throttle, passed it, and fluttered its controls away
  controls.throttle = Minf(controls.throttle, 1.f - Clampf01((airspeed / a->vne - doctrine.diveSpeed) /
                                                             (1.f - doctrine.diveSpeed)));

  // on its wheels, its runway is laid into the wind already, which Pm_FlyTowardInWind would turn it into
  // again, as far as its field allowed or not, were it given it there; and as it rolls out, it keeps to its field's
  // line, which it left crabbing into a wind from the side
  const bool rolling = cl->ps.pmState.flags & PMF_ON_GROUND;
  const bool onLine = !Vec3_Equal(p->runway, Vec3_Zero()) || p->landing >= G_AI_LANDING_FINAL;
  const float panic = G_Ai_Panic(cl, p);
  Pm_FlyTowardInBank(a, &cl->ps.pmState, direction, rolling && onLine ? Vec3_Zero() : wind, p->bankLimit,
                     G_Ai_Handling(cl, p), panic, &controls);

  // coming down to land, it pulls a damaged elevator further for the same turn of its nose, as a pilot does:
  // left as it was, an elevator half shot away could not raise the nose to break its fall as it flared
  if (p->landing == G_AI_LANDING_FINAL && !rolling) {
    controls.elevator = Clampf(controls.elevator / Maxf(gameAircraft[cl->ps.client].elevator, .25f), -1.f, 1.f);
  }

  // on its wheels, it holds its wings level with its ailerons, which Pm_FlyTowardInWind centres
  // there: at a walking pace they do nothing, but at its flying speed, as it bounces back onto its
  // wheels on lifting off, the torque or a gust drops a wing, and a bomber's tip is in the ground within
  // a few degrees of bank
  if (cl->ps.pmState.flags & PMF_ON_GROUND) {
    Vec3 right, up;
    Vec3_Vectors(cl->ps.pmState.viewAngles, NULL, &right, &up);

    const float roll = Pm_Roll(right, up);
    controls.aileron = Clampf(-roll / (a->rollRate * doctrine.wingsLevel) -
                              cl->ps.pmState.angularVelocity.z / Radians(a->rollRate), -1.f, 1.f);

    // and it holds the stick centred, its tail up, until it has the speed to fly with a margin, and
    // only then draws it back: held back from the first, it flew off at the least speed that its wing
    // lifted it at, its nose high, where its ailerons could not hold up a wing that dropped
    if (airspeed < doctrine.rotateSpeed * a->stallSpeed) {
      controls.elevator = 0.f;
    }
  }

  // in a spin, it does as a pilot does, until it flies again: it closes the throttle, and puts the
  // rudder full against the spin, which unwinds it, and the stick forward, which brings down the nose
  // that the spin holds up as it does; merely stalled, the auto-level flies it out
  if (cl->ps.pmState.flags & PMF_SPINNING) {
    controls.throttle = 0.f;
    controls.rudder = (cl->ps.pmState.flags & PMF_SPIN_RIGHT) ? -1.f : 1.f;
    controls.elevator = -1.f;
    controls.aileron = 0.f;
  }

  G_Ai_ProfileRoll(cl, p, &controls, direction, wind);

  // its hand and foot move the controls across their travel, and do not flick them
  Pm_SlewControls(&controls, &gameAircraft[cl->ps.client].controls, cmd->msec / 1000.f);

  Pm_EncodeControls(&controls, cmd);

  // it looks at an enemy close by, or else at what it attacks, which its head shows
  const GameClient *threat = G_Ai_Threat(cl);
  const GameEntity *seen = threat ? threat->entity : p->target;
  cmd->muzzle = seen ? Pm_LookPoint(Vec3_Subtract(seen->s.origin, cl->entity->s.origin)) : Vec3_Zero();

  // a bot never switches its magnetos off: it starts its engine by opening the throttle; and it
  // engages the auto-level while it is stalled, short of a spin, and not in a panic, which holds the
  // stick back through the stall
  const bool stalled = (cl->ps.pmState.flags & PMF_STALLED) && !(cl->ps.pmState.flags & PMF_SPINNING) && panic == 0.f;
  G_SetSwitches(cl, true, stalled);

  if (p->fire) {
    cmd->buttons |= BUTTON_ATTACK;
  }

  if (G_Ai_Jettison(cl, p, a)) {
    p->bomb = true;
  }

  // a bomb is released by a press of its button, which the command after lets go of
  if (p->bomb && !(cl->buttons & BUTTON_ATTACK3)) {
    cmd->buttons |= BUTTON_ATTACK3;
    p->bomb = false;
  }
}

/**
 * @brief How near two aircraft come for the bot profile to follow their pass, and how many passes it
 * follows at once.
 */
#define G_AI_PASS_RANGE 400.f
#define G_AI_MAX_PASSES 128

/**
 * @brief A pass that the profile follows: two aircraft within range of each other, and the nearest
 * that they came.
 */
typedef struct {
  int32_t a, b;
  float closest, closing;
  bool died;
} GameAiPass;

/**
 * @return True if the client's aircraft is in the air, alive or a wreck still falling: a wreck is struck.
 */
static bool G_Ai_Aloft(const GameClient *cl) {
  return cl->inUse && cl->entity && cl->entity->inUse && cl->ps.pmState.type == PM_NORMAL &&
    !(cl->ps.pmState.flags & (PMF_ON_GROUND | PMF_CRASHED));
}

/**
 * @brief What G_Ai_ProfilePasses follows: the passes under way, and where each client was.
 */
static struct {
  GameAiPass passes[G_AI_MAX_PASSES];
  int32_t numPasses;
  Vec3 last[MAX_CLIENTS];
  bool had[MAX_CLIENTS];
} follow;

/**
 * @see g_aces.h
 */
void G_Ai_ProfilePasses(void) {

  if (!G_Ai_Profile_Recording()) {
    return;
  }

  // a client that has gone leaves no position behind to be compared with when its slot is taken again, and
  // no pass that it began: its aircraft is not there to report one
  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    if (!ge.clients[i]->inUse) {
      follow.had[i] = false;
      for (int32_t k = follow.numPasses - 1; k >= 0; k--) {
        if (follow.passes[k].a == i) {
          follow.passes[k] = follow.passes[--follow.numPasses];
        }
      }
    }
  }

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *a = ge.clients[i];
    if (!a->inUse) {
      continue;
    }

    for (int32_t j = i + 1; j < sv_maxClients->integer; j++) {
      const GameClient *b = ge.clients[j];

      GameAiPass *pass = NULL;
      for (int32_t k = 0; k < follow.numPasses; k++) {
        if (follow.passes[k].a == i && follow.passes[k].b == j) {
          pass = &follow.passes[k];
          break;
        }
      }

      const bool both = b->inUse && G_Ai_Aloft(a) && G_Ai_Aloft(b) && follow.had[i] && follow.had[j];
      const Vec3 now = both ? Vec3_Subtract(b->entity->s.origin, a->entity->s.origin) : Vec3_Zero();
      const Vec3 then = both ? Vec3_Subtract(follow.last[j], follow.last[i]) : Vec3_Zero();

      // the nearest that they came since last frame, along the straight line that they flew between
      const Vec3 step = Vec3_Subtract(now, then);
      const float length = Vec3_Dot(step, step);
      const float u = length > 0.f ? Clampf(-Vec3_Dot(then, step) / length, 0.f, 1.f) : 1.f;
      const float closest = both ? Vec3_Length(Vec3_Fmaf(then, u, step)) : FLT_MAX;

      if (both && closest < G_AI_PASS_RANGE) {
        if (!pass && follow.numPasses < G_AI_MAX_PASSES) {
          pass = &follow.passes[follow.numPasses++];
          *pass = (GameAiPass) { .a = i, .b = j, .closest = FLT_MAX };
        }
        if (pass && closest < pass->closest) {
          pass->closest = closest;
          pass->closing = Vec3_Distance(a->ps.pmState.velocity, b->ps.pmState.velocity);
        }
      }

      // a pass ends when they part, or one is gone: a collision kills both, so a death is a pass's end
      if (pass && (!both || Vec3_Length(now) > G_AI_PASS_RANGE || a->entity->dead || b->entity->dead)) {
        const PMoveAircraft *pa = G_Ai_Aircraft(a), *pb = G_Ai_Aircraft(b);
        G_Ai_Profile_Event(i, "PASS", "other=%d closest=%.1f closing=%d span=%.1f reach=%.1f same=%d bots=%d died=%d", j,
                           pass->closest, (int32_t) pass->closing, Maxf(Pm_Wingspan(pa), Pm_Wingspan(pb)),
                           .5f * (pa->radius + pb->radius), G_OnSameTeam(a, b), a->ai && b->ai,
                           !both || a->entity->dead || b->entity->dead);
        *pass = follow.passes[--follow.numPasses];
      }
    }
  }

  G_ForEachClient(cl, {
    follow.had[cl->ps.client] = G_Ai_Aloft(cl);
    if (follow.had[cl->ps.client]) {
      follow.last[cl->ps.client] = cl->entity->s.origin;
    }
  });
}

/**
 * @see g_aces.h
 */
void G_Ai_ClearLevel(void) {

  memset(&levelEdge, 0, sizeof(levelEdge));

  memset(objectives, 0, sizeof(objectives));
  objectivesTime = UINT32_MAX;

  memset(&flares, 0, sizeof(flares));
  flares.time = UINT32_MAX;

  memset(&signs, 0, sizeof(signs));

  memset(&follow, 0, sizeof(follow));
}
