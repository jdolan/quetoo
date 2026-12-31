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

#include "g_local.h"
#include "g_aces_flight.h"
#include "bg_clouds.h"
#include "bg_vehicle.h"
#include "bg_vegetation.h"

/**
 * @file
 * @brief Aces reads a unit as a metre, and its players fly aircraft. The flight model is the
 * movement's; the server keeps the rest of the aircraft: its engine, which it runs each command, the
 * health of its control surfaces, and whether it has crashed. The statistics carry them to the
 * movement and to the client.
 * @details What the files of the aces game share: `g_module.c` installs the hooks, and each
 * `g_aces_<topic>.c` keeps a subject of its own, which its brief describes: the aerodromes, the
 * aircraft, its engine, the damage it takes, its weapons, the balloons, the bots, the wrecks, the
 * objectives, the level and the clients.
 */

/**
 * @brief The points a pilot scores for an aircraft they did the most damage to, which they are
 * credited with downing however it came down, and for one they did less damage to, an assist.
 */
#define G_KILL_POINTS 5
#define G_ASSIST_POINTS 1

/**
 * @brief The damage, in points, that the pilot who did an aircraft the most must have done it, from when it
 * spawned until it was destroyed, to be credited with downing it. A bullet does 10. With less than that done
 * by any pilot, a crash or a collision, or a death by fire, is nobody's kill, and costs its pilot a frag.
 */
#define G_KILL_DAMAGE 40.f

/**
 * @brief How long, in milliseconds, after two aircraft collide a death by crashing is a death of the collision:
 * what it broke away falls all the way to the ground.
 */
#define G_COLLISION_FATAL 30000

/**
 * @brief The structures an airframe breaks up into: the left wings, the right wings and the tail.
 */
#define G_NUM_STRUCTURES 3

/**
 * @brief How quickly the eye of a machine gun's crew follows their target's change of course, as a share of
 * the difference each second; and how quickly their tracer walks off what they misjudge, each round.
 */
#define G_BURST_EYE 1.6f
#define G_BURST_WALK .94f

/**
 * @brief How far past their range, as a share, a machine gun's crew follow a target that they have begun a
 * burst at.
 */
#define G_BURST_FOLLOW 1.15f

/**
 * @brief A machine gun's burst, as its crew aim it: a gunner's in the air, or a nest's on the ground.
 */
typedef struct {
  /**
   * @brief The rounds left in it: 0 between bursts.
   */
  int32_t rounds;

  /**
   * @brief Their error in it, in radians: to the right of their aim, and above it.
   */
  float errorRight, errorUp;

  /**
   * @brief What they make of their target's velocity, which lags what it is, as their eye does, and by how
   * much, as a share, they misjudge its speed in it.
   */
  Vec3 seen;
  float leadScale;
} GameBurst;

/**
 * @brief A gunner at one of an aircraft's flexible guns, who is an AI: whether he lives, the drum
 * in his gun, and what he is doing. The server alone keeps him.
 */
typedef struct {
  /**
   * @brief His health, from `PM_GUNNER_HEALTH`: the bullets that strike him take it. At zero he is
   * dead, and his gun is silent.
   */
  float health;

  /**
   * @brief The rounds left in the drum on his gun, and in all of his others, `PM_GUNNER_ROUNDS` between them as he
   * sets out. With none left, his gun is silent.
   */
  int32_t rounds, spare;

  /**
   * @brief The mount whose gun he serves, of those that he works.
   */
  int32_t mount;

  /**
   * @brief The aircraft or balloon he is engaging, and when he opens fire on it, after his reaction.
   */
  const GameEntity *target;
  uint32_t aimTime;

  /**
   * @brief His burst, when he fires its next round, when he may begin another, and when his drum is changed.
   */
  GameBurst burst;
  uint32_t nextFire, restTime, reloadTime;

  /**
   * @brief The way he faces, in degrees left of the nose, which he turns at `PM_GUNNER_TURN`, and
   * must face to fire.
   */
  float yaw;
} GameGunner;

/**
 * @brief What wears an engine of itself, as opposed to what bullets and fire take from it.
 */
typedef enum {
  G_WEAR_OVERSPEED,
  G_WEAR_HEAT,
  G_WEAR_COLD,
  G_WEAR_LEAN,
  G_WEAR_RICH,
  G_WEAR_DETONATION,
  G_WEAR_CAUSES
} GameEngineWear;

/**
 * @brief The condition of the aircraft a client flies, which the server keeps, and sends in the
 * statistics.
 */
typedef struct {
  int32_t index;
  float rpm;
  float temperature;
  float engine;
  float elevator, ailerons, rudder;
  float fuelBurned;
  float power;

  /**
   * @brief When a mishap on the ground, a wingtip, its fuselage or its propeller against it, last held the aircraft
   * there, which counts as being on it to a bot that has to know whether it is stranded.
   */
  uint32_t mishapTime;

  /** @brief How far, in metres, a wingtip, the fuselage or a propeller has dragged along the ground in this mishap. */
  float scraped;

  /**
   * @brief How far the engine is starved of fuel, from 0, fed, to 1, out of it: how much of what its
   * carburettor holds negative g has carried away from its jet, by `Pm_FuelStarvation`.
   */
  float starved;

  /**
   * @brief What the engine has worn since it spawned, of its whole health, by cause: for the profile, which tells
   * what it wore of itself from what bullets and fire took.
   */
  float worn[G_WEAR_CAUSES];

  /**
   * @brief How long, in seconds, each cause has been wearing the engine without a break: an engine takes no
   * wear from a wrong lever, or from heat or cold, until its cause has shown for G_WEAR_GRACE, long enough for
   * the pilot to see, hear and read it and put it right. It runs back down at the same rate once the cause is
   * gone. Bullets and fire, and an engine over its speed, have none.
   */
  float abused[G_WEAR_CAUSES];

  /**
   * @brief True while the engine burns, the entity that set it alight, and the burns its pilot has
   * taken that do not yet add up to a point of damage.
   */
  bool fire;
  GameEntity *arsonist;
  float burns;

  /**
   * @brief What is left of the airframe, its wings and fuselage, from 1, whole, to 0, broken up.
   */
  float airframe;

  /**
   * @brief The strain that the bullets that struck the airframe put on each structure of it, by the
   * place they struck: the left wings, the right wings and the tail, as `PMoveLostSurfaces` names them,
   * in that order. The airframe breaks up where it was most strained.
   */
  float strain[G_NUM_STRUCTURES];

  /**
   * @brief The structures that have broken away, as `PMoveLostSurfaces`: none while the airframe holds.
   * What is left flies on through the flight model without their lift, control and stability, and
   * its pilot lives, with their own health, until it strikes the ground.
   */
  int32_t broken;

  /**
   * @brief When its pilot, whom a collision has killed, dies: a moment after it, so that everyone
   * sees their aircraft come apart before it is their wreck. 0 while no collision has killed them.
   */
  uint32_t killTime;

  /**
   * @brief The pilot's time aloft, in milliseconds, and their score, as this sortie began, from which what
   * the sortie itself did is told.
   */
  struct {
    uint32_t flightTime;
    int32_t score, objectives, kills, assists;
  } sortie;

  /**
   * @brief The points of damage each other client has done it since it spawned, by their
   * number: its death, however it comes, is credited to the one who did the most, if that is over
   * `G_KILL_DAMAGE`, and an assist to every other. A teammate's damage is not counted.
   */
  float damage[MAX_CLIENTS];

  /**
   * @brief What it last collided with, and when, in game time: the other aircraft's entity, or a balloon's.
   * A pilot who then dies by crashing within `G_COLLISION_FATAL` is told of as a collision's death, if no one is
   * credited with it. None until a collision has cost it something.
   */
  struct {
    const GameEntity *with;
    uint32_t time;
  } collision;

  /**
   * @brief The entity whose damage it took last: if that kills its pilot, the blow that their obituary
   * tells of, which for a gun on the ground is told of by the gun, whoever is credited with their death.
   */
  const GameEntity *blow;

  /**
   * @brief The gunners at its aircraft's mounts.
   */
  GameGunner gunners[MAX_AIRCRAFT_MOUNTS];

  /**
   * @brief Whether the pilot, dead, asked to fly again, from the respawn menu, as soon as they may.
   */
  bool respawn;

  /**
   * @brief Whether the user info being applied asks for another aircraft than the last did, which the
   * pilot is swapped into once it is applied, if cheats allow it; and when they last were, from which
   * its engine settles as an arriving one's does.
   */
  bool swap;
  uint32_t swapTime;

  /**
   * @brief The pilot's controls, as the last of their commands that carried them set them, or as a
   * mechanic leaves them when the aircraft arrives, and whether the engine fires, by the magnetos and
   * the blip switch of that command. A command that carries none, sent before their client knew that
   * they flew, leaves them as they were.
   */
  PMoveControls controls;
  bool ignition;

  /**
   * @brief The pilot's switches, which they set and leave, by `setMagnetos` and `setAutoLevel`, and
   * which `STAT_MAGNETOS` and `STAT_AUTO_LEVEL` carry to the flight model: the magnetos on as a
   * mechanic leaves them for an engine that arrives running, and off for one the pilot must start,
   * and the auto-level released.
   */
  bool magnetos, autoLevel;

  /**
   * @brief When the pilot may next fire a flare, release a bomb, and fire the second guns.
   */
  uint32_t flareTime, bombTime, secondGunTime;

  /**
   * @brief The bombs left to fall in the stick that the pilot released: their salvo, less those already
   * gone.
   */
  int32_t salvo;

  /**
   * @brief The type of the bombs it carries, of the load that it was armed with, which `AMMO_BOMBS`
   * counts; or NULL, for none, whose bombs, if it is given any, are the first type's.
   */
  const PMoveBomb *bomb;

  /**
   * @brief When its guns, or its gunners', last fired, whose flashes give it away at night.
   */
  uint32_t fireTime;

  /**
   * @brief When a searchlight's beam last fell on it.
   */
  uint32_t litTime;

  /**
   * @brief The damage that the aircraft's pilot, engine and airframe have taken since they were last
   * told of it, by `GameDamagePart`, and when the last of it struck: a burst is told of as one.
   */
  float damageReport[3];
  uint32_t damageReportTime;

  /**
   * @brief When it is next seen whether the pilot has left the chart, which they are told of until they return.
   */
  uint32_t offChartTime;

  /**
   * @brief The wakes that each propeller last closed, the newest first, and its running: a wake with no time,
   * `t1` of 0, is none; the newest of a propeller that has begun to run but not yet closed one is a point, at
   * the hub, from which its first runs. They are told again with the next, so that a message lost, or a client
   * that arrives, costs a second at most.
   */
  PMoveWake wakes[MAX_AIRCRAFT_PROPELLERS][2];

  /**
   * @brief An airship's hull: its gas let out, and its sections' heat and burning. Of an aeroplane, nothing.
   */
  GameAirshipHull hull;

  /**
   * @brief The velocity it struck the ground or the world at, in the move that crashed it, which its
   * wreck's crash is thrown by.
   */
  Vec3 impact;
} GameAircraftState;

/**
 * @brief The parts of an aircraft whose damage its pilot is told of: themselves, the engine and the
 * airframe.
 */
typedef enum {
  G_DAMAGE_PILOT,
  G_DAMAGE_ENGINE,
  G_DAMAGE_AIRFRAME,
} GameDamagePart;

/**
 * @brief The stages of a bot's way home to land: none, while it is fit; to where its flight began, to circle there,
 * as its team has no field; to the line of its approach; on its final; rolling out along the ground; and stopped.
 */
typedef enum {
  G_AI_LANDING_NONE,
  G_AI_LANDING_CIRCLE,
  G_AI_LANDING_JOIN,
  G_AI_LANDING_FINAL,
  G_AI_LANDING_ROLLOUT,
  G_AI_LANDING_STOPPED,
} GameAiLanding;

/**
 * @brief The aircraft that each client flies, by their number.
 */
extern GameAircraftState gameAircraft[MAX_CLIENTS];

/**
 * @brief A bot pilot's mind: the aircraft it hunts, where it patrols, and what it last decided; the
 * flight it flies in, as the leader's wingman, or NULL if it leads or flies alone; and its nature,
 * rolled each time it takes off, so that no two fly alike.
 */
typedef struct {
  const GameEntity *target;
  Vec3 waypoint;
  uint32_t nextDecision;
  Vec3 direction;
  float throttle;
  bool fire;

  /**
   * @brief The furthest, in radians, that it banks to fly its direction, low over the ground, or as its crew
   * would, or 0 for as far as it takes: the less of them.
   */
  float bankLimit;

  /**
   * @brief Whether it is turning from another aircraft, which it may not wait to turn gently from; and
   * whether from the ground ahead, which it banks as steeply as its aircraft allows to clear, as it did.
   */
  bool urgent, clearing;

  /**
   * @brief A frightened pilot's panic: the level time, in milliseconds, that it lasts until, and when it
   * next may start, which a novice under an enemy's guns is prone to.
   */
  uint32_t panicUntil, panicCheck;

  /**
   * @brief The leader of the flight the bot is a wingman in, or NULL.
   */
  const GameClient *leader;

  /**
   * @brief How the bot holds its station off its leader.
   */
  PMoveFormation formation;

  /**
   * @brief The altitude, in metres, that the bot climbs to and cruises at while it has nothing to
   * fight, rolled as it takes off, no higher than its aircraft climbs well, and lowered if its engine
   * runs cold there; and how it flies its climb.
   */
  float cruise;
  PMoveClimb climb;

  /**
   * @brief The time the bot took off, and until when it clears an enemy off a teammate's tail.
   */
  uint32_t spawned, rescueUntil;

  /**
   * @brief The objective the bot flies to defend, by its slot, plus one: 0 if it defends none.
   */
  int32_t defend;

  /**
   * @brief The combat air patrol that the bot patrols, with nothing else to do, by its index, plus one:
   * 0 if it patrols none.
   */
  int32_t patrol;

  /**
   * @brief The enemy balloon that the bot hunts, with nothing else to do, by its index, plus one: 0 if it
   * hunts none.
   */
  int32_t hunt;

  /**
   * @brief Whether the bot, with nothing else to do, flies to a sign in the sky that it saw, a fight or a
   * battery's bursts, and where; and when it gave up the last, which it does not set out for again at once.
   */
  bool signing;
  Vec3 sign;
  uint32_t signGone;

  /**
   * @brief The bomber or observation plane that the bot, a flight's leader, escorts, by its client's number,
   * plus one: 0 if it escorts none.
   */
  int32_t escort;

  /**
   * @brief How the bot attacks its target, one that is not an aircraft in flight, or NULL.
   */
  const struct GameAiAttack *attack;

  /**
   * @brief The enemy's artillery piece that the bot strikes, by its index, plus one: 0 if it strikes
   * none, or strikes its leader's; whether it dives on a target on the ground, and whether it has made
   * its pass at a target that is not in flight, and flies out to come round for another; how far off its
   * reckoning of where its bombs will fall is on this pass, and the trim it has learned to put its guns
   * on the piece; and whether it releases a bomb with its next command.
   */
  int32_t strike;
  bool diving, away;
  Vec3 strikeAim, strafeTrim;
  bool bomb;

  /**
   * @brief Whether an enemy has attacked it with bombs aboard, which it then lets go, all of them.
   */
  bool jettison;

  /**
   * @brief The section of an enemy airship's hull that the bot aims at on this pass, where none is hotter.
   */
  int32_t section;

  /**
   * @brief Whether the bot's direction aims its guns, which the wind does not carry, rather than laying
   * a course over the ground, which it crabs into the wind to make good.
   */
  bool aiming;

  /**
   * @brief Until when the bot holds the break that it made away from a collision, and its direction.
   */
  uint32_t breakUntil;
  Vec3 breakDirection;

  /**
   * @brief How the bot's velocity turns, in radians a second about an axis, as its last moves show, which the
   * bots about it read to judge where it will be: the velocity it had, when it had it, and the turn.
   */
  Vec3 lastVelocity, turn;
  uint32_t turnTime;

  /**
   * @brief How the bot fares with the clouds: when it flew into one, or 0 if it is clear of them; the
   * side that it turned to skirt one, which it keeps, rather than dither; how sound it was when it last
   * decided, until when it counts itself pursued and shot at, and so breaks for cover in a cloud, and
   * when it may do so again.
   */
  uint32_t cloudSince, attackedUntil, hideReady;
  float cloudSide, soundness;

  /**
   * @brief Whether the bot has taken off since it last died.
   */
  bool flying;

  /**
   * @brief An observer's sortie, a bot whose aircraft has no guns of its own, and no battery to bomb: the
   * enemy's site that it spots, a battery, a balloon's winch or a field, plus one, or 0; until when it
   * circles over it, once it is there, and until when it may try to get there; and whether it is on its way
   * home, its work done.
   */
  int32_t spot;
  uint32_t spotUntil, sortieUntil;
  bool homeward;

  /**
   * @brief Until when the bot turns away from an enemy fighter that it does not fight.
   */
  uint32_t evadeUntil;

  /**
   * @brief How far a bot whose pilot is wounded, or whose aircraft is damaged, has got on its way home to land;
   * the point of its runway that it means to touch down at, on the ground, and the heading of its approach,
   * into the wind; how far short of that point its final starts; and since when it has been at rest.
   */
  GameAiLanding landing;
  Vec3 touchdown, approach;
  float finalRange;
  uint32_t restSince;

  /**
   * @brief Whether it puts down short of its field, on the ground that it chose, its engine stopped or too weak.
   */
  bool forced;

  /**
   * @brief Since when the bot has sat on the ground unable to fly, with no fuel or a dead engine, and no enemy
   * near: 0 if it has not.
   */
  uint32_t strandedSince;

  /**
   * @brief The heading of the bot's take-off from a field, its runway: the way it was set down, turned
   * into the wind, which it rolls along, and then the way that its nose pointed as it lifted off, which it
   * rolls along should it bounce back onto its wheels; zero once it has climbed out, or if it took off in
   * the air. Whether it has lifted off it, and when; whether it was on its wheels when it last decided;
   * and whether it has climbed out, after which a roll along the ground is no take-off.
   */
  Vec3 runway;
  bool lifted, rolling, departed;
  uint32_t liftedTime;

  /**
   * @brief Where the bot's flight began, which an observer goes home to; and for the bot profile, whether
   * it has rolled along the ground, when it lifted off, whether it has climbed out since, and when it last
   * recorded its take-off.
   */
  Vec3 origin;
  bool rolled, airborne;
  uint32_t liftoff, rollTime;

  /**
   * @brief Its nature: how loosely it holds its station, as a multiple of the usual spacing; how boldly
   * it picks a target of its own beside its leader's; and whether it flies a line abreast rather than
   * an echelon.
   */
  float spacing, independence;
  bool abreast;

  /**
   * @brief When the bot's guns last struck an enemy, or 0 if they never have, which is a gain on it; since when it
   * has fought with no gain, and when it was last in range of an enemy, or 0; and when it last judged its fight,
   * the heading of its track then, how fast it has been turning, in radians a second to its left, and how far, in
   * radians, since it began to leave a fight that gained it nothing.
   */
  uint32_t hitTime, noGainSince, noGainSeen, circleTime;
  float circleYaw, circleRate, circleSwing;

  /**
   * @brief How the bot is leaving a fight that has gained it nothing, as a `GameAiCircleMove`, since when, and which
   * way it turns, 1 to its left and -1 to its right.
   */
  int32_t circleMove;
  uint32_t circleMoveSince;
  float circleSide;

  /**
   * @brief The level time, in milliseconds, when it last noticed each of the others, by their client number,
   * or 0 if it has not.
   */
  uint32_t noticed[MAX_CLIENTS];
} GameAiPilot;

/**
 * @brief Each bot pilot's mind, by its client's number.
 */
extern GameAiPilot gamePilots[MAX_CLIENTS];

/**
 * @brief The hooks that aces installs its own over, as they were before it did: each of its hooks
 * calls the one it replaced. `G_Module_Init` installs them, once per module image.
 */
typedef struct {
  GamePrepareMoveHook PrepareMove;
  GamePrepareSpawnHook PrepareSpawn;
  GameClientDidMoveHook ClientDidMove;
  GameWriteStatsHook WriteStats;
  GameWriteScoreHook WriteScore;
  GameWriteTeamScoreHook WriteTeamScore;
  GameClientWillResetStatsHook ClientWillResetStats;
  GameClientDidResetStatsHook ClientDidResetStats;
  GameWeaponNameHook WeaponName;
  GameLocateDamageHook LocateDamage;
  GameConfigureLevelHook ConfigureLevel;
  GameLevelWillSpawnHook LevelWillSpawn;
  GameCheckCvarsHook CheckCvars;
  GameInitItemHook InitItem;
  GameInitEntityHook InitEntity;
  GameHandleClientCommandHook HandleClientCommand;
  GameClientScoreKillHook ClientScoreKill;
  GameFormatObituaryHook FormatObituary;
  GameClientWillDisconnectHook ClientWillDisconnect;
  GameClientWillThinkHook ClientWillThink;
  GameClientWillChangeUserInfoHook ClientWillChangeUserInfo;
  GameClientDidChangeUserInfoHook ClientDidChangeUserInfo;
  GameFrameDidEndHook FrameDidEnd;
  GameAiDrawRosterHook DrawRoster;
} GameAcesHooks;

extern GameAcesHooks gamePrevious;

/**
 * @brief An aerodrome, a `func_aerodrome`: a field its team's aircraft take off from, which its brush
 * bounds, or one aloft, which bounds nothing solid, where they start in the air. A pilot chooses it by
 * its name, by their `spawn` setting, and flies one of the aircraft it keeps, from one of the spawn
 * points that target it.
 */
typedef struct {
  GameEntity *entity;

  /**
   * @brief True if it is a point, an entity with an origin and no brush: aloft, unless it has mins and maxs.
   */
  bool point;


  /**
   * @brief The team whose it is, by its class, or NULL for one of no team's, which every team's
   * pilots may spawn at.
   */
  const GameTeam *team;

  /**
   * @brief True for one aloft, whose pilots arrive in the air, their engines running.
   */
  bool air;

  char name[MAX_QPATH];

  /**
   * @brief The name of the objective it counts toward, by its `objective` key, or empty for none.
   */
  char objective[MAX_QPATH];

  /**
   * @brief The names of the aircraft it keeps, separated by spaces, or empty for all of its team's.
   */
  char aircraft[MAX_INFO_STRING_VALUE];

  /**
   * @brief The spawn points that target it.
   */
  GameSpawnPoints spawnPoints;

  /**
   * @brief For a field of a team's: the damage that the enemy's bombs have yet to do it to close it, of
   * the whole that they must; the points that closing it scores; how long, in milliseconds,
   * it is closed for, until it is repaired; until when it is closed, or 0 while it is open; and the damage
   * each client has done it since it was last repaired, for the credit.
   */
  int32_t health, maxHealth, points;
  uint32_t repair, closedUntil;
  float damage[MAX_CLIENTS];
} GameAerodrome;

/**
 * @brief The level's aerodromes, as it spawns, in the order of their `CS_AERODROMES`.
 */
extern GameAerodrome gameAerodromes[MAX_AERODROMES];
extern int32_t gameNumAerodromes;

/**
 * @brief What a prop that may be destroyed keeps, which its entity has no room for, and which a balloon, a parked
 * aircraft, a ground vehicle and an artillery piece alike have: the entity, its team, or none, what destroying it
 * scores, the objective that it counts toward, and the damage each client has done it, for the credit. Each embeds it
 * as its first member, so that `G_Prop_Find`, `G_Prop_Slot`, `G_Prop_Damage`, `G_Prop_Score` and `G_Prop_Forget`
 * serve every one of them, by the cast to it.
 */
typedef struct {
  GameEntity *ent;
  const GameTeam *team;
  int32_t points;
  char objective[MAX_QPATH];
  float damage[MAX_CLIENTS];
} GameProp;

typedef enum {
  G_BALLOON_HANGING, // at its tether, swaying
  G_BALLOON_RISING, // a new one, hauled up from its winch
  G_BALLOON_BURNING, // alight, still on its tether
  G_BALLOON_FALLING, // alight, and fallen free
  G_BALLOON_WRECK, // burning where it crashed
  G_BALLOON_DOWN, // gone, until its replacement is hauled up
} GameBalloonState;

/**
 * @brief A balloon's own state, beyond a prop's: where its winch is, where it hangs and where it is now, about which it
 * sways, how it is turned, and since when it has been in its state.
 */
typedef struct {
  GameProp;
  GameBalloonState state;
  Vec3 ground, rest, point;
  float heading, phase, fall;
  int32_t model;
  uint32_t time, respawn;
} GameBalloon;

/**
 * @brief The most balloons that a level hangs, and the level's balloons.
 */
#define G_MAX_BALLOONS 16
extern GameBalloon gameBalloons[G_MAX_BALLOONS];

/**
 * @brief An aircraft parked on a field, a `func_aircraft`: a prop that stands for the aircraft its aerodrome keeps,
 * and may be destroyed. Its own state, beyond a prop's: which aircraft it is, whether it is destroyed, and since
 * when it has burned.
 */
typedef struct {
  GameProp;
  int32_t aircraft;
  bool destroyed;
  uint32_t time;
} GameParkedAircraft;

/**
 * @brief The most aircraft that a level parks, and the level's.
 */
#define G_MAX_PARKED_AIRCRAFT 64
extern GameParkedAircraft gameParkedAircraft[G_MAX_PARKED_AIRCRAFT];

/**
 * @brief A hangar, a `func_hangar`, which is blown up when the aerodrome whose field it stands on is bombed out,
 * and stands again when it is repaired. Its own state, which the entity has no room for: the aerodrome it belongs
 * to by its index, or -1 for none; its model as it is built, and as a ruin; the box that it is solid by as it is
 * built; when it is to be blown up, while its aerodrome's blast rolls over its field, or 0; and when it was, or 0
 * while it stands.
 */
typedef struct {
  GameEntity *ent;
  int32_t aerodrome;
  int32_t model, ruinModel;
  Box3 bounds;
  uint32_t blowAt, blownAt;
} GameHangar;

/**
 * @brief The most hangars that a level stands (a scenario stands up to 32), and the level's.
 */
#define G_MAX_HANGARS 64
extern GameHangar gameHangars[G_MAX_HANGARS];
extern int32_t gameNumHangars;

/**
 * @brief The longest name that a corner has, with its terminator. A longer one is cut short.
 */
#define G_CORNER_NAME 32

/**
 * @brief The most corners that one place leads to: the roads that meet at a junction.
 */
#define G_CORNER_LINKS 8

/**
 * @brief A corner of a road, a river or a railway, a `path_corner`: a point on its middle, which a vehicle drives to. A
 * road is one chain of them, and a vehicle drives it either way. Its name, its origin (whose height is a hint, for the
 * ground is found beneath the vehicle), the name that it targets, which the level resolves, as it loads, into the places
 * that it leads to, those that it targets and those that target it, and how many; the speed that the legs that meet it
 * are driven at, in metres a second, or 0 for its type's; how long it stops here, in milliseconds; which kind of vehicle
 * drives it, by its `net`: a road for the vehicles, a railway for the trains and a river for the vessels; and the width
 * that its road is painted, in metres, or 0 where it has none: a vehicle on a road drives a quarter of it to the right of
 * the corner, and `G_VEHICLE_LANE` if it is none.
 *
 * The corners that share a name are one place, a junction, and the first of them is it: the others lead nowhere.
 */
typedef struct {
  char name[G_CORNER_NAME], target[G_CORNER_NAME];
  Vec3 origin;
  int32_t links[G_CORNER_LINKS], numLinks;
  float speed;
  uint32_t wait;
  PMoveVehicleKind kind;
  float width;
} GameCorner;

/**
 * @brief The most corners that a level holds, and the level's: its map's `_roads.ent` and `_rails.ent`, and its scenario's.
 */
#define G_MAX_CORNERS 16384
extern GameCorner gameCorners[G_MAX_CORNERS];
extern int32_t gameNumCorners;

/**
 * @brief How far, in metres, a vehicle on a road drives to the right of the road's middle, which the corners are on, where
 * a corner names no width for its road, as a scenario's own do not. Where one does, the lane is a quarter of it: the maps
 * tool paints a main road 8 m wide and a side road 6 m, so their lanes are 2 m and 1.5 m, and those that meet pass 4 m
 * or 3 m apart. A rail or a river has no lane.
 */
#define G_VEHICLE_LANE 2.5f

/**
 * @brief A ground vehicle, a car of a train or a vessel, a `func_vehicle`, a `func_train` or a `func_vessel`: a prop
 * of a type, `vehicle.json`, which may be destroyed. Its own state, beyond a prop's, whose team is none for a
 * civilian's: its type, whether it is destroyed, and since when.
 *
 * One that has a corner to drive to, its `target`, drives the corners' chain: it thinks and moves every
 * `PM_VEHICLE_INTERVAL`, each on its own frame. Its `group`, a convoy's name, and the one of its group that drives
 * before it, by its index, or -1; the speed that it drives at, in metres a second, and the ground that it keeps to, a
 * team's by its id plus one, or -1 for any. It drives on the right: along the line that is `lane` metres to the right
 * of the corners' chain, which is the road's middle, where a rail or a river has none. A leg is a straight run from
 * where it began, `legStart`, from the corner `from` to the corner `to`, to `legEnd`, the point of that line by `to`, and
 * the corner that it rounds `to` toward is `then`: it has gone `legDistance` of the `legLength`, and rounds the corner by a
 * curve, the `fillet`, from `filletPoints[0]` by `filletPoints[1]` to `filletPoints[2]`, a parameter `filletT` along it,
 * for the last `filletLength` metres of its leg; a corner that it turns round at, or stops at, has none, and where `then`
 * is `from` it turns round. It drives the leg at its `legSpeed`, and slows to its `bendSpeed` by the corner. It is
 * `driving` until it reaches the end of its road, from which only a train goes back, or is destroyed; its `speed` now; when it last moved, and until when it
 * waits at a corner; and when it turned round, if it is `turning`, from where, to where and which way, and the way that
 * it faces.
 *
 * A train or a tow is a consist: one entity a car, the first of them the `head`, and each car that is not behind a
 * car's `offset` metres, which keeps the gap to the car that is `ahead` of it as a convoy's vehicles do, and takes the
 * lanes that it took, which it remembers, a few `picks` of a corner and the one that it chose there, for those behind to
 * take. A vessel that drives bobs on the water, by its `phase`, and one that is destroyed sinks from where it floated,
 * `floated`. The box that it is hit by is the one of the yaw that it was last snapped to, `boundsYaw`.
 */
typedef struct {
  GameProp;
  const PMoveVehicle *type;
  bool destroyed;
  uint32_t time;

  char target[G_CORNER_NAME], group[G_CORNER_NAME];
  int32_t ahead;
  float cruise;
  int32_t ground;

  bool driving;
  float lane;
  int32_t from, to, then;
  Vec3 legStart, legEnd, dir;
  float legLength, legDistance, filletLength, legSpeed, bendSpeed;
  bool fillet, turnRound;
  Vec3 filletPoints[3];
  float filletT;
  float speed, yaw;
  uint32_t moved, waitUntil, blockedSince, logged;

  bool turning;
  uint32_t turnStart;
  Vec3 turnFrom, turnTo;
  float yawFrom, yawDelta;

  int32_t head;
  bool consist;
  bool stranded;
  float offset;

  struct {
    int32_t at, pick;
  } picks[4];
  int32_t numPicks;

  float phase, roadZ;
  Vec3 floated;
  float boundsYaw;
  bool boundsSet;
} GameVehicle;

/**
 * @brief The level's vehicles, cars and vessels, up to `PM_MAX_VEHICLES`.
 */
extern GameVehicle gameVehicles[PM_MAX_VEHICLES];

/**
 * @brief Forgets the corners, as a level's are not the next's.
 */
void G_ClearRoads(void);

/**
 * @brief Reads the corners of the level's map from `scenarios/<map>/_roads.ent` and `_rails.ent`, which the maps tool
 * writes. They are not spawned: each is a row of the table.
 */
void G_LoadRoads(void);

/**
 * @brief Adds a scenario's `path_corner`, which it places by hand, to the table, and frees its entity.
 */
void G_path_corner(GameEntity *ent);

/**
 * @brief Links the corners to one another, by the names that their `target` gives, once every corner has been read, the
 * scenario's included: each leads to the one that it targets, and that one leads back, and those of one name are one place.
 */
void G_InitRoads(void);

/**
 * @return The first corner of the name, or -1 for none: the place that those of the name are.
 */
int32_t G_Corner(const char *name);

/**
 * @brief A combat air patrol's own state, which the entity has no room for: its name, its cylinder of
 * sky, and the objective that a minute's hold counts toward; the team that holds it now, by flying more aircraft in it than the
 * other, or NULL, and since when, toward its next minute's points; the last team that took it, which
 * everyone was told of; and the whole seconds of its hold last published.
 */
typedef struct {
  GameEntity *ent;
  char name[MAX_QPATH];
  char objective[MAX_QPATH];
  Vec3 origin;
  float radius, height;
  int32_t points;
  const GameTeam *holder, *taken;
  uint32_t since;
  int32_t published;
} GameCap;

/**
 * @brief The most combat air patrols that a level has, and the level's.
 */
#define G_MAX_CAPS MAX_CAPS
extern GameCap gameCaps[G_MAX_CAPS];
extern int32_t gameNumCaps;

/**
 * @brief An objective, a `func_objective`: a controller that its members count toward, by their
 * `objective` key. Each member event that a team scores increments the team's progress, and scores the
 * objective's points to the pilot who made it, if any, and to the team; a team whose progress reaches
 * the count completes the objective, which is announced once. The objective is named by its `name`.
 */
typedef struct {
  char name[MAX_QPATH];
  int32_t points;
  int32_t count;
  int32_t progress[MAX_TEAMS];
  const GameTeam *winner;
} GameObjectiveControl;

/**
 * @brief The most objectives that a level has, and the level's.
 */
#define G_MAX_OBJECTIVES 8
extern GameObjectiveControl gameObjectives[G_MAX_OBJECTIVES];
extern int32_t gameNumObjectives;

/**
 * @brief The spawnflags of a waypoint: its flight bombs the ground beneath it, or circles it, spotting,
 * and scores what it saw when it is home.
 */
#define G_WAYPOINT_BOMB 1
#define G_WAYPOINT_SPOT 2

/**
 * @brief A waypoint of a scripted flight's route, an `info_waypoint`: where it flies through, its
 * height included; what its flight does there, by its spawnflags; how long it circles it, in
 * milliseconds; how near the ground beneath it its bombs fall to count, in metres; what spotting it
 * scores; and the next waypoint, by its index, or -1 for none, when the flight goes home.
 */
typedef struct {
  char targetName[MAX_QPATH], target[MAX_QPATH];
  Vec3 origin;
  int32_t flags;
  uint32_t wait;
  float radius;
  int32_t points;
  int32_t next;
} GameWaypoint;

/**
 * @brief The most crews that a scripted flight flies: a leader and its wingmen.
 */
#define G_MAX_FLIGHT_CREWS MAX_FLIGHT_CREWS

/**
 * @brief What a scripted flight is doing: waiting to take off, holding on its field for humans to claim its
 * seats, flying its route, or done for the level, having flown as many times as it flies.
 */
typedef enum {
  G_FLIGHT_WAITING,
  G_FLIGHT_HOLDING,
  G_FLIGHT_FLYING,
  G_FLIGHT_DONE,
} GameFlightState;

/**
 * @brief A scripted flight, an `info_flight`: the aircraft that a team sends along a route of waypoints,
 * with their respawn rules, which bots fly.
 */
typedef struct {

  /**
   * @brief Its name, which the messages give it, e.g. "the Gotha raid".
   */
  char name[MAX_QPATH];

  /**
   * @brief The aerodrome it takes off from, by its name or its targetname, and the one that is; whose
   * team it flies for.
   */
  char aerodromeName[MAX_QPATH];
  const GameAerodrome *aerodrome;

  /**
   * @brief Whether the flight flies free: an `info_flight` with no `target` has no route, and its crews take off
   * and hunt as any bot does, with none to lead them. A sortie's flights are these.
   */
  bool free;

  /**
   * @brief Its first waypoint, by its targetname, and by its index, or -1.
   */
  char target[MAX_QPATH];
  int32_t route;

  /**
   * @brief The aircraft its crews fly, each `<aircraft>[/<livery>]`, separated by spaces, which each crew
   * takes in turn; and the AI players who crew it first, by name, separated by spaces.
   */
  char aircraft[MAX_INFO_STRING_VALUE];
  char ai[MAX_INFO_STRING_VALUE];

  /**
   * @brief The objective its crews count toward, by its name, or none: each crew that gets home is a
   * progress of its team's, and each crew shot down is one of the enemy's.
   */
  char objective[MAX_QPATH];

  /**
   * @brief How many aircraft it flies, up to G_MAX_FLIGHT_CREWS.
   */
  int32_t count;

  /**
   * @brief How long, in milliseconds, after the level begins it first takes off; and how long, in
   * seconds, after the last of a sortie is down or home it takes off again, or -1 for never.
   */
  uint32_t delay;
  int32_t respawn;

  /**
   * @brief How many times it has taken off, what it is doing, and when it next takes off.
   */
  int32_t runs;
  GameFlightState state;
  uint32_t launchTime;

  /**
   * @brief Since when it has waited to take off for want of places on its team's fields for all its crews, or 0
   * if it has not.
   */
  uint32_t crowdedSince;

  /**
   * @brief The clients who crew it on this sortie, the first its leader while it flies, each NULL once
   * they leave; whether each has landed, and is leaving; and whether each is down, shot down and waiting
   * for its pilot to respawn at the aerodrome, as a player does.
   */
  GameClient *crews[G_MAX_FLIGHT_CREWS];
  bool home[G_MAX_FLIGHT_CREWS];
  bool down[G_MAX_FLIGHT_CREWS];

  /**
   * @brief Whether a crew shot down does not fly again this sortie, as a named ace does not.
   */
  bool singleLife;

  /**
   * @brief Whether it is an airship passing by, a sight and no one's task: it comes in at its route's first
   * waypoint and leaves at its last, and the bots of the other team leave it alone.
   */
  bool passing;

  /**
   * @brief Whether each seat needs a bot in its place: one that lost its human pilot in the air, or one that the
   * flight took off without, for want of a place on its field, and takes off as one clears.
   */
  bool refill[G_MAX_FLIGHT_CREWS];

  /**
   * @brief Whether each seat's next pilot spawns in the air, where the last one flew, and its pose: a human
   * who takes the seat of a bot, a bot that takes the seat of a human, in the air, drops into the plane.
   */
  bool takeOver[G_MAX_FLIGHT_CREWS];
  Vec3 poseOrigin[G_MAX_FLIGHT_CREWS];
  Vec3 poseAngles[G_MAX_FLIGHT_CREWS];

  /**
   * @brief When a flight that holds on its field takes off, once its hold is over.
   */
  uint32_t holdUntil;

  /**
   * @brief When each crew brought down, of airships or of a flight of a single life, has had time to fall; or 0.
   */
  uint32_t lostUntil[G_MAX_FLIGHT_CREWS];

  /**
   * @brief The bombing waypoints that its bombs have fallen on this sortie, a bit each, by their index.
   */
  uint64_t bombed;

  /**
   * @brief The waypoint it flies to, by its index, or -1 on its way home; until when it circles it, once
   * it is there, or 0; and the objective points of what it has spotted on this sortie, which each crew
   * scores as it gets home.
   */
  int32_t waypoint;
  uint32_t waitUntil;
  int32_t spotted;
} GameInfoFlight;

/**
 * @brief The most scripted flights, and waypoints, that a level holds.
 */
#define G_MAX_FLIGHTS 16
#define G_MAX_WAYPOINTS 64

/**
 * @brief What the level's scenario scripts, beyond its entities: its flights, and their routes' waypoints.
 */
typedef struct {
  GameWaypoint waypoints[G_MAX_WAYPOINTS];
  int32_t numWaypoints;

  GameInfoFlight flights[G_MAX_FLIGHTS];
  int32_t numFlights;
} GameScenario;

extern GameScenario gameScenario;

/**
 * @brief The most targets an artillery piece fires at in turn: its target's team's members.
 */
#define G_MAX_ARTILLERY_TARGETS 16

/**
 * @brief A target that an artillery piece fires at: the entity that marks it, the point on the ground
 * beneath it that its shells are aimed at, and its firing data, before their dispersal.
 */
typedef struct {
  const GameEntity *ent;
  Vec3 point;
  PMoveFiringData data;
} GameArtilleryTarget;

/**
 * @brief An artillery piece's own state, beyond a prop's: the piece it is and its name, its rate of fire, whether it
 * fires, its targets and the next of them. Every gun on the ground is one, whatever
 * its role, its piece's: a field gun or a howitzer, an anti-aircraft gun or a machine gun. They stand,
 * take damage, burn, score and are marked alike, and the bots defend those of their team's alike.
 */
typedef struct {
  GameProp;
  const PMoveArtillery *piece;
  char name[MAX_QPATH];
  float rate;
  bool firing;

  /**
   * @brief True once it is destroyed, which it is for the rest of the level, and since when.
   */
  bool destroyed;
  uint32_t destroyedTime;

  GameArtilleryTarget targets[G_MAX_ARTILLERY_TARGETS];
  int32_t numTargets, nextTarget;

  /**
   * @brief For a gun that fires at aircraft: the slant range, in metres, within which it engages them;
   * the aircraft that it engages; how settled its crew is on that aircraft's course, from 0 to 1, and the
   * velocity it flew at when they last fired at it; and when the gun may fire next.
   */
  float range;
  const GameEntity *aircraft;
  float settle;
  Vec3 course;
  uint32_t nextFire;

  /**
   * @brief Until when its crew keeps under cover, having been strafed: they hold their fire, and lay
   * on an aircraft afresh when they come out.
   */
  uint32_t coverTime;

  /**
   * @brief For a machine gun: its crew's burst, and the rounds left in its belt; when they open fire on an
   * aircraft that they have just seen; and when they have rested between bursts, or loaded a belt.
   */
  GameBurst burst;
  int32_t rounds;
  uint32_t aimTime, restTime;

  /**
   * @brief For a machine gun: how its mount is laid. Its barrel's bearing is its entity's yaw, and these are
   * its elevation, in degrees, and the speeds, in degrees a second, at which its crew swing it in bearing
   * and in elevation, which they take up and bring to rest at the rate the mount allows.
   */
  float elevation, yawRate, elevationRate;

  /**
   * @brief For a machine gun near the front: the way to the enemy's ground, level, or zero for one that is too
   * far behind the lines; when its crew next fire across them; and whether they do, which way, and how fast, in
   * radians a second, they swing their fire along the enemy's trench.
   */
  Vec3 front;
  uint32_t sweepTime;
  bool sweeping;
  Vec3 sweep;
  float sweepRate;
} GameGroundGun;

/**
 * @brief The level's artillery pieces, in the order of their `CS_ARTILLERY`.
 */
#define G_MAX_GROUND_GUNS MAX_ARTILLERY
extern GameGroundGun gameGroundGuns[G_MAX_GROUND_GUNS];
extern int32_t gameNumGroundGuns;


// g_aces_aerodrome.c

/**
 * @return The team that a class name ending in `_team1` or `_team2` belongs to: the Entente's, the
 * first, and the Central Powers', the second; or NULL for one that ends in neither.
 */
const GameTeam *G_ClassTeam(const char *classname);

/**
 * @return True if the entity is an aerodrome: `func_aerodrome`, which belongs to no team, or one
 * of its team's, `func_aerodrome_team1` or `func_aerodrome_team2`.
 */
bool G_IsAerodrome(const GameEntity *ent);

/**
 * @return True if the level offers the aircraft to the team: an aerodrome that has spawn points, that is
 * the team's or of no team's, and that keeps it. With no team, any aerodrome's will do.
 */
bool G_AircraftOffered(const GameTeam *team, int32_t index);

/**
 * @return The aircraft the client flies as they spawn at the aerodrome: the one their `aircraft`
 * names, if they may fly it from there, or else an armed one that they may, or with none armed any, a
 * bot's at random and a player's the first. A bot crews a two-seater that they may instead, while fewer
 * than one in four of its team's bots fly one.
 */
int32_t G_SpawnAircraft(const GameClient *cl, const GameAerodrome *aerodrome);

/**
 * @return The aerodrome the client spawns at: the one their `spawn` setting names, if it is open to
 * them; or else one that is, at random, for a bot, which chooses none, or a pilot whose choice is not
 * open to them, as one of the other team's. NULL for a level with none open to them.
 */
const GameAerodrome *G_SpawnAerodrome(const GameClient *cl);

/**
 * @brief Moves the spawn to a spawn point of the aerodrome with G_SPAWN_ROOM about the aircraft's
 * wingtips, from every other aircraft flying; or with none free, to a free one of another aerodrome
 * that is open to the client and keeps the aircraft; or with none of those, to the aerodrome's with the
 * most room: nothing is telefragged in aces. Without an aerodrome, the spawn point already selected
 * stands.
 * @return The aerodrome of the spawn point taken, or NULL for none.
 */
const GameAerodrome *G_SpawnChoice(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index,
                                   GameClientSpawn *spawn);

/**
 * @brief Counts the places that aircraft of the index may spawn at, as `G_SpawnChoice` would find them: the spawn
 * points of the aerodrome, and of the other open aerodromes of the team that keep the aircraft.
 * @param team The team that the aircraft fly for, or `NULL` for any.
 * @param clear If true, only the places with G_SPAWN_ROOM about an aircraft's wingtips, now, and if false, all.
 * @return The number of places, or `INT32_MAX` if one is an aerodrome aloft, where aircraft spawn in a line astern, as
 * many as come.
 */
int32_t G_SpawnPlaces(const GameTeam *team, const GameAerodrome *aerodrome, int32_t index, bool clear);

/**
 * @return True if the aerodrome is closed, bombed out, until it is repaired: no one spawns at it.
 */
bool G_Aerodrome_IsClosed(const GameAerodrome *aerodrome);

/**
 * @brief A blast at the inflictor's origin, a bomb's, damages the field of each aerodrome of a team's
 * that it falls on, or near, within its radius of the field, its damage falling away to nothing there.
 * Its own team's bombs do it no damage. A field whose damage is done is closed, until it is repaired: no
 * one spawns at it, everyone is told, and the enemy pilot who did it the most damage scores its objective
 * points.
 */
void G_Aerodrome_Blast(GameEntity *inflictor, GameEntity *attacker, int32_t damage, float radius);

/**
 * @return The aircraft parked on a field that the entity is, or NULL.
 */
GameParkedAircraft *G_ParkedAircraft(const GameEntity *ent);

/**
 * @brief A hit on a parked aircraft, which the damage that reaches it is spent on: the debris that a bullet throws,
 * and the damage to be credited to whoever did it. At its health's end it is destroyed, and scored. Nothing of the
 * damage is left for the generic code: it has no pain, and bleeds nothing.
 */
void G_ParkedAircraft_Damage(GameParkedAircraft *p, GameDamage *dmg);

/**
 * @brief A parked aircraft's tick: once it is destroyed, it burns where it stands, and is cleared away.
 */
void G_ParkedAircraft_Think(GameEntity *ent);

/**
 * @brief An aircraft parked on a field, of the team's or of no team's, as its entity spawns. Its QUAKED comment
 * describes it.
 */
void G_func_aircraft(GameEntity *ent, const GameTeam *team);

/**
 * @return The vehicle, car or vessel that an entity is, or `NULL`.
 */
GameVehicle *G_Vehicle(const GameEntity *ent);

/**
 * @brief Damages a vehicle, as a bullet or a blast does: the damage is taken here, and none is left for the generic code.
 * Its destruction is scored.
 */
void G_Vehicle_Damage(GameVehicle *v, GameDamage *dmg);

/**
 * @brief A vehicle's tick: once it is destroyed, its flames die, and it is cleared away.
 */
void G_Vehicle_Think(GameEntity *ent);

/**
 * @brief A vehicle, a car of a train, or a vessel, of the team's or of no team's, as its entity spawns. Their QUAKED
 * comments describe them. Aces's `func_train` takes its own name, for Quetoo's is a platform that follows corners.
 */
void G_func_vehicle(GameEntity *ent, const GameTeam *team);
void G_func_train_Aces(GameEntity *ent, const GameTeam *team);
void G_func_vessel(GameEntity *ent, const GameTeam *team);

/**
 * @brief Starts each vehicle that has a `target` driving, once every entity has spawned and the corners are linked: the
 * first corner that it drives to, and the one that it rounds it toward. A convoy's members each find the one of their
 * group that drives before them.
 */
void G_InitVehicles(void);

/**
 * @brief Repairs each closed aerodrome whose time is up, and tells everyone that it is open again.
 */
void G_RunAerodromes(void);

/**
 * @brief Resolves each spawn point to the aerodrome that it targets, which one that targets none is
 * dropped, and publishes the aerodromes in `CS_AERODROMES`. Common Quetoo finds a team's spawn points,
 * and counts the teams, by their class, so each takes its aerodrome team's spawn class, or for an
 * aerodrome of no team's, `info_player_team_any`'s.
 */
void G_InitAerodromes(void);

/**
 * @brief The aerodromes and the landmarks, as their entities spawn. Their QUAKED comments describe them.
 */
void G_func_aerodrome(GameEntity *ent);

/**
 * @brief Spawns a `func_hangar`: a hangar that the scenario stands, as a solid box that does not turn.
 */
void G_func_hangar(GameEntity *ent);

/**
 * @brief Gives each hangar its aerodrome, the field that it stands on, once every entity has spawned.
 */
void G_InitHangars(void);

/**
 * @brief Blows up the hangars of an aerodrome that is bombed out, one after another over about three seconds, and
 * stands them again when it is repaired.
 */
void G_Hangars_Blow(int32_t aerodrome);
void G_Hangars_Repair(int32_t aerodrome);
void G_info_landmark(GameEntity *ent);

// g_aces_aircraft.c

/**
 * @brief Reads the nth of the aircraft that an `aircraft` names: one or more `<aircraft>[/<livery>]`
 * separated by spaces, as a player's user info has one, and a roster entry several, in the order that
 * the pilot prefers them.
 * @param index Set to the aircraft's index, or -1 for a name that is none's.
 * @param livery Set to its livery, or to nothing for none, or for one that is not a name.
 * @return False if there are not so many aircraft.
 */
bool G_AircraftChoice(const char *choices, int32_t n, int32_t *index, char *livery, size_t size);

/**
 * @return The first aircraft the client asks to fly, by the name their user info's `aircraft` gives it,
 * as `<aircraft>/<livery>`.
 */
int32_t G_AircraftIndex(const GameClient *cl);

/**
 * @brief Moves the client at the size of their aircraft. A spectator flies at its speed.
 */
void G_PrepareMove_Aces(GameClient *cl, PMove *pm);

/**
 * @brief Writes the client's aircraft to their statistics, which the movement and the client read.
 */
void G_WriteAircraftStats(GameClient *cl);

/**
 * @brief An aircraft enters the world whole, its engine warm, and its tanks full, where its pilot
 * chose to spawn, with room about its wingtips, and one that they may fly. It telefrags nothing: an
 * aircraft spawns clear of every other, as near as the spawn points allow.
 */
void G_PrepareSpawn_Aces(GameClient *cl, GameClientSpawn *spawn);

/**
 * @brief An aircraft is simply there, on its field or in the air: its arrival shows nothing.
 */
void G_ClientSpawnEffect_Aces(GameClient *cl);

/**
 * @brief A pilot has no pain sounds: the damage to them is reported in print, and heard in their
 * aircraft. Aces' media leave the pain sounds unset.
 */
void G_ClientPainEffect_Aces(GameClient *cl);

/**
 * @return The control surfaces and structures the aircraft has lost: those with nothing left of them,
 * shot away or torn off, and the surfaces that its broken structures carried, which everyone sees gone.
 */
int32_t G_LostSurfaces(const GameAircraftState *s);

/**
 * @brief Takes the pilot's controls from the command, and whether the engine fires, by the magnetos
 * and the command's blip switch, if it carries them (`BUTTON_CONTROLS`): a command that carries none
 * leaves them as they were.
 */
void G_TakeControls(GameAircraftState *s, const PMoveCmd *cmd);

/**
 * @brief Sets the pilot's magnetos and auto-level, and the statistics that carry them to the flight
 * model, at once, so that the move that follows reads them.
 */
void G_SetSwitches(GameClient *cl, bool magnetos, bool autoLevel);

/**
 * @return The speed, in metres per second, of the client's aircraft through the air about it, which is what cools
 * its engine, blows out its fire and tears its surfaces: not its speed over the ground, to which the wind adds. It
 * traces for the wind, so a move works it out once.
 */
float G_Airspeed(const GameClient *cl);

/**
 * @brief Flown faster through the air than it must ever be, the aircraft's control surfaces flutter and tear.
 * @param airspeed Its speed through the air, from `G_Airspeed`.
 * @param dt The time of the move, in seconds.
 */
void G_RunAirframe(GameAircraftState *s, float airspeed, float dt);

/**
 * @brief Runs the client's aircraft for the command they flew, fires the flares and drops the bombs
 * it was asked to, and kills a pilot who crashed it.
 */
void G_ClientDidMove_Aces(GameClient *cl, const PMoveCmd *cmd);

/**
 * @brief Reads the roster from the files, leaving out any aircraft whose files do not load, so that
 * no pilot is offered one, and publishes it in `CS_AIRCRAFT`.
 */
void G_LoadAircraft(void);

/**
 * @brief A pilot's client info, and their wreck's, ends with the aircraft they fly, as
 * `\<aircraft>/<livery>`, which they chose as they spawned, rather than the one their `aircraft`
 * asks for: an aircraft they choose in the air waits for their next spawn, unless cheats swap it in
 * at once, and one of the other team's is not theirs to fly. Their own livery of it, if they asked
 * for one of it, or else its default. A client game that has no such livery draws the default. A
 * spectator flies none, and the field is empty. Their skin is the pilot, as in Quetoo.
 */
void G_ClientInfo_Aces(const GameClient *cl, const char *userInfo, char *info, size_t size);

/**
 * @brief Notes whether the user info that the pilot sent asks for another aircraft than they asked
 * for, by its `aircraft`: a choice of livery alone is not another aircraft.
 */
void G_ClientWillChangeUserInfo_Aces(GameClient *cl, const char *userInfo);

/**
 * @brief Swaps a pilot who asked for another aircraft in flight into it, where cheats are allowed:
 * alone on the server, or with `g_cheats`. It is the aircraft they fly, in place: where it was, at its
 * attitude and speed, in the air or on the ground, whole, with its tanks and guns full, its engine
 * running in the air, and on the ground as it was. On the ground at rest, it stands on its own gear.
 * No one dies, and no one scores. Bots are never swapped; without cheats, the aircraft waits for the
 * pilot's next spawn, and they are told so.
 */
void G_ClientDidChangeUserInfo_Aces(GameClient *cl);

// g_aces_engine.c

/**
 * @brief Runs the aircraft's engine for the command: its speed, its temperature, its fuel, and the
 * wear that abuse does it. Overspeeding it in a dive, letting it overheat, working it hard while it
 * is cold, or running it too lean or too rich, or detonating it, each wears away the power it can deliver.
 * The load factor, from `Pm_LoadFactor`, starves it of fuel while it is below a little negative g, as it
 * falters and stops, and feeds it again as it is not, as it catches. The airspeed, from `G_Airspeed`, turns
 * its propeller and cools it.
 */
void G_RunEngine(GameClient *cl, GameAircraftState *s, const PMoveControls *controls, bool ignition, float loadFactor,
                 float airspeed, float dt);

/**
 * @brief Stops the aircraft's engine for good: it has no health left to deliver any power, and
 * catches no more, but its propeller is left turning, to wind down.
 */
void G_StopEngine(GameClient *cl, GameAircraftState *s);

/**
 * @brief Burns the engine, and its pilot, until a fast enough dive blows the fire out, by the airspeed, from
 * `G_Airspeed`. The burns are credited to whoever set it alight.
 */
void G_RunFire(GameClient *cl, GameAircraftState *s, float airspeed, float dt);

/**
 * @brief The objective points that an enemy scores who sets alight an airship that falls.
 */
#define G_AIRSHIP_POINTS 10

/**
 * @brief Burns an airship's hull, and breaks it when it has burnt enough: its pilot dies of it, as of any fire, and it falls
 * as the wreck of its pilot's, and whoever set it alight scores for it. Of an aeroplane, nothing.
 */
void G_RunAirship(GameClient *cl, GameAircraftState *s, float dt);

/**
 * @brief Closes the wakes that each running propeller has left in the last second, tells the clients of them, and
 * gives the moves that follow the air that they leave: the wakes, and what each propeller has left since it last
 * closed one.
 */
void G_RunWakes(void);

/**
 * @brief Forgets every wake, as a level begins.
 */
void G_ClearWakes(void);

// g_aces_damage.c

/**
 * @brief Collides the client's aircraft with each other whose parts' boxes meet its own, once as they
 * first meet: by the parts that met, and how fast they closed, each breaks up, loses its propeller,
 * its pilot or a gunner, or is destroyed, or the two only touch, as `Pm_CollisionLosses` tells. Kills
 * the client's pilot, if a collision killed them, a moment after it.
 */
void G_CollideAircraft(GameClient *cl);

/**
 * @brief Forgets when the client's aircraft last touched another's, or a balloon: of a client who leaves,
 * so that whoever takes their slot meets what they touch afresh, or, for a null client, of every client,
 * as a new level begins, whose clock and balloons are not the last's.
 */
void G_ForgetTouches(const GameClient *cl);

/**
 * @brief Fills `zones` with the parts of the flying aircraft that an attack along the direction
 * passes through, in the order it meets them: on through each, as a bullet goes on through fabric
 * and wood and the pilot, until the engine's block stops it, or out the other side. The fuselage
 * and the wings enclose the other parts, and are struck only where the attack meets none of those.
 * @return The number of parts it strikes, or 0 if it passes through the gaps between them.
 */
int32_t G_AircraftZones(const GameEntity *target, const Vec3 point, const Vec3 dir, PMoveZone *zones);

/**
 * @brief Debris where a bullet strikes an aircraft, and the end of its tracer, which the client game
 * knows by the bullet's number.
 */
void G_AircraftHit(const GameEntity *bullet, const Vec3 point, const Vec3 normal);

/**
 * @brief Tears off the aircraft's right or left wing, as a long drag along the ground does.
 */
void G_AircraftBreakWing(GameAircraftState *s, bool right);

/**
 * @brief An aircraft crashing: a burst of flame and smoke, where it struck, as violent as the velocity
 * it struck at, and the wreck that it leaves, or -1 for two that struck each other, which scatters its
 * wings and its tail. It is sent as it strikes, with the first frame that carries its wreck there.
 */
void G_AircraftCrash(const Vec3 origin, const Vec3 velocity, int32_t entity);

/**
 * @brief A structure going up, a hangar or a vehicle: the effect, told of the middle of the entity's box, and its half extents
 * east to west and north to south, in metres.
 * @param effect `AE_HANGAR_DESTROYED` or `AE_VEHICLE_DESTROYED`, which the client game draws each its own way.
 */
void G_AircraftBlast(const GameEntity *ent, GameAircraftEffect effect);

/**
 * @brief An aircraft is not knocked about by what strikes it, and a bullet strikes each of its parts
 * that it passes through, up to the engine, which stops it: the pilot takes its damage, the engine
 * and the control surfaces their own, and the wings and the fuselage, struck where it meets no other
 * part, break up after enough of them: the structure they struck most, a side's wings or the tail,
 * separates, and the aircraft flies on without it. A bullet through the gaps between them strikes
 * nothing at all. Anything else, a blast or a fire, reaches the pilot. Each hit
 * is remembered, for the credit of a crash soon after.
 */
void G_LocateDamage_Aces(GameDamage *dmg);

/**
 * @brief Tells the pilot what their aircraft's last burst cost them, once it has passed: "Your engine took 30
 * damage", for each of their pilot, engine and airframe that it struck.
 */
void G_ReportDamage(GameClient *cl, GameAircraftState *s);

// g_aces_weapon.c

/**
 * @brief Runs the gunners of the client's aircraft, if it flies: a bot's have the bot's skill, and a
 * player's a middling one. They fire only in the air.
 */
void G_RunGunners(GameClient *cl);

/**
 * @return The direction, turned to its right and upward by so many radians, which are few.
 */
Vec3 G_TurnedDir(const Vec3 dir, float right, float up);

/**
 * @brief Begins a burst of so many rounds, by a crew of the skill, from 0 to 1, that sets their error in it.
 */
void G_Burst_Begin(GameBurst *burst, int32_t rounds, float skill);

/**
 * @brief The crew watch their target fly at the velocity for so many seconds, which their eye lags.
 */
void G_Burst_Watch(GameBurst *burst, const Vec3 velocity, float seconds);

/**
 * @return The direction, from the muzzle, moving at the velocity, that the crew lead their target in, by the
 * course they see it fly and the speed they judge it at, before their error.
 */
Vec3 G_Burst_Lead(const GameBurst *burst, const Vec3 muzzle, const Vec3 velocity, const Vec3 target);

/**
 * @brief A round of the burst is fired: its tracer shows the crew how they misjudged the target's speed, and
 * they walk their fire onto it.
 */
void G_Burst_Fired(GameBurst *burst);

/**
 * @return True if an aircraft of the team's, but the shooter's own, is in the line of fire from the muzzle,
 * within the range: near enough to the line that a bullet may strike it, with a crew's error.
 */
bool G_FriendInLine(const GameTeam *team, const GameClient *shooter, const Vec3 muzzle, const Vec3 dir, float range);

/**
 * @return A bullet, fired from the muzzle at the velocity by its owner, which it credits with what it
 * strikes, as an aircraft's guns' are: it flies, falling and slowing, as the client game draws it, and
 * strikes what it meets. Its owner tells the clients of it.
 */
GameEntity *G_SpawnBullet(GameEntity *owner, const Vec3 muzzle, const Vec3 velocity, int32_t damage);

/**
 * @brief The guns' think, as the weapon's, on each of the pilot's commands and each frame: the first
 * guns fire while the pilot holds their trigger, `BUTTON_ATTACK`, as Quetoo's weapons do; and the
 * second, an aircraft's `"trigger": 2`, while they hold theirs, `BUTTON_ATTACK2`, at their own rate,
 * from the bullets that the first guns share.
 */
void G_FireGuns(GameClient *cl);

/**
 * @brief Fires a signal flare from the cockpit where the pilot aims it, one each press of its trigger,
 * whatever the guns are doing. It burns as it arcs, and falls.
 * @details The pilot looks about with the mouse, a tracker or the chase camera, which only their
 * client knows, so it sends the aim in the command's muzzle: a point along their line of sight,
 * relative to the aircraft. Without one, the flare goes up and ahead of the cockpit.
 */
void G_FireFlarePistol(GameClient *cl, GameAircraftState *s, const PMoveCmd *cmd);

/**
 * @return The type of the bombs that the aircraft carries: those of its load, or the first type's.
 */
const PMoveBomb *G_Bomb(const GameAircraftState *s);

/**
 * @brief Drops a bomb from beneath the fuselage, one each press of its release, whatever the guns
 * are doing. It falls with the aircraft's speed, and bursts on what it strikes.
 */
void G_DropBomb(GameClient *cl, GameAircraftState *s);

/**
 * @brief Reckons where a bomb that the client's aircraft released now would fall: from beneath its
 * fuselage, with the aircraft's velocity, through the wind where it falls, as `G_DropBomb`'s falls.
 * @return True, with the point where it strikes, if it strikes anything before it is spent.
 */
bool G_BombImpact(const GameClient *cl, Vec3 *impact);

/**
 * @brief The guns are used as any weapon is, fire by their own means, and are not dropped. The
 * flares and the bombs are no weapons to change to: they fire by buttons of their own, with the
 * guns. The rest of what an aircraft carries is the common ammunition; Quetoo's items, whose tags
 * aces keeps only for the common code, have no definitions, and so no behaviour.
 */
void G_InitItem_Aces(GameItem *it);

/**
 * @brief An aircraft carries its guns, their bullets, a flare pistol, bombs and its fuel, as its
 * pilot chose them, and flies with its guns at the ready.
 */
void G_InitInventory_Aces(GameClient *cl);

// g_aces_balloon.c

/**
 * @return The balloon that the entity is, or NULL.
 */
GameBalloon *G_Balloon(const GameEntity *ent);

/**
 * @return True if the level has the balloon, in the air or not.
 */
bool G_Balloon_IsInUse(const GameBalloon *b);

/**
 * @return True if the level has the balloon, and it is in the air, and may be shot at.
 */
bool G_Balloon_IsFlying(const GameBalloon *b);

/**
 * @brief A hit on a balloon, which the damage that reaches it is spent on: the bullet's debris, the
 * damage to be credited to whoever did it, and the fire that it may set. A blast sets it alight at once.
 * Nothing of the damage is left for the generic code: a balloon has no pain, and bleeds nothing.
 */
void G_Balloon_Damage(GameBalloon *b, GameDamage *dmg);

/**
 * @brief A balloon's tick, by what it is doing.
 */
void G_Balloon_Think(GameEntity *ent);

/**
 * @brief A kite balloon of the team's, or of no team's, as its entity spawns. Its QUAKED comment describes it.
 */
void G_func_balloon(GameEntity *ent, const GameTeam *team);

// g_aces_searchlight.c

/**
 * @brief Forgets every searchlight, as a level begins.
 */
void G_ClearSearchlights(void);

/**
 * @return True if a searchlight's beam is on the client's aircraft, which is then seen by night as by day.
 */
bool G_SearchlightLit(const GameClient *cl);

/**
 * @brief A searchlight of the team's, or of no team's, as its entity spawns. Its QUAKED comment describes it.
 */
void G_func_searchlight(GameEntity *ent, const GameTeam *team);

// g_aces_artillery.c

/**
 * @return The artillery piece that the entity is, or NULL.
 */
GameGroundGun *G_GroundGun(const GameEntity *ent);

/**
 * @return True if the artillery piece stands, and has not been destroyed: one to attack, or to defend.
 */
bool G_GroundGun_IsStanding(const GameGroundGun *a);

/**
 * @return True if the artillery piece's crew is under cover, strafed within the last minute: it holds
 * its fire.
 */
bool G_GroundGun_IsUnderCover(const GameGroundGun *a);

/**
 * @return The point, in the artillery piece's own axes, in the world: forward along the way it faces, to
 * its left, and up.
 */
Vec3 G_Artillery_Point(const GameGroundGun *a, const Vec3 local);

/**
 * @return The interval, in milliseconds, to the artillery piece's next round, at its rate, early or late
 * by a little.
 */
uint32_t G_Artillery_Interval(const GameGroundGun *a);

/**
 * @return A number drawn from the normal distribution, of mean 0 and standard deviation 1.
 */
float G_Artillery_Normal(void);

/**
 * @return The targets that an artillery piece aiming at `target` fires at in turn, written to `targets`,
 * at most `max`: the target alone, or, if it is of an entity team (its `team` key), the team's members
 * in the team's order, from the target on, and then those before it.
 */
int32_t G_Artillery_Targets(const GameEntity *target, const GameEntity **targets, int32_t max);

/**
 * @return The target that the artillery piece fires its next round at, which it then passes on from to
 * the next of its targets, in turn; or NULL if it has none.
 */
const GameArtilleryTarget *G_Artillery_NextTarget(GameGroundGun *a);

/**
 * @brief Writes what the artillery piece is, as an obituary names it, to the pilot it killed: by its
 * name, "the Chuignes battery", or by what it is and whose, "an Entente field gun", or as "their own
 * team's", if it is the pilot's own team's.
 */
void G_GroundGun_Title(const GameGroundGun *a, const GameClient *cl, char *title, size_t size);

/**
 * @brief A hit on an artillery piece, which the damage that reaches it is spent on, as on a balloon: the
 * damage to be credited to whoever did it, and its destruction, when its health is gone. Its own team's
 * fire does it no damage, but as `g_friendlyFire` allows. A blast reaches it by `G_GroundGun_Blast`, not
 * by the generic radius damage, which its own box would hide it from.
 */
void G_GroundGun_Damage(GameGroundGun *a, GameDamage *dmg);

/**
 * @return True if what bursts on what the trace struck throws up earth: it struck no water, nor a bed under water.
 */
bool G_ThrowsEarth(const CollisionTrace *trace);

/**
 * @brief A blast at the inflictor's origin, a bomb's or a shell's, reaches the artillery pieces within
 * its radius that it sees, with its damage falling away to nothing at its radius.
 */
void G_GroundGun_Blast(GameEntity *inflictor, GameEntity *attacker, int32_t damage, float radius);

/**
 * @brief Resolves each artillery piece's targets, and their firing data, warns of any beyond its range
 * or far from the way it faces, publishes the pieces in `CS_ARTILLERY`, and opens their fire. Called as
 * the level is configured, once its entity teams are chained.
 */
void G_InitArtillery(void);

/**
 * @brief Places the level's trees, for aircraft to strike, as the client game places those that it draws. Called as the
 * level is configured.
 */
void G_InitVegetation(void);

/**
 * @return True if the level has trees for aircraft to strike.
 */
bool G_HasTrees(void);

/**
 * @return The height of the highest treetop in the level, or negative infinity where there are no trees.
 */
float G_TreeTop(void);

/**
 * @brief Calls the function for each of the level's trees that stands near the point, within the radius and a
 * crown's reach, for the caller to test exactly.
 */
void G_NearTrees(const Vec3 point, float radius, VegetationNearFunc func, void *data);

/**
 * @brief The least of its airframe that a mishap on the ground, or a crown of leaves, leaves an aircraft: it takes
 * its damage, and a bullet or a crash is what breaks it up.
 */
#define G_MISHAP_AIRFRAME_FLOOR .15f

/**
 * @brief The distance, in metres, that a wingtip drags along the ground before the wing is torn off.
 */
#define G_MISHAP_WING_SCRAPE 12.f

/**
 * @brief Gives the artillery piece's entity its box, which does not turn, about the piece turned to the
 * entity's yaw.
 */
void G_GroundGun_Box(GameGroundGun *a);

/**
 * @brief Stands an artillery piece of the team's, or of no team's, as its entity spawns, whatever its
 * role: on the ground beneath its origin, facing its angle, level, in a box of the piece's size, drawn
 * with the model, a solid that bullets, bombs and aircraft meet. It takes the entity's `name`, `health`,
 * `points` and `rate`, or the piece's own, and the `START_OFF` spawnflag, which holds its fire until it
 * is used, and is published, marked and scored alike, by its role.
 * @return The piece, or NULL if the level stands as many as it can, and the entity is dropped.
 */
GameGroundGun *G_GroundGun_Spawn(GameEntity *ent, const GameTeam *team, const PMoveArtillery *piece, const char *model);

/**
 * @brief An artillery piece of the team's, or of no team's, as its entity spawns. Its QUAKED comment
 * describes it.
 */
void G_func_artillery(GameEntity *ent, const GameTeam *team);

// g_aces_antiaircraft.c

/**
 * @brief A tick of an artillery piece that fires at aircraft, while it fires: it finds the enemy aircraft
 * that it sees in its range, and engages one, and keeps its own time.
 */
void G_Antiaircraft_Think(GameGroundGun *a);

/**
 * @brief Swings a machine gun's barrel toward the direction, as far as its crew can in the time since they last
 * did: at most the mount's speed, which they take up and bring to rest at its acceleration.
 */
void G_Nest_Aim(GameGroundGun *a, Vec3 lead);

/**
 * @return The direction that a machine gun's barrel points, which its rounds leave along.
 */
Vec3 G_Nest_Barrel(const GameGroundGun *a);

/**
 * @return The share of its damage that the fire of a gun on the ground, an artillery piece's, does the
 * target: an aircraft of its own team's takes it as `g_friendlyFire` allows, as from its own pilots, and
 * every other target all of it.
 */
float G_Antiaircraft_FriendlyFire(const GameEntity *gun, const GameEntity *target);

/**
 * @brief An anti-aircraft gun of the team's, or of no team's, as its entity spawns. Its QUAKED comment
 * describes it.
 */
void G_func_flak(GameEntity *ent, const GameTeam *team);

/**
 * @brief A machine gun nest of the team's, or of no team's, as its entity spawns. Its QUAKED comment
 * describes it.
 */
void G_func_machine_gun_nest(GameEntity *ent, const GameTeam *team);

// g_aces_objective.c

/**
 * @brief Adds the objective points to the client's own, and their team's, which with teams scores
 * toward the objective limit.
 */
void G_ScoreObjective(GameClient *cl, int32_t points);

/**
 * @brief Adds the objective points to the team's alone, as an objective scores a team event with no pilot.
 */
void G_ScoreTeamObjective(const GameTeam *team, int32_t points);

/**
 * @brief Plays for objectives and points rather than frags, and so does not defer to previous. The
 * first team to reach the objective limit, or the score limit, wins, and in a free-for-all the first
 * pilot. The match, or the mission that is decided with its player in the air, is then flown on for a last minute.
 * @return True once the match is over.
 */
bool G_CheckWinner_Aces(void);

/**
 * @brief Reads the level's mission, as its worldspawn's `mission_*` keys say, if it is a practice match of a
 * single life, and publishes it in `CS_MISSION`. The aerodromes and the flights are already read.
 */
void G_InitMission(void);

/**
 * @return The player's team in the level's mission, or NULL where the level is none.
 */
const GameTeam *G_MissionTeam(void);

/**
 * @brief Tells the mission how the player's flight ended.
 */
void G_MissionFlightEnded(const GameClient *cl, GameFlightEnd end);

/**
 * @return True if the level is a mission, and its player's flight is over.
 */
bool G_MissionFlightOver(void);

/**
 * @return Whether the mission leaves what counts toward the named objective to its player, so that the bots of
 * `team` let it alone.
 */
bool G_MissionKeeps(const GameTeam *team, const char *objective);

/**
 * @brief Tells the mission of a progress toward the named objective that `pilot` made, if one did.
 */
void G_MissionObjectiveEvent(const char *name, const GameClient *pilot);

/**
 * @brief Loses the mission, at the time limit, unless it is already decided.
 */
void G_MissionTimeLimit(void);

/**
 * @brief Decides the level's mission, once it can be.
 * @return True if it ends the level: won, or its escort lost. A player whose flight ends with their part undone
 * fails it, and keeps their view.
 */
bool G_CheckMission(void);

/**
 * @brief Tells everyone who won the match that the time limit ended: the team ahead on objectives,
 * where the level plays for them, with the points breaking a tie, or else on points; or that it is
 * drawn. Without teams, the pilot, alike.
 */
void G_AnnounceTimeLimit(void);

/**
 * @brief A team's entry in `CS_TEAM_STATE`, as the server writes it: the number its card shows, before a ':', and
 * the text beneath it after, if any: its objectives where the level plays for them, else its points.
 * The server decides what the card shows; the client displays it.
 */
void G_FormatTeamState_Aces(const GameTeam *team, char *state, size_t size);

/**
 * @return The combat air patrol that the entity is, or NULL.
 */
GameCap *G_Cap(const GameEntity *ent);

/**
 * @return True if the point is within the combat air patrol's cylinder: within its radius of its
 * origin, across the ground, and within half its height above or below it.
 */
bool G_Cap_Contains(const GameCap *cap, const Vec3 point);

/**
 * @return True if the client's aircraft counts toward holding the combat air patrol: flying, of a team,
 * off the ground, and within its cylinder.
 */
bool G_Cap_Counts(const GameCap *cap, const GameClient *cl);

/**
 * @return The team that holds the combat air patrol now, with more aircraft in it than any other; or
 * NULL, for one that is empty, or tied.
 */
const GameTeam *G_Cap_Holder(const GameCap *cap);

/**
 * @brief The objective points that a minute of a combat air patrol scores: those of the objective it
 * names, or 0 if it names none, or none that the level has.
 */
int32_t G_Objective_Points(const char *name);

/**
 * @brief Notes that a member of the objective `name` was in this level: a `objective` key names it. The
 * level checks each against the `func_objective`s as it is configured.
 */
void G_Objective_Ref(const char *name);

/**
 * @brief Records that a team scored a member event of the objective `name`, by `pilot`, or by the team
 * alone if NULL: its progress, its points, and its completion, the first time it reaches the count.
 */
void G_Objective_Event(const char *name, const GameTeam *team, GameClient *pilot);

/**
 * @brief Forgets the last level's objectives and the members that named them, as a level spawns.
 */
void G_ResetObjectives(void);

/**
 * @brief Checks each member's objective names a `func_objective`, and sets the count of any that has
 * none: the number of its members.
 */
void G_InitObjectives(void);

/**
 * @brief Spawns a `func_objective` from its entity, and frees the entity.
 */
void G_func_objective(GameEntity *ent);

/**
 * @brief A combat air patrol's tick: who holds it, whether it has changed hands, and whether a minute's
 * hold has scored.
 */
void G_Cap_Think(GameEntity *ent);

/**
 * @brief A combat air patrol, as its entity spawns. Its QUAKED comment describes it.
 */
void G_func_cap(GameEntity *ent);

// g_aces_scenario.c

/**
 * @brief A waypoint of a scripted flight's route, as its entity spawns, which the scenario keeps, and frees.
 * Its QUAKED comment describes it.
 */
void G_info_waypoint(GameEntity *ent);

/**
 * @brief A scripted flight, as its entity spawns, which the scenario keeps, and frees. Its QUAKED comment
 * describes it.
 */
void G_info_flight(GameEntity *ent);

/**
 * @brief Where a scripted flight's leader flies, at what altitude, and whether it bombs now. False unless
 * the client leads a flight that is flying its route, or heading home.
 */
bool G_Flight_Leg(const GameClient *cl, Vec3 *point, float *altitude, bool *bomb);

/**
 * @brief Scores an airship's bomb, as it falls within a bombing waypoint of its route's radius: its crew scores the
 * waypoint's points, the first time of the sortie.
 */
void G_Flight_Bombed(const GameEntity *attacker, const Vec3 point);

/**
 * @brief Resolves each waypoint's next, and each flight's aerodrome and first waypoint, warning of any
 * that it can not find, and schedules each flight's first take-off. Called as the level is configured,
 * once its aerodromes are.
 */
void G_InitFlights(void);

/**
 * @brief Each frame: takes off each flight whose time has come, from an open field, its crews bots of its
 * team in its aircraft; and ends each sortie whose crews are all down or home, scheduling the next, if
 * it flies again.
 */
void G_RunFlights(void);

/**
 * @return The client slots that the flights about to take off need, for the bots that crew them: the population's
 * top-up leaves them free, and a bot that would fill them leaves instead, so that a flight is not held on the ground
 * by a full server.
 */
int32_t G_Flight_ReservedClients(void);

/**
 * @return The flight that the client crews, or NULL.
 */
GameInfoFlight *G_Flight(const GameClient *cl);

/**
 * @return The client's place in their flight's crews, or -1.
 */
int32_t G_Flight_Crew(const GameInfoFlight *flight, const GameClient *cl);

/**
 * @return The flight's leader: the first of its crews who flies, and is not yet home; or NULL.
 */
GameClient *G_Flight_Leader(const GameInfoFlight *flight);

/**
 * @return The waypoint that the flight flies to, or NULL on its way home.
 */
const GameWaypoint *G_Flight_Waypoint(const GameInfoFlight *flight);

/**
 * @brief The flight has done what it came to do at its waypoint, and goes on to the next, or home: having
 * spotted, it has seen what it is to score.
 */
void G_Flight_Advance(GameInfoFlight *flight);

/**
 * @brief The crew is home, over their aerodrome, at the end of their route: they score what their flight
 * spotted, and are struck off the flight's route. A bot then flies on to land (`G_Ai_LandHome`).
 */
void G_Flight_Home(GameInfoFlight *flight, GameClient *cl);

/**
 * @return True if the client is a bot that crews a flight and has got home.
 */
bool G_Flight_IsHome(const GameClient *cl);

/**
 * @brief A bot has landed and come to rest. A crew whose flight has come home leaves the level, until the
 * flight flies again.
 * @return True if it was such a crew.
 */
bool G_Flight_Landed(GameClient *cl);

/**
 * @return The aircraft that the client flies for their flight, the next of its `aircraft` by their place
 * in its crews, with its livery in `livery`, if it names one; or -1 for one that is none.
 */
int32_t G_Flight_Aircraft(const GameInfoFlight *flight, const GameClient *cl, char *livery, size_t size);

/**
 * @brief Forgets the client, who leaves, from the flight they crew.
 */
void G_Flight_ClientWillDisconnect(const GameClient *cl);

/**
 * @brief A human claims a seat of a flight for their team: an open one of a flight holding on its field,
 * or one that a bot flies in the air, which the human takes over, and spawns into where the bot flew.
 * With a client number, only the plane of that bot, in the air, is taken over; with -1, the first seat found is.
 * @return True if they took a seat.
 */
bool G_Flight_Claim(GameClient *cl, int32_t client);

/**
 * @brief A human hands the seat they fly back to its flight, which a bot takes up where they flew.
 * @return True if they were in a flight's seat in the air.
 */
bool G_Flight_Release(GameClient *cl);

/**
 * @brief Moves a spawn to where a seat's last pilot flew, if the client's is a seat that is taken over.
 * @return True if the client spawns in the air, in a plane taken over.
 */
bool G_Flight_TakeOver(const GameClient *cl, GameClientSpawn *spawn);

/**
 * @return True if the client is of a flight that only passes by, which no one hunts, escorts or shells.
 */
bool G_Flight_Passes(const GameClient *cl);

/**
 * @brief Moves a passing flight's spawn to its route's first waypoint, heading along the route.
 * @return True if the client's is a passing flight, which arrives in the air there.
 */
bool G_Flight_ComesIn(const GameClient *cl, GameClientSpawn *spawn);

/**
 * @brief Sets the level's music, where the map names none: as many of each team's tracks as of the other's, for a level
 * has too few for them all, in an order that no two levels share. The client game plays a pilot their own team's.
 */
void G_LevelMusic(void);

// g_aces_ai.c

/**
 * @brief `G_Ai_RosterFlies` for aces: one of the entry's `aircraft`, a key of its `info`, is one that
 * the level offers its team (`G_AircraftOffered`). An entry that names no aircraft, or none that there is, flies whatever
 * it is given, and is as good as any.
 */
bool G_Ai_RosterFlies_Aces(const GameAiRoster *entry, const GameTeam *team);

/**
 * @brief How long, in seconds, a bot flies before it turns for home, for trials of take-offs and landings: 0, the
 * default, leaves it to its fuel and its fights.
 */
extern Cvar *g_aiSortie;

/**
 * @brief How often, in milliseconds, each vehicle logs where it is and what it is doing, as a `VEHICLE` line, for
 * `src/tools/aces_lines.py`, which drives a map's roads and rails and reads them: 0, the default, logs none. A level that
 * logs also tells, as a `CORNER` line each, whose ground each place of its roads is on.
 */
extern Cvar *g_vehicleLog;

/**
 * @brief Reads the level's `aces` and `airmen`, which `G_Ai_DrawRoster_Aces` draws from.
 */
void G_Ai_InitDraw(void);

/**
 * @brief `G_Ai_DrawRoster` for aces: a match's pilots are airmen that nobody would know, of the nations at
 * its front, but for roughly one in eight, a named ace, and one a team at least. A mission draws airmen
 * alone, as its flights name its aces.
 */
const GameAiRoster *G_Ai_DrawRoster_Aces(const GameClient *cl, const GameTeam *team, char *info);

/**
 * @brief Flies the bot by the clouds, once it has decided: it skirts those ahead, holds its fire and
 * its bombs and loses its bearings in one, and, hit and chased, breaks for one for a few seconds. It
 * adjusts the pilot's direction, throttle, fire and bomb, and is exposed for the tests.
 */
void G_Ai_Clouds(const GameClient *cl, GameAiPilot *p);

/**
 * @brief Breaks a crew of a scripted flight away from an attacker, which it has no guns to fight: a crew with
 * no forward guns, and no bombs aboard that it flies to drop.
 * @param ground The height of the ground beneath it.
 * @return True if it breaks away, and has its direction and throttle, rather than flying its route.
 */
bool G_Ai_UpdateEvade(const GameClient *cl, GameAiPilot *p, float ground);

/**
 * @brief Sends the bot to land at the nearest friendly field, as a crew whose flight has come home does, unless
 * it has turned for home already.
 * @return True if it has a field to land at.
 */
bool G_Ai_LandHome(const GameClient *cl);

/**
 * @brief Keeps the bot's flight: the leader that it flies on, if any.
 */
void G_Ai_UpdateFlight(const GameClient *cl, GameAiPilot *p);

/**
 * @brief Keeps the bomber or observation plane that the bot escorts, if it leads a flight, or flies alone.
 */
void G_Ai_UpdateEscort(const GameClient *cl, GameAiPilot *p);

/**
 * @brief Makes a sign in the sky at the point, which the bots with nothing else to do may fly to look into
 * for a while: an aircraft that fires, a flare that burns, flak that bursts. A sign made again within a
 * kilometre of one made, by the same team, is the same sign, and keeps it fresh.
 * @param team The team that is told of it, or NULL for every team: the team of the gun, for flak, which draws
 * its own team's to the enemy, and the enemy's to nothing.
 * @param maker The client who made it, whose own flight does not go to it, or -1.
 */
void G_Ai_Sign(const Vec3 point, const GameTeam *team, int32_t maker);

/**
 * @return The enemy aircraft the bot's flight is best to hunt that the bot sees, or NULL. With none,
 * an enemy balloon it sees. An aircraft that burns is left to burn. Exposed for the tests.
 */
const GameEntity *G_Ai_SelectTarget(const GameClient *cl, const GameAiPilot *p);

/**
 * @brief Flies the bot as a pilot would: it decides, now and then, where to fly and whether to fire,
 * and works the stick toward it each pass, levers set as the client game sets a player's. On the
 * ground, it runs to fly off; stalled or spinning, the auto-level recovers it. Dead, it keeps
 * pressing the trigger, to spawn again.
 */
void G_Ai_PrepareCommand_Aces(GameClient *cl, PMoveCmd *cmd);

/**
 * @brief Follows each pass of two aircraft within a few hundred metres of each other, for the bot
 * profile: the nearest they came, and how fast they closed, as a `PASS` event when they part or one
 * is lost. It does nothing unless the profile records the bots.
 */
void G_Ai_ProfilePasses(void);

/**
 * @brief Forgets what the bots have read of the level, and followed in it, as the next one begins.
 */
void G_Ai_ClearLevel(void);

// g_aces_wreck.c

/**
 * @brief An aircraft whose pilot dies leaves its wreck, its own entity, which their view follows
 * while they are dead. It flies on, without a pilot at the stick, down to the ground, or falls out of
 * the sky, spinning in, if it can not be flown; it crashes in a burst of flame, and burns where it
 * lies for a while after they respawn. It leaves no giblets.
 */
void G_ClientLeaveBody_Aces(GameClient *cl, uint32_t mod, const Vec3 velocity);

/**
 * @return The speed of a wreck's dead engine after `dt` seconds, from `rpm`: it turns over with the air that
 * passes through its propeller, which is the wreck's speed against the air's, `wind`, and not over the ground, or
 * winds down. One that drifts along with a gale turns nothing, however fast it goes over the ground.
 */
float G_WreckWindmill(const PMoveAircraft *a, float rpm, const Vec3 velocity, const Vec3 wind, float dt);

// g_aces_level.c

/**
 * @brief Registers the level's settings, each a cvar that defers to the level by default: the score
 * limit, the realism settings, the wind and the clouds. Called each time the module initializes.
 */
void G_InitLevelSettings(void);

/**
 * @brief Aces's world is the real one, built to a compass, north at +y, and its day is noon, in
 * summer, at the Somme, passing as the real day does, which a level and the server may change: the
 * time of day places the sun by the compass, wherever a map aims its `light_sun`, in every level.
 */
bool G_DefaultSun_Aces(WeatherSun *sun);

/**
 * @brief Marks no spawn point: Quetoo rings each team's in its colour, whenever the spawn points are
 * reset, which has no place on an aerodrome or in the sky. Each frame, before it is sent, any ring
 * is taken off again, and the spot is not sent, as an unmarked one is not.
 */
void G_FrameDidEnd_Aces(void);

/**
 * @return The velocity of the air at the point, which a bomb, a flare or a wreck falls through. Its
 * height above the ground is sought only if the air moves.
 */
Vec3 G_WindAt(const Vec3 point);

/**
 * @return True if the weather lets the eye see the point: if it is nearer than the rain, the snow
 * and the ash let anyone see, below the clouds, and no cloud hides it. A bot sees no farther than a player
 * does, and an aircraft in a cloud is hidden from it.
 */
bool G_WeatherClear(const Vec3 eye, const Vec3 point);

/**
 * @return The density of the clouds at the point, from 0, clear air, to 1, deep within a cloud.
 */
float G_CloudDensity(const Vec3 point);

/**
 * @return The distance, in metres, that the segment runs through the clouds' cores.
 */
float G_CloudDepth(const Vec3 a, const Vec3 b);

/**
 * @brief Finds the nearest cloud to the point within range, which a bot may hide in.
 * @param center Receives a point within the cloud.
 * @return True if there is a cloud within range.
 */
bool G_CloudNear(const Vec3 point, float range, Vec3 *center);

/**
 * @return How light it is out of doors now, from 0, a moonless night, to 1, the day, by which the bots
 * see: `Weather_Light`, under the precipitation's overcast.
 */
float G_Light(void);

/**
 * @brief Applies the score limit when the server changes it.
 */
bool G_CheckCvars_Aces(void);


/**
 * @brief Everything falls as it does on Earth, a unit being a metre, and no one is protected as they
 * spawn.
 */
void G_ConfigureLevel_Aces(void);

/**
 * @brief Indexes only the media that aces plays: the shared chat ping, the water's splash, the
 * match's end and a client's departure. The deathmatch's weapons, powerups, gibs and player voices
 * are not aces's, and are not registered, so no client loads them.
 */
void G_InitMedia_Aces(void);

/**
 * @brief Reads the roster afresh, and forgets the last level's aerodromes, as the next spawns its own.
 */
void G_LevelWillSpawn_Aces(void);

/**
 * @brief Aces's own entity classes, ahead of the common ones.
 */
bool G_InitEntity_Aces(GameEntity *ent);

/**
 * @return True if the server allows its pilots the aids of the `GameRealism` bits, as its `g_allow*`
 * cvars decide.
 */
bool G_Allows(int32_t realism);

// g_aces_client.c

/**
 * @brief Gives, in `bounds`, the rectangle of the level that its chart covers, in x and y, as the worldspawn's
 * `chart_bounds` has it.
 * @return False if the level has no chart.
 */
bool G_ChartBounds(Box3 *bounds);

/**
 * @return Whose ground the point is on, as charts/<map>/teams.dat gives it: 1 for the first team's, 2 for the
 * second's, 0 for no man's land, or -1 if the level does not say.
 */
int32_t G_GroundTeam(const Vec3 origin);

/**
 * @return True if the client flies an aircraft: connected, with an entity that is alive and in the
 * world, and whose movement is normal, which a spectator's and an intermission's are not. It is the
 * one test of "flying" that the bots and the gunners share, so that a client mid-disconnect is treated
 * alike by all of them.
 */
bool G_IsFlying(const GameClient *cl);

/**
 * @return True if the client flies an aircraft, and is off the ground.
 */
bool G_IsAirborne(const GameClient *cl);

/**
 * @return True if the client is airborne, and not of the team, that of a gun or a searchlight on the ground. One
 * of no team's, or in a game without teams, has every aircraft for its enemy.
 */
bool G_IsAirborneEnemy(const GameTeam *team, const GameClient *cl);

/**
 * @return True if the client is a pilot in no-clip, who has passed through their aircraft, which
 * goes where they go.
 */
bool G_IsNoClipping(const GameClient *cl);

/**
 * @brief Writes the client's scoreboard entry: their assists, their objective points, and their time aloft, in minutes, beside
 * the points, the kills, which are frags, and the deaths that every module's carries.
 */
void G_WriteScore_Aces(const GameClient *cl, GameScore *s);

/**
 * @brief Writes the team's aggregate scoreboard entry: its objective points, beside its points and
 * kills.
 */
void G_WriteTeamScore_Aces(const GameTeam *team, GameScore *s);

/**
 * @brief Forgets the results of the last match, as another is configured.
 */
void G_ClearResults(void);

/**
 * @brief Posts each human pilot's result of the match to the stats service, once, as its intermission begins.
 */
void G_PostResults(void);

/**
 * @brief `G_ClientWillResetStats` for aces: a pilot who leaves play for the spectators keeps what they scored.
 */
void G_ClientWillResetStats_Aces(GameClient *cl);

/**
 * @brief `G_WeaponName` for aces: what brings an aircraft down.
 */
const char *G_WeaponName_Aces(uint32_t mod);

/**
 * @brief Clears the client's assists, objective points and time aloft with their match stats.
 */
void G_ClientDidResetStats_Aces(GameClient *cl);

/**
 * @brief Writes the common statistics, and the client's aircraft.
 */
void G_WriteStats_Aces(GameClient *cl);

/**
 * @brief Writes no item stats: a pilot wears no armour, and picks up nothing.
 */
void G_WriteItemStats_Aces(GameClient *cl);

/**
 * @brief An aircraft is seen at the angles it flies at, through any loop or roll.
 */
void G_ClientWorldAngles_Aces(GameClient *cl);

/**
 * @brief A pilot sits (`ANIM_LEGS_IDLECR`), at ease at the controls (`ANIM_TORSO_STAND1`), as the
 * respawn sets him; he waves when told to (`wave`), and his guns shake him as they fire. His head turns
 * where he looks, as the client game turns it. His `animation2`, his legs', says which of his gunners are
 * killed (`Pm_KilledGunners`), whom the client game has die. His wreck's pilot slumps dead (`G_ClientLeaveBody_Aces`).
 */
void G_ClientAnimation_Aces(GameClient *cl);

/**
 * @return Whoever did the dead pilot the most damage since they spawned, if that is over `G_KILL_DAMAGE`:
 * they are credited with downing them however they came down, by guns, by a crash after the damage, or by a
 * collision. Or, if no pilot did enough, whoever dealt the blow, if anyone.
 */
GameEntity *G_ClientKiller_Aces(GameClient *cl, GameEntity *attacker, uint32_t mod);

/**
 * @brief Adds the points to the client's score, and their team's, which is the sum of theirs.
 */
void G_ScorePoints(GameClient *cl, int32_t points);

/**
 * @return The points that destroying the entity scores an enemy: its `points` key, if it gives a
 * whole number of none or more, else `points`.
 */
int32_t G_EntityPoints(const GameEntity *ent, int32_t points);

/**
 * @return The team of the pilot, or of the gun on the ground, that attacks, or NULL if it has none.
 */
const GameTeam *G_AttackerTeam(const GameEntity *attacker);

/**
 * @return The share of its damage that an attack by `attacker`'s team does to what is `team`'s: all of it, but
 * to its own what `g_friendlyFire` allows.
 */
float G_FriendlyFire(const GameTeam *team, const GameTeam *attacker);

/**
 * @brief Scores the destruction of a thing of the team's, or of no team's, that the clients did the damage
 * to, by their number, and that `blow` dealt the destroying blow to, if a client did: its points to the
 * enemy who did it the most damage, and an assist's to every other enemy who damaged it; a pilot of its own
 * team is credited with none of it. Destroyed by one of its own team, with no enemy's hand in it, it costs
 * them what a team kill does. It is scored once, as the thing is destroyed.
 * @return The client credited, or NULL; and whether it was their own team's, in `own`.
 */
GameClient *G_ScoreDestruction(const float *damage, const GameTeam *team, int32_t points, GameClient *blow, bool *own);

/**
 * @return True if the prop is of a live entity of its kind, whose `Think` it is, and not a stale entry of an earlier level.
 */
bool G_Prop_IsInUse(const GameProp *prop, void (*Think)(GameEntity *ent));

/**
 * @return The entry of `props`, `count` of them, each `size` bytes, that is the entity's, if it is of the kind whose
 * `Think` marks its entities, or NULL.
 */
GameProp *G_Prop_Find(GameProp *props, size_t size, int32_t count, const GameEntity *ent, void (*Think)(GameEntity *ent));

/**
 * @brief Finds the entry of `props`, `count` of them, each `size` bytes, that a prop of the entity is to be made in: the
 * first that is not of a live entity of the kind whose `Think` marks its entities, as an entry of an earlier level
 * is not. An entry of the entity's own is cleared first.
 * @return The entry, which is not cleared, or NULL if the table is full.
 */
GameProp *G_Prop_Slot(GameProp *props, size_t size, int32_t count, const GameEntity *ent, void (*Think)(GameEntity *ent));

/**
 * @brief Takes a blow that the damage chain has found struck a prop. Its damage is the prop's, and the entity's is
 * spent, so that `G_Damage` does the common game's sparks and blood no more for it: it is the prop's `Damage` that
 * does it harm. The prop's own team's fire does it what `g_friendlyFire` allows, and the damage is credited to the
 * client who did it.
 * @param standing False if the prop is already destroyed, and takes none.
 * @return The damage done it, which may be none.
 */
int32_t G_Prop_Damage(GameProp *prop, GameDamage *dmg, bool standing);

/**
 * @brief Scores the prop's destruction, and tells of it: "<pilot> <verb> an enemy <what><place>". The enemy pilot who did
 * it the most damage is credited, with its points, and every other enemy pilot who damaged it with an assist's. If one
 * of its own team destroyed it, with no enemy's hand in it, it costs them what a team kill does. An enemy's is counted
 * toward the objective that it names. A prop of no team is "a", and not "an enemy".
 */
void G_Prop_Score(const GameProp *prop, GameClient *blow, const char *verb, const char *what, const char *place);

/**
 * @brief Forgets the damage that a client did the props, `count` of them, each `size` bytes, as they leave.
 */
void G_Prop_Forget(GameProp *props, size_t size, int32_t count, int32_t client);

/**
 * @brief Scores a downed aircraft: a kill, and its points, to whoever did it the most damage, and an
 * assist's to every other who damaged it. A suicide, a crash nobody else had a hand in, or a
 * teammate's kill, scores as ever.
 */
void G_ClientScoreKill_Aces(GameClient *cl, GameEntity *killer, uint32_t mod);

/**
 * @brief Tells of an aircraft's pilot's death, plainly, with no icon. One whom a pilot is credited with
 * downing, whatever dealt the blow: "was shot down by", or, on the ground, "was destroyed on the ground by".
 * One whom a gun on the ground killed, by the gun, as `G_GroundGun_Title` names it, and by what it is
 * for: a field piece's shell that they flew into, or that found them on the ground; an anti-aircraft gun's
 * flak, "Archie"; or a machine gun's bullets; and "shot up by" the pilot, "and finished by" the gun, if a pilot
 * is credited. And for no one's kill, what it was: a collision with an aircraft or a balloon, a crash, a fire,
 * an explosion, or the aircraft abandoned (`kill`). The few deaths that no aircraft suffers are the common game's.
 */
void G_FormatObituary_Aces(const GameClient *cl, const GameEntity *attacker, uint32_t mod, char *obituary, size_t size);

/**
 * @brief A client who leaves took their damage with them: it credits no one who takes their place.
 */
void G_ClientWillDisconnect_Aces(GameClient *cl);

/**
 * @return True for a bot, which joins the smaller team; a player chooses their team in the respawn
 * menu, by their `team`.
 */
bool G_AutoJoin_Aces(const GameClient *cl);

/**
 * @return False in a practice game, which is a sortie or a campaign mission: the player's own, whose
 * bots come and go as their level brings them and sends them home, and who have no one to be told of
 * them. A match of several players announces whoever joins and leaves.
 */
bool G_ClientAnnounced_Aces(const GameClient *cl);

/**
 * @brief A pilot who asks for another team, by their `team`, joins it as they next spawn, from the
 * respawn menu, with the aircraft they choose there. Changing teams in the air would leave them
 * flying the other team's aircraft.
 */
void G_ClientRequestTeam_Aces(GameClient *cl);

/**
 * @brief Answers `respawn`, which the respawn menu sends, with the team, the aircraft and the spawn
 * the pilot chose by their user info: a spectator joins their team and spawns, and a dead pilot
 * flies again as soon as their respawn delay allows, as though they had pressed fire then.
 */
bool G_HandleClientCommand_Aces(GameClient *cl, const char *cmd);

/**
 * @brief Presses fire for a dead pilot who asked to respawn, each command until they do, since they
 * may ask before their delay is up. A packet carries the request and the user info that names their
 * choice on its reliable channel, ahead of the commands that think, so the spawn sees the choice.
 */
void G_ClientWillThink_Aces(GameClient *cl, const PMoveCmd *cmd);

/**
 * @return True if the pilot has finished a flight, and has not chosen the aircraft of their next: they are
 * of their team, and on its scoreboard, but in no aircraft.
 */
bool G_IsBetweenFlights(const GameClient *cl);

/**
 * @brief Hides the pilot's entity, and the aircraft with it, from everyone, as they die or leave it.
 */
void G_HidePilot(GameEntity *ent);

/**
 * @brief A pilot whose aircraft is on the ground, slower than 30 km/h, ends their flight, as `finishFlight` does: they
 * leave their aircraft, and stay on their team to choose their next (`G_IsBetweenFlights`), with no death, no
 * frags lost and no wreck left. Anywhere else it is as `kill`, a death, and forfeits
 * the flight's points. A bot that has landed runs it, and then spawns again.
 */
void G_FinishFlight(GameClient *cl);

/**
 * @brief Tells the pilot what the flight that they have ended did, landing and all, and the scores as they
 * now stand, which the client game shows them before they choose their next aircraft; or, in a match of a
 * single life, before they play it again.
 */
void G_Debrief(GameClient *cl, GameFlightEnd end);

/**
 * @brief Scores where the pilot ends their flight, if they have flown long enough for it to count: at
 * an open field of their team's, or of no team's, 2 points; on their own team's ground, 1; on the
 * enemy's, or in no man's land, they are taken prisoner. A level with no teams, or ground that
 * charts/<map>/teams.dat does not cover, scores nothing.
 * @return Where they ended it: `FLIGHT_FINISHED` if it counts for nothing, and else everyone is told.
 */
GameFlightEnd G_ScoreLanding(GameClient *cl);

