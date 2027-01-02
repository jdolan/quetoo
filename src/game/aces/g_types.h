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

#include <Objectively/Vector.h>

#include "shared/shared.h"
#include "collision/cm_types.h"
#include "bg_item.h"
#include "bg_pmove.h"
#include "game/game.h"

/**
 * @brief The name this module answers to: its directory under lib/quetoo, and
 * the gameName it advertises.
 */
#define GAME_NAME "aces"

/**
 * @brief The product this module belongs to, which names the config that the client reads and
 * writes while it runs, `aces.cfg`.
 */
#define GAME_PRODUCT "aces"

/**
 * @brief The music that plays in the menus, and wherever a level's playlist is empty: the name of a
 * track below `music/`, without its extension. The client game exports it with `Cg_MenuMusic`, and
 * the game leaves it out of the playlist that it builds for a level.
 */
#define GAME_MENU_MUSIC "aces/hands-across-the-sea"

/**
 * @brief The ash, seen from the air by day, is soot against the sky, which darkens it.
 */
#define CG_ASH_DARKENS 1

/**
 * @brief The picture behind the update screen, in place of Quetoo's hero images.
 */
#define GAME_UPDATE_BACKGROUND "ui/updating.jpg"

/**
 * @brief The cells, in metres, in which a map's buildings are instanced together: a block of a map is over
 * a kilometre wide, and a building is drawn to `cg_buildingDistance`, 512 m. Cells of 128 m are no
 * faster, and Verdun's would be more entities than a view holds, were they drawn at any distance.
 */
#define GAME_MODEL_CELL 256.f

/**
 * @brief The HUD that `cg_hud` stands for when it is "default": an aviator's, `ui/hud/aces`.
 */
#define DEFAULT_HUD "aces"

/**
 * @brief The player model that a client wears by default: the pilot.
 */
#define DEFAULT_PLAYER_MODEL "pilot"

/**
 * @brief Aces plays its own music, in a directory that no other game's music is listed from; and each team's in one of
 * its own within it, by which the game lists it, and the client game plays a pilot their own team's: the names of its
 * tracks begin with it.
 */
#define DEFAULT_MUSIC_DIR "music/aces"
#define GAME_ENTENTE_MUSIC "aces/entente/"
#define GAME_CENTRAL_MUSIC "aces/central/"

/**
 * @brief Its players are pilots, and an AI one is marked so.
 */
#define DEFAULT_AI_NAME_PREFIX "^0[^1AI^0] ^7"

/**
 * @brief The HUD flashes nothing for a wound: its GogglesView keeps the wounds.
 */
#define DEFAULT_DAMAGE_BLEND NULL

/**
 * @name Features that Aces lacks
 * @brief An aircraft carries no hand-held weapon, finds no item in the world, does not walk, plays
 * no gameplay mode of Quetoo's and has no navigation graph to run its bots over. A team is a roundel
 * or a cross rather than a uniform: its pilots keep their own colors.
 * @{
 */
#define G_WEAPONS 0
#define G_PICKUPS 0
#define G_WALKING 0
#define G_GAMEPLAY 0
#define G_NAV 0
#define G_TEAM_COLORS 0
/** @} */

/**
 * @brief A match is played for points, for kills, objectives and patrols held, as the scoreboard has them.
 */
#define GAME_RESULTS 1
#define GAME_FRAGS_NAME "Kills"

/**
 * @brief The minutes a level is played for, when neither `g_timeLimit` nor the level gives its own.
 * An hour, as a sortie is long and a scenario is played through rather than to a score.
 */
#define GAME_TIME_LIMIT 60

/**
 * @brief Game protocol version (protocol minor version). To be incremented
 * whenever the game protocol changes.
 */
#define PROTOCOL_MINOR 1078

/**
 * @brief Chat flags, carried opaquely by SV_CMD_CHAT. The engine does not interpret these; teams
 * are a game concern, as CS_TEAM_INFO is, so a module defines whatever channels it supports.
 */
#define CHAT_TEAM 0x01 // addressed to a team rather than to everyone

/**
 * @brief Voice channels, carried opaquely by CL_CMD_VOICE. The client game names them when it
 * transmits and the game answers for them when the server asks who may hear.
 */
#define VOICE_CHANNEL_ALL 0
#define VOICE_CHANNEL_TEAM 1

typedef enum {
  SV_CMD_SOUND = SV_CMD_CGAME,
  SV_CMD_MUZZLE_FLASH,
  SV_CMD_TEMP_ENTITY,
  SV_CMD_VIEW_KICK,
  SV_CMD_CENTER_PRINT,
  SV_CMD_SCORES,
  SV_CMD_SNAP_ANGLES,
  SV_CMD_MATCH_STATS, // [long] damage dealt, [long] damage taken, [byte] count, then [byte] tag, [long] shots, [long] hits, [long] damage, [short] kills each
  SV_CMD_AIRCRAFT_EFFECT, // [byte] GameAircraftEffect, then its payload
  SV_CMD_DEBRIEF, // [byte] GameFlightEnd, [string] the aerodrome, or who shot them down, [long] milliseconds aloft, [short] points, [short] objective points, [short] kills, [short] assists, [byte] whether it was their last: the flight that the pilot has finished
  SV_CMD_WAKES, // [long] the time, in milliseconds, [byte] count, then each wake: [byte] client, [byte] propeller, [position] start, [short] age and [short] span, in milliseconds, then its `PMoveWakeCode`: 3 [short] reach, 3 [char] axis, [byte] radius, [byte] speed, [char] swirl; sent unreliably
} GameServerPacketCmd;

/**
 * @brief How a pilot's flight ended: where they finished it, which scores it, or with their death.
 */
typedef enum {
  FLIGHT_FINISHED, // too soon to count, or where the level does not say whose ground it is
  FLIGHT_HOME, // at an open field of their team's, or of no team's
  FLIGHT_BEHIND_LINES, // elsewhere on their team's ground
  FLIGHT_CAPTURED, // on the enemy's, or in no man's land, where they are taken prisoner
  FLIGHT_KILLED // shot down, or crashed
} GameFlightEnd;

/**
 * @brief The effects of aircraft and their weapons, which the client game draws to their scale,
 * in metres, where the common ones are drawn to a player's.
 */
typedef enum {
  AE_GUNFIRE, // [short] entity, [byte] gun (a fixed gun, or MAX_AIRCRAFT_GUNS plus a mount's number), [short] bullet, [position] the bullet's velocity
  AE_HIT, // [short] bullet, [position] point, [dir] normal: a bullet striking an aircraft
  AE_BURST, // [position] origin, [byte] the bomb's type, its index for Pm_Bomb, [byte] whether it throws earth: a bomb bursting
  AE_CRASH, // [position] origin, [position] the velocity it struck at, [short] entity: an aircraft crashing, and its wreck, or -1
  AE_IMPACT, // [short] bullet, [position] point, [dir] normal, [byte] whether it throws earth: a bullet striking the world
  AE_SPLASH, // [position] point: a bullet entering water, which it goes on through
  AE_BALLOON_CRASH, // [position] origin: a burning balloon striking the ground
  AE_ARTILLERY_FIRE, // [position] muzzle, [position] direction, [byte] calibre in millimetres, [short] fuse in milliseconds, or 0: an artillery piece firing, and an anti-aircraft gun's shell, which the client game flies on its fuse
  AE_SHELL_BURST, // [position] point, [byte] calibre in millimetres, [byte] whether it throws earth: a shell bursting
  AE_ARTILLERY_DESTROYED, // [position] origin: an artillery piece destroyed, and its ammunition
  AE_FLAK_BURST, // [position] point: an anti-aircraft gun's shell bursting in the air
  AE_GROUND_GUNFIRE, // [position] muzzle, [short] bullet, [position] the bullet's velocity: a machine gun on the ground firing
  AE_HANGAR_DESTROYED, // [position] its middle, [byte] half its extent east to west in metres, [byte] half its extent north to south: a hangar blown up
  AE_VEHICLE_DESTROYED, // [position] its middle, [byte] half its extent east to west in metres, [byte] half its extent north to south: a vehicle, a train car or a vessel destroyed
  AE_TREE, // [position] point, [byte] the speed in metres a second, to 255: an aircraft in a tree, a trunk's or a crown's, once for each meeting
} GameAircraftEffect;

/**
 * @brief What an artillery piece is for, which `CS_ARTILLERY` publishes and the chart draws it by: a
 * field gun or a howitzer, `func_artillery`, shells the ground; an anti-aircraft gun, `func_flak`, fires
 * flak at aircraft; and a machine gun, `func_machine_gun_nest`, fires at them too, lower and nearer.
 */
typedef enum {
  ARTILLERY_FIELD,
  ARTILLERY_FLAK,
  ARTILLERY_MACHINE_GUN,
} GameArtilleryRole;

/**
 * @brief The fields of `EntityState` that a balloon carries its own state in, which no other field
 * of a balloon's needs: its char, from 0, whole, to 255, burned black; its livery, 0 for neither
 * team's, else one more than the team's id; and the point its tether is winched to, or zero for
 * none.
 */
#define BALLOON_CHAR animation1
#define BALLOON_LIVERY animation2
#define BALLOON_WINCH termination

/**
 * @brief The field of `EntityState` that an aircraft parked on a field, a `func_aircraft`, carries which aircraft it
 * is in: its index in the roster, plus one, so that none is 0. The client game draws it as that aircraft, at rest,
 * from its model, which is its entity's `model1`.
 */
#define PARKED_AIRCRAFT animation1

/**
 * @brief The field of `EntityState` that a vehicle, a car of a train or a vessel carries which skin its model wears in:
 * the civilian's, which is its model as it stands, the Entente's or the Central Powers' (one more than the team's id),
 * or a wreck's, burnt out.
 */
#define VEHICLE_SKIN animation2

enum {
  VEHICLE_SKIN_CIVILIAN = 0,
  VEHICLE_SKIN_TEAM1 = 1,
  VEHICLE_SKIN_TEAM2 = 2,
  VEHICLE_SKIN_WRECK = 3,
};

/**
 * @brief The field of `EntityState` that an aircraft carries where its pilot looks in, as `Pm_Look` has
 * it, so that every client sees them turn their head: the pitch in `x`, and the bearing in `y`. Its `z`
 * is `AIRCRAFT_MIXTURE`.
 */
#define AIRCRAFT_LOOK termination

/**
 * @brief The field of `EntityState` that an aircraft carries its engine's mixture in: its
 * Pm_MixtureExcess while the engine runs, in twentieths, else 0, so that every client sees a rich
 * engine's smoke, and hears a misfiring one cough. `AIRCRAFT_LOOK` leaves it this component.
 */
#define AIRCRAFT_MIXTURE termination.z

/**
 * @brief The field of `EntityState` that an aircraft carries which of its gunners are killed in, as
 * `Pm_KilledGunners` encodes them, by which the client game has them die. Its pilot's legs, whose
 * sequence the field is, sit in flight, and the client game knows it without being told.
 */
#define AIRCRAFT_GUNNERS animation2

/**
 * @brief The field of `EntityState` that an airship carries which sections of its hull have been set alight, as
 * `G_AirshipLit` has them, a bit for each, the nose's the first, so that the client game lights each as it burns and
 * keeps it black after: a section stays set once it is alight, so a client that arrives late, or a demo that is
 * sought, has no history to keep. It is `AIRCRAFT_MIXTURE`'s field, which an airship has no use for, having no
 * mixture to show, and which the client game reads for an aeroplane alone. It is written for an airship alone, and an
 * aeroplane's is as it was; every other field of an aircraft's entity has a reader of its own: `animation1` and
 * `animation2` are its crew's torsos' and legs' animations, `data` is its controls and its engine's speed, and
 * `termination`'s `x` and `y` are where its pilot looks.
 */
#define AIRCRAFT_BURNING termination.z

/**
 * @brief The models of the guns that fire at aircraft: the base of each, on which the client game stands its mount, which
 * turns with the entity, and its gun, which its pitch tilts, too, about its trunnions, so many metres above its origin.
 */
#define FLAK_MODEL "models/mapobjects/artillery/aa-gun/base.obj"
#define FLAK_TRUNNIONS 1.55f
#define NEST_MODEL "models/mapobjects/artillery/machine-gun/base.obj"
#define NEST_TRUNNIONS 1.75f

/**
 * @brief The model of a searchlight's entity: its trailer, about its lamp, on which the client game stands the yoke, which
 * turns, and the drum, which turns and tilts.
 */
#define SEARCHLIGHT_MODEL "models/mapobjects/searchlight/base.obj"

/**
 * @brief Half the angle of a searchlight's beam, in degrees.
 */
#define SEARCHLIGHT_BEAM 1.2f

/**
 * @brief The sections that an airship's hull is cut into along its length, nose to tail, for its gas and its fire.
 */
#define G_AIRSHIP_SECTIONS 8

/**
 * @brief The field of `EntityState` that an artillery shell carries its calibre in, in millimetres, by
 * which the client game scales its model.
 */
#define SHELL_CALIBRE animation1

/**
 * @brief Game-specific client protocol commands. These are parsed directly by
 * the game module.
 */
typedef enum {
  CL_CMD_EXAMPLE = CL_CMD_CGAME,
} GameClientPacketCmd;

/**
 * @brief The name of the map list generated by the user interface.
 */
#define MAP_LIST_UI "maps.ui.lst"

/**
 * @brief The number of CS_CORPSES slots. Each client holds one, published with the client info
 * that their corpses wear, so that a corpse is unaffected by its owner changing skin or
 * disconnecting. A slot is free once no client holds it and no corpse names it. It MUST be a
 * power of two above MAX_CLIENTS, and MUST fit EntityState::client.
 */
#define MAX_CORPSES 128

/**
 * @brief ConfigStrings that are local to the game module.
 */
#define CS_GAMEPLAY  (CS_GAME + 0)  // gameplay string
#define CS_TEAM_INFO (CS_GAME + 1)  // team info, separated by \ (name\color\name\color, etc)
#define CS_TIME      (CS_GAME + 2)  // map time
#define CS_NUM_TEAMS (CS_GAME + 3)  // number of teams (0 - MAX_TEAMS)
#define CS_TIME_UP   (CS_GAME + 4)  // map time, counting up
#define CS_ITEM_SET  (CS_GAME + 5)  // active item set (GameItems)
#define CS_VOTE      (CS_GAME + 6)  // the vote in progress (bg_vote.h)
#define CS_NEXT_MAP  (CS_GAME + 7)  // the intermission's map candidates and tally (bg_intermission.h)
#define CS_ITEM_TIMER_MEGA (CS_GAME + 8)  // seconds until the next mega health respawns (g_itemTimers)
#define CS_ITEM_TIMER_QUAD (CS_GAME + 9)  // seconds until the next quad damage respawns (g_itemTimers)
#define CS_ITEM_TIMER_INVULNERABILITY (CS_GAME + 10) // seconds until the next invulnerability respawns (g_itemTimers)
#define CS_ITEM_TIMER_INVISIBILITY (CS_GAME + 11) // seconds until the next invisibility respawns (g_itemTimers)
#define CS_TEAM_STATE (CS_GAME + 12) // each team's score, separated by \, and after a ':' what a feature adds (CTF: its flag)
#define CS_CORPSES   (CS_GAME + 13) // the client info that corpses wear, MAX_CORPSES wide
#define CS_WIND      (CS_CORPSES + MAX_CORPSES) // the wind: speed, direction, gust and turbulence (Pm_SetWind)

/**
 * @brief The most aerodromes a level has, each a `func_aerodrome`, published in `CS_AERODROMES`.
 */
#define MAX_AERODROMES 16

/**
 * @brief The aerodromes, MAX_AERODROMES wide, each an info string: its `name`, which the `spawn`
 * setting chooses it by; its `team`, the id of the team whose it is, or `TEAM_NONE`; `air`, 1 for
 * one aloft, whose pilots start in the air; its `entity`, the number of the brush entity that bounds
 * it; its `spawns`, the number of its spawn points; its `aircraft`, the names of those it keeps,
 * separated by spaces, or `PM_AIRCRAFT_ALL` for every aircraft of its team's; the `origin` of one aloft
 * that a scenario adds, which has no brush; and `closed`, while it is.
 */
#define CS_AERODROMES (CS_WIND + 1)

/**
 * @brief The aircraft the roster holds, at most.
 */
#define MAX_AIRCRAFT 64

/**
 * @brief The most crews that a flight flies: a leader and its wingmen. The sortie's form asks no more of a flight than
 * this, which the game would cut to it in silence.
 */
#define MAX_FLIGHT_CREWS 8

/**
 * @brief The liveries of one aircraft that a pilot or a bot chooses among, its default included: the
 * respawn menu offers this many, as the swap commands step through, and the bots choose among.
 */
#define MAX_AIRCRAFT_LIVERIES 32

/**
 * @brief The names of the roster's aircraft that one config string of it holds, at most, which fit it
 * however long they are; and the config strings that the whole roster takes.
 */
#define AIRCRAFT_PER_STRING 8
#define MAX_AIRCRAFT_STRINGS (MAX_AIRCRAFT / AIRCRAFT_PER_STRING)

static_assert(AIRCRAFT_PER_STRING * MAX_QPATH <= MAX_STRING_CHARS, "The aircraft's names exceed their config string");

/**
 * @brief The roster, MAX_AIRCRAFT_STRINGS wide: the aircraft's names, separated by spaces, in order, as
 * the server read them from its files, AIRCRAFT_PER_STRING to each. `STAT_AIRCRAFT` and every other
 * aircraft index count in this order, and the client orders its own roster to match.
 */
#define CS_AIRCRAFT (CS_AERODROMES + MAX_AERODROMES)

/**
 * @brief The aids that the server allows its pilots, as the decimal of their `GameRealism` bits: the
 * same for every pilot, and published as the level is configured and as its `g_allow*` cvars change.
 */
#define CS_REALISM (CS_AIRCRAFT + MAX_AIRCRAFT_STRINGS)

/**
 * @brief The time of day, which places the sun: the time at an epoch of the level's time, the rate at
 * which the day passes, the day of the year, the latitude and the bearing of north, which aces's
 * compass has at +y (`WEATHER_SUN_FORMAT`). The time at any moment follows from it, so it is
 * published only as the level is configured and as its cvars change, by every game, in g_weather.c.
 */
#define CS_SUN (CS_REALISM + 1)

/**
 * @brief The precipitation: how hard it rains and snows, and how thickly ash falls
 * (`WEATHER_PRECIPITATION_FORMAT`), which every game publishes, in g_weather.c.
 */
#define CS_PRECIPITATION (CS_SUN + 1)

/**
 * @brief The cloud banks: their cover, base, top and seed (`WEATHER_CLOUDS_FORMAT`), from which the
 * game and each client build the same field of clouds.
 */
#define CS_CLOUDS (CS_PRECIPITATION + 1)

/**
 * @brief The most artillery pieces a level stands, published in `CS_ARTILLERY`: its field guns and
 * howitzers, `func_artillery`, its anti-aircraft guns, `func_flak`, and its machine guns,
 * `func_machine_gun_nest`, together.
 */
#define MAX_ARTILLERY 72

/**
 * @brief The artillery pieces, MAX_ARTILLERY wide, each an info string: its `name`, or none; its `title`,
 * what it is, which marks it without a name; its `team`,
 * the id of the team whose it is, or `TEAM_NONE`; its `piece`, the index of the piece it is; its `role`,
 * what it is for, as `GameArtilleryRole`; its `entity`, the number of its entity; its `origin`, at its
 * foot; and `destroyed`, 1 once it is.
 */
#define CS_ARTILLERY (CS_CLOUDS + 1)

/**
 * @brief The most combat air patrols a level has, each a `func_cap`, published in `CS_CAPS`.
 */
#define MAX_CAPS 4

/**
 * @brief The combat air patrols, MAX_CAPS wide, each an info string: its `name`, or none; its `origin`,
 * its middle; its `radius` and its `height`, in metres, which make the cylinder of sky about it; its
 * `team`, the id of the team that holds it now, by flying more aircraft in it than the other, or
 * `TEAM_NONE`; and `held`, the whole seconds that team has held it since it last took it, toward the
 * next minute's points.
 */
#define CS_CAPS (CS_ARTILLERY + MAX_ARTILLERY)

/**
 * @brief The scenario's brief: the worldspawn's `brief`, a few lines of text that tell the pilot what the
 * level is for and how to win it, as the respawn menu shows them. Empty where the level has none.
 */
#define CS_BRIEF (CS_CAPS + MAX_CAPS)

/**
 * @brief The planes of the level's scripted flights that a human may take over: the numbers of the clients, in
 * decimal and separated by spaces, of the bots that pilot them in the air. The chart pulses them. Empty with none.
 */
#define CS_FLIGHTS (CS_BRIEF + 1)

/**
 * @brief The level's mission, an info string, or empty where the level is none: the player's `team`, and its
 * `id`; the `aircraft` that they fly it in and the `field` they fly it from; `won`, 1 once it is won, or 0 once it
 * is lost; and `reason`, why it was lost, where it says.
 */
#define CS_MISSION (CS_FLIGHTS + 1)

/**
 * @brief The level's trees, as the game placed them: their count, in decimal, and their hash, in sixteen
 * hex digits, separated by a space. The client game compares them with its own, and warns where they differ.
 * Empty where the level has none.
 */
#define CS_TREES (CS_MISSION + 1)

static_assert(CS_TREES + 1 <= MAX_CONFIG_STRINGS, "Aces configstrings exceed the game's");

/**
 * @brief Player state statistics (inventory, score, etc). Aces's own describe the pilot's own
 * aircraft, as finely as their prediction and their instruments need it: an engine's rpm to the
 * revolution, a control surface's health to the thousandth. The entity's `s.data` carries every
 * aircraft's coarsely, for drawing it: its rpm to ten, a surface only as lost or not. The two overlap
 * by design, each for its own reader.
 */
typedef enum {
  /**
   * @brief Quetoo's item stats, the armour, the pickup message and the powerups, of which a pilot
   * has none, but which the shared HUD names: `G_WriteItemStats_Aces` writes none of them, so they
   * share one slot, which reads 0, as none, and the slots they would take are aces's own.
   */
  STAT_ARMOR,
  STAT_DAMAGE_ARMOR = STAT_ARMOR,
  STAT_INVISIBILITY_TIME = STAT_ARMOR,
  STAT_INVULNERABILITY_TIME = STAT_ARMOR,
  STAT_PICKUP = STAT_ARMOR,
  STAT_QUAD_TIME = STAT_ARMOR,

  STAT_CHASE,
  STAT_DAMAGE_HEALTH,
  STAT_DAMAGE_INFLICT,
  STAT_DEATHS,
  STAT_FRAGS,
  STAT_HEALTH,
  STAT_PING,
  STAT_RESPAWN,
  STAT_SCORES,
  STAT_SPECTATOR,
  STAT_TEAM,
  STAT_TIME,
  STAT_WEAPON,

  /**
   * @brief The aircraft the client flies, its index in the roster, `CS_AIRCRAFT`.
   */
  STAT_AIRCRAFT,

  /**
   * @brief The fraction, in thousandths, of its rated power that the engine can deliver as it is:
   * worn, hot or cold, or out of fuel. The throttle, the mixture and the altitude are the flight
   * model's own.
   */
  STAT_ENGINE_POWER,

  /**
   * @brief The engine's health, in thousandths: what wear and damage have left of its peak power.
   */
  STAT_ENGINE_HEALTH,

  /**
   * @brief The engine's speed, in revolutions per minute.
   */
  STAT_ENGINE_RPM,

  /**
   * @brief The engine's temperature, in tenths of a degree Celsius: its coolant's, or a rotary's
   * cylinders'.
   */
  STAT_ENGINE_TEMPERATURE,

  /**
   * @brief The health of the control surfaces, in thousandths: none is shot away.
   */
  STAT_ELEVATOR,
  STAT_AILERONS,
  STAT_RUDDER,

  /**
   * @brief The client's points, which a kill and an assist add to: the HUD's one counter, in place of
   * frags.
   */
  STAT_SCORE,

  /**
   * @brief The aircraft's mass, in kilograms, with its crew, fuel, bullets and bombs: what the flight
   * model accelerates, which a bomber loses as it drops its bombs.
   */
  STAT_MASS,

  /**
   * @brief The structures the aircraft has broken up into, as `PMoveLostSurfaces`: the left wings, the
   * right wings, the tail. What is left of it flies without their lift, control and stability.
   */
  STAT_BROKEN,

  /**
   * @brief The health of the airframe, its wings and fuselage, in thousandths: what the bullets
   * through them have left of its strength, until it breaks up. The movement shakes it the harder
   * the less is left.
   */
  STAT_AIRFRAME,

  /**
   * @brief 1 while the engine's magnetos are on. With them off the engine delivers no power, and
   * turns over only as the air windmills its propeller. They are off for an aircraft that stands on
   * its field with its engine stopped, until its pilot starts it, and on for one that arrives
   * running. The pilot sets them, and the server holds them, as the `setMagnetos` command sets them;
   * the flight model reads them, on the server and in the client's prediction alike.
   */
  STAT_MAGNETOS,

  /**
   * @brief 1 while the auto-level is engaged: the aircraft works its own stick and rudder to roll its
   * wings level and hold its flight path level, as far as its wing allows short of the stall. The
   * throttle stays the pilot's. The pilot engages it, and the server holds it, as the `setAutoLevel`
   * command sets it; a bot engages it as it stalls.
   */
  STAT_AUTO_LEVEL,

  /**
   * @brief How far the engine is starved of fuel by negative g, in thousandths, from none to out:
   * the pilot hears their own engine cough by it, as a lean one does.
   */
  STAT_ENGINE_STARVED,

  /**
   * @brief How much of an airship's gas it has lost, in thousandths, from none to all: what lifts it, and what
   * its flight model reads, on the server and in the client's prediction alike. Of an aeroplane, nothing.
   */
  STAT_GAS_LOST,
} GameStat;

_Static_assert(STAT_GAS_LOST < MAX_STATS, "the aces stats must fit the stat array");

/**
 * @brief The bits of `CS_REALISM`: the aids that the server allows its pilots, each as its
 * `g_allow*` cvar decides. A client honours a bit that is clear by withholding the aid.
 */
typedef enum {
  REALISM_ICONS = 1 << 0,
  REALISM_AUTO_MIXTURE = 1 << 1,
  REALISM_AUTO_RADIATOR = 1 << 2,
  REALISM_AUTO_LEVEL = 1 << 3,
  REALISM_CHART = 1 << 4,
} GameRealism;

/**
 * @brief Forces a statistic field to be re-sent, even if the value has not changed.
 */
#define STAT_TOGGLE_BIT 0x4000

/**
 * @brief Muzzle flashes are bound to the entity that created them. This allows
 * the protocol to forego sending the origin and angles for the effect, as they
 * can be inferred from the referenced entity. Entities that the server does not
 * transmit send `MUZZLE_FLASH_WORLD` in place of an entity number, followed by
 * the origin and direction of the flash.
 */
#define MUZZLE_FLASH_WORLD -1

/**
 * @brief The muzzle flash effects the client game can render.
 */
typedef enum {
  MZ_BLASTER,
  MZ_SHOTGUN,
  MZ_SUPER_SHOTGUN,
  MZ_MACHINEGUN,
  MZ_GRENADE_LAUNCHER,
  MZ_ROCKET_LAUNCHER,
  MZ_HYPERBLASTER,
  MZ_LIGHTNING,
  MZ_RAILGUN,
  MZ_BFG10K,
  MZ_LOGOUT,

  MZ_QUAKE_SHOTGUN,
  MZ_QUAKE_SUPER_SHOTGUN,
  MZ_QUAKE_NAILGUN,
  MZ_QUAKE_SUPER_NAILGUN,
  MZ_QUAKE_GRENADE_LAUNCHER,
  MZ_QUAKE_ROCKET_LAUNCHER,

  MZ_QUAKE2_BLASTER,
  MZ_QUAKE2_SHOTGUN,
  MZ_QUAKE2_SUPER_SHOTGUN,
  MZ_QUAKE2_MACHINEGUN,
  MZ_QUAKE2_GRENADE_LAUNCHER,
  MZ_QUAKE2_ROCKET_LAUNCHER,
  MZ_QUAKE2_HYPERBLASTER,
  MZ_QUAKE2_RAILGUN,
  MZ_QUAKE2_BFG,
  MZ_QUAKE2_CHAINGUN1,
  MZ_QUAKE2_CHAINGUN2,
  MZ_QUAKE2_CHAINGUN3,

  MZ_LASER,
} GameMuzzleFlash;

/**
 * @brief Temporary entities are positional events that are not explicitly
 * bound to a game entity (`GameEntity`). Examples are explosions, certain weapon
 * trails and other short-lived effects.
 */
typedef enum {
  TE_TELEPORT,
  TE_BLASTER,
  TE_TRACER,
  TE_BULLET,
  TE_BLOOD,
  TE_SPARKS,
  TE_HYPERBLASTER,
  TE_LIGHTNING_DISCHARGE,
  TE_RAIL,
  TE_EXPLOSION,
  TE_BUBBLES,
  TE_BFG_LASER,
  TE_BFG_LASER_DEAD,
  TE_BFG,
  TE_GIB,
  TE_RIPPLE,
  TE_NAIL,
  TE_QUAKE2_BLASTER,
  TE_QUAKE2_HYPERBLASTER,
  TE_QUAKE2_ROCKET_EXPLOSION,
  TE_QUAKE2_GRENADE_EXPLOSION,
  TE_QUAKE2_BFG_LASER,
  TE_QUAKE2_BFG_EXPLOSION,
  TE_QUAKE2_BFG_BIGEXPLOSION,
  TE_QUAKE2_RAIL
} GameTempEntity;

/**
 * @brief Sound playback flags.
 */
#define SOUND_ENTITY    (1 << 0)
#define SOUND_ORIGIN    (1 << 1)
#define SOUND_PITCH     (1 << 2)
#define SOUND_GAIN      (1 << 3)
#define SOUND_RELATIVE  (1 << 4)

/**
 * @brief Sound playback dispatch. Sounds may be associated with an entity, or simply positioned.
 */
typedef struct {
  /**
   * @brief ConfigString index of the sample to play.
   */
  int32_t index;

  /**
   * @brief Sound flags; see SOUND_*.
   */
  int32_t flags;

  /**
   * @brief Entity to bind the sound to for positioning.
   */
  const struct GameEntity *entity;

  /**
   * @brief Sound origin, takes precedence over the entity origin.
   */
  const Vec3 *origin;

  /**
   * @brief Pitch shift in tones; 8 tones per octave.
   */
  int8_t pitch;

  /**
   * @brief Gain scalar in [0, 1]; 0 means use the default (1.0).
   */
  float gain;
} GamePlaySound;

/**
 * @brief Player scores are transmitted as binary to the client game module.
 */
typedef struct {
  /**
   * @brief Client number.
   */
  uint16_t client;

  /**
   * @brief Round-trip latency in milliseconds.
   */
  int16_t ping;

  /**
   * @brief Team or player color hue.
   */
  int16_t color;

  /**
   * @brief Number of frags.
   */
  int16_t frags;

  /**
   * @brief Points, by which the scoreboard sorts: frags, and in capture the flag, the
   * points of the flag events.
   */
  int16_t score;

    /**
   * @brief Number of deaths.
   */
  uint16_t deaths;

  /**
   * @brief Score flags.
   */
  uint8_t flags;

  /**
   * @brief Team index.
   */
  uint8_t team;

  /**
   * @brief Number of assists.
   */
  uint16_t assists;

  /**
   * @brief Time aloft, in minutes.
   */
  uint16_t flightTime;

  /**
   * @brief Objective points: what the pilot, or the team, scored toward the mission's objectives,
   * which the objective limit ends a match by.
   */
  uint16_t objectives;

  /**
   * @brief Times taken prisoner.
   */
  uint16_t captured;
} GameScore;

/**
 * @brief Player scores flags.
 */
#define SCORE_SPECTATOR (1 << 2)
#define SCORE_AGGREGATE (1 << 3)

/**
 * @brief Game-specific entity events.
 */
typedef enum {
  EV_CLIENT_TELEPORT = EV_GAME,
  EV_CLIENT_DROWN,
  EV_CLIENT_FALL,
  EV_CLIENT_FALL_FAR,
  EV_CLIENT_FOOTSTEP,
  EV_CLIENT_GURP,
  EV_CLIENT_JUMP,
  EV_CLIENT_LAND,
  EV_CLIENT_SIZZLE,
  EV_ITEM_RESPAWN,
  EV_ITEM_PICKUP,
  EV_CLIENT_RAGDOLL,
} GameEntityEvent;

/**
 * @brief Game-specific entity state effects.
 */
#define EF_ROTATE          (EF_GAME << 0) // rotate on z
#define EF_BOB             (EF_GAME << 1) // bob on z
#define EF_INACTIVE        (EF_GAME << 2) // inactive icon for when input is not going to game
#define EF_BEAM            (EF_GAME << 3) // overloads oldOrigin for endpoint
#define EF_CORPSE          (EF_GAME << 4) // to differentiate own corpse from self
#define EF_SPAWN_PROTECTION (EF_GAME << 5) // yellow shell
#define EF_QUAD            (EF_GAME << 6) // blue-green shell
#define EF_ENGINE_SMOKE    (EF_GAME << 7) // an aircraft's engine smokes, worn or damaged
#define EF_ENGINE_FIRE     (EF_GAME << 8) // an aircraft's engine burns; on a balloon, which is no client, it burns
#define EF_FLARE           (EF_GAME << 9) // a signal flare, burning
#define EF_BOMB            (EF_GAME << 10) // a bomb, falling
#define EF_DESPAWN         (EF_GAME << 11) // translucent
#define EF_LIGHT           (EF_GAME << 12) // colored light
#define EF_LIGHT_PULSE     (EF_GAME << 13) // pulse EF_LIGHT radius
#define EF_TEAM_TINT       (EF_GAME << 14) // tint by the team color provided
#define EF_INVISIBILITY    (EF_GAME << 15) // ring of shadows (invisible shell)
#define EF_INVULNERABILITY (EF_GAME << 16) // invulnerability shell
#define EF_MODULATE        (EF_GAME << 17) // boost mesh brightness; mirrored in r_types.h
#define EF_HEAD            (EF_GAME << 18) // a client's head giblet, whose client is s.client
// an aircraft's engine's condition, one at a time: nearly destroyed, with EF_ENGINE_SMOKE; above its
// safe temperature, if water-cooled; or delivering no power, both bits. The game's bits end at
// EF_GAME << 20: the renderer's own begin with EF_SELF, at 1 << 23, which entity effects reach
#define EF_ENGINE_HEAVY    (EF_GAME << 19)
#define EF_ENGINE_STEAM    (EF_GAME << 20)
#define EF_ENGINE_OUT      (EF_ENGINE_HEAVY | EF_ENGINE_STEAM)
#define EF_ENGINE_STATE    EF_ENGINE_OUT

/**
 * @brief The lightning gun overrides animation1 to inform the client what
 * kind of trail to render.
 */
#define LIGHTNING_NO_HIT    0
#define LIGHTNING_SOLID_HIT 1

/**
 * @brief Game-specific entity state trails.
 */
typedef enum {
  TRAIL_BLASTER = TRAIL_GAME,
  TRAIL_GRENADE,
  TRAIL_ROCKET,
  TRAIL_HYPERBLASTER,
  TRAIL_LIGHTNING,
  TRAIL_BFG,
  TRAIL_TELEPORTER,
  TRAIL_GIB,
  TRAIL_FIREBALL,
  TRAIL_PLAYER_SPAWN,
  TRAIL_QUAKE_NAIL,
  TRAIL_QUAKE_GRENADE,
  TRAIL_LASER,
  TRAIL_QUAKE2_HYPERBLASTER,
  TRAIL_SEARCHLIGHT, // a searchlight, alight: its beam points as its entity does
} GameEntityTrail;

/**
 * @brief Scoreboard background color hues.
 */
#define TEAM_COLOR_RED    COLOR_HUE_RED
#define TEAM_COLOR_BLUE   COLOR_HUE_BLUE
#define TEAM_COLOR_YELLOW COLOR_HUE_YELLOW
#define TEAM_COLOR_GREEN  COLOR_HUE_GREEN

/**
 * @brief Team ID
 */
typedef enum {
  TEAM_NONE = -1,
  TEAM_RED,
  TEAM_BLUE,
  TEAM_YELLOW,
  TEAM_GREEN,

  MAX_TEAMS
} GameTeamId;

/**
 * @brief Entity state model number to indicate that the entity is a client.
 * When this is set, the model should be resolved from `CS_CLIENTS`.
 */
#define MODEL_CLIENT 0xff

/**
 * @brief Weapon handedness.
 */
typedef enum {
  HAND_CENTER,
  HAND_RIGHT,
  HAND_LEFT
} GameHand;

/**
 * @brief Game modes. These are selected via `g_gameplay` and sent to client via ConfigString.
 * @details `GAMEPLAY_TEAMS` is a high bit OR'd onto a base mode to indicate that
 * teams are enabled, e.g. `GAMEPLAY_TEAM_DEATHMATCH` is `GAMEPLAY_DEATHMATCH | GAMEPLAY_TEAMS`.
 * Code that needs only the base mode MUST mask it off, e.g. `gameplay & ~GAMEPLAY_TEAMS`.
 */
typedef enum {
  GAMEPLAY_DEATHMATCH = 0,
  GAMEPLAY_INSTAGIB = 1,
  GAMEPLAY_ARENA = 2,
  GAMEPLAY_DUEL = 3,

  GAMEPLAY_TEAMS = (1 << 3),

  GAMEPLAY_TEAM_DEATHMATCH = GAMEPLAY_DEATHMATCH | GAMEPLAY_TEAMS,
  GAMEPLAY_TEAM_INSTAGIB = GAMEPLAY_INSTAGIB | GAMEPLAY_TEAMS,
  GAMEPLAY_TEAM_ARENA = GAMEPLAY_ARENA | GAMEPLAY_TEAMS
} GamePlayId;

/**
 * @brief One of the seven modes `GamePlayId` defines, paired with the
 * canonical `g_gameplay` cvar string and menu label for it.
 */
typedef struct {
  GamePlayId id;
  const char *name;
  const char *label;
} GamePlay;

/**
 * @brief The canonical table of every gameplay mode, in menu order. Defined
 * identically in every module's `g_types.h`, so `game.so` and `cgame.so` each
 * get their own compiled copy through header inclusion - no cross-binary
 * linkage, and no drift, since it is one source text.
 */
static const GamePlay gameplays[] = {
  { GAMEPLAY_DEATHMATCH,      "deathmatch",      "Deathmatch" },
  { GAMEPLAY_TEAM_DEATHMATCH, "team_deathmatch", "Team Deathmatch" },
  { GAMEPLAY_INSTAGIB,        "instagib",        "Instagib" },
  { GAMEPLAY_TEAM_INSTAGIB,   "team_instagib",   "Team Instagib" },
  { GAMEPLAY_ARENA,           "arena",           "Arena" },
  { GAMEPLAY_TEAM_ARENA,      "team_arena",      "Team Arena" },
  { GAMEPLAY_DUEL,            "duel",            "Duel" },
};

/**
 * @brief Item sets select which weapon and ammo roster a map uses.
 */
typedef enum {
  ITEMS_DEFAULT,
  ITEMS_QUAKE,
  ITEMS_QUAKE2,
  ITEMS_QUETOO
} GameItems;

// GameItemType and GameItemTag are defined in bg_item.h

/**
 * @brief Weapon flags provide hints to indicate weapon use.
 */
typedef enum {
  WF_PROJECTILE  = (1 << 0),
  WF_HITSCAN     = (1 << 1),
  WF_TIMED       = (1 << 2),
  WF_EXPLOSIVE   = (1 << 3),
  WF_SHORT_RANGE = (1 << 4),
  WF_MED_RANGE   = (1 << 5),
  WF_LONG_RANGE  = (1 << 6)
} GameWeaponFlags;

/**
 * @brief Armor attributes.
 */
typedef struct {
  /**
   * @brief Armor type tag.
   */
  GameItemTag tag;

  /**
   * @brief Protection fraction against normal damage.
   */
  float normalProtection;

  /**
   * @brief Protection fraction against energy damage.
   */
  float energyProtection;
} GameArmorInfo;

/**
 * @brief The contents of a dropped backpack.
 */
typedef struct {
  /**
   * @brief The weapons carried, one bit per weapon, indexed by `tag - WEAPON_FIRST`.
   */
  uint64_t weapons;

  /**
   * @brief The ammo carried, indexed by `tag - AMMO_FIRST`.
   */
  int16_t ammo[AMMO_TOTAL];
} GameBackpack;

static_assert(WEAPON_TOTAL <= 64, "GameBackpack::weapons holds one bit per weapon");

#if defined(__G_LOCAL_H__)

/**
 * @brief This file will define the game-visible definitions of `GameClient`
 * and `GameEntity`. They are much larger than the server-visible definitions,
 * which are intentionally truncated stubs.
 */
typedef struct GameClient GameClient;
typedef struct GameEntity GameEntity;

/**
 * @brief Spawn flags for `GameEntity` are set in the level editor.
 */
#define SF_ITEM_TRIGGER        0x00000001
#define SF_ITEM_NO_TOUCH       0x00000002
#define SF_ITEM_HOVER          0x00000004
#define SF_ITEM_HAZARD_RESPAWN 0x00000008

/**
 * @brief These spawn flags are actually set by the game module on entities
 * that are programmatically instantiated.
 */
#define SF_ITEM_DROPPED      0x00010000
#define SF_ITEM_TARGETS_USED 0x00020000

/**
 * @brief Entity flags (`g_entity_locals.flags`). These again are mostly for
 * backwards compatibility with Quake II.
 */
#define FL_FLY        0x00000001
#define FL_SWIM       0x00000002  // implied immunity to drowning
#define FL_GOD_MODE   0x00000004
#define FL_TEAM_SLAVE 0x00000008  // not the first on the team

/**
 * @brief Move types govern the physics dispatch in `G_RunEntity`.
 */
typedef enum {
  MOVE_TYPE_NONE,
  MOVE_TYPE_NO_CLIP,
  MOVE_TYPE_PUSH,
  MOVE_TYPE_STOP,

  MOVE_TYPE_WALK,
  MOVE_TYPE_FLY,
  MOVE_TYPE_BOUNCE
} GameMoveType;

/**
 * @brief A synonym for readability; `MOVE_TYPE_THINK` implies that the entity's
 * Think function will update its origin and handle other interactions.
 */
#define MOVE_TYPE_THINK MOVE_TYPE_NONE

/**
 * @brief Items are touchable entities that players visit to acquire inventory.
 */
typedef struct GameItem {

  /**
   * @brief Static definition shared with cgame (classname, model, icon, etc.).
   */
  GameItemDef def;

  /**
   * @brief Called when a player touches the item; return false to prevent pickup.
   */
  bool (*Pickup)(GameClient *cl, GameEntity *it);

  /**
   * @brief Called when the item is activated from inventory.
   */
  void (*Use)(GameClient *cl, const struct GameItem *item);

  /**
   * @brief Called to drop the item; returns the dropped entity or `NULL`.
   */
  GameEntity *(*Drop)(GameClient *cl, const struct GameItem *item);

  /**
   * @brief Called every frame for a player holding this weapon.
   */
  void (*Think)(GameClient *cl);

  /**
   * @brief Precached model index; calculated at init.
   */
  uint16_t modelIndex;

  /**
   * @brief Precached pickup sound index; calculated at init.
   */
  uint16_t pickupSoundIndex;
} GameItem;

#define EOFS(x) (ptrdiff_t) &(((GameEntity *) 0)->x)

/**
 * @brief Movement states.
 */
typedef enum {
  MOVE_STATE_BOTTOM,
  MOVE_STATE_GOING_UP,
  MOVE_STATE_GOING_DOWN,
  MOVE_STATE_TOP,
} GameMoveState;

/**
 * @brief Physics parameters and think functions for entities which move.
 */
typedef struct {
  /**
   * @brief Starting origin.
   */
  Vec3 startOrigin;

  /**
   * @brief Starting angles.
   */
  Vec3 startAngles;

  /**
   * @brief Ending origin.
   */
  Vec3 endOrigin;

  /**
   * @brief Ending angles.
   */
  Vec3 endAngles;

  /**
   * @brief Sound played when movement begins.
   */
  uint16_t soundStart;

  /**
   * @brief Sound played while moving.
   */
  uint16_t soundMiddle;

  /**
   * @brief Sound played when movement ends.
   */
  uint16_t soundEnd;

  /**
   * @brief Acceleration rate.
   */
  float accel;

  /**
   * @brief Constant travel speed. For a ramped move, the speed at the end of the move.
   */
  float speed;

  /**
   * @brief The speed at the start of a ramped move, from which the entity is mixed towards
   * `speed` over the course of the move.
   */
  float startSpeed;

  /**
   * @brief Deceleration rate.
   */
  float decel;

  /**
   * @brief Total distance to travel.
   */
  float distance;

  /**
   * @brief Time to wait at each end before reversing.
   */
  float wait;

  /**
   * @brief Current movement state.
   */
  GameMoveState state;

  /**
   * @brief Current target destination.
   */
  Vec3 dest;

  /**
   * @brief Direction of travel.
   */
  Vec3 dir;

  /**
   * @brief Current movement speed.
   */
  float currentSpeed;

  /**
   * @brief Number of frames the move uses constant speed.
   */
  int32_t constFrames;

  /**
   * @brief Number of frames the move is accelerating.
   */
  int32_t accelFrames;

  /**
   * @brief Number of frames the move is decelerating.
   */
  int32_t decelFrames;

  /**
   * @brief Callback invoked when the move completes.
   */
  void (*Done)(GameEntity *);
} GameMoveInfo;

#define NUM_GIB_MODELS 4
#define NUM_GIB_SOUNDS 3

/**
 * @brief This structure holds references to frequently accessed media.
 */
typedef struct {
  struct GameMediaModels {
    uint16_t gibs[NUM_GIB_MODELS];

    uint16_t grenade;
    uint16_t quakeGrenade;
    uint16_t quake2Grenade;
    uint16_t quakeNail;
    uint16_t rocket;
    uint16_t quakeRocket;

    uint16_t fireball;
  } models;

  struct GameMediaSounds {
    uint16_t gibHits[NUM_GIB_SOUNDS];
    uint16_t lava[3];
    uint16_t pain[4];

    uint16_t bfgHit;
    uint16_t bfgPrime;
    uint16_t death[2];
    uint16_t gasp;
    uint16_t gurp;
    uint16_t grenadeHit;
    uint16_t grenadeClang;
    uint16_t grenadeThrow;
    uint16_t grenadeTick;
    uint16_t quakeGrenadeHit;
    uint16_t quakeNailHit;
    uint16_t quake2ChaingunSpinUp;
    uint16_t quake2ChaingunHum;
    uint16_t quake2ChaingunSpinDown;
    uint16_t quake2HyperblasterHum;
    uint16_t quake2HyperblasterSpinDown;
    uint16_t railgunHum;
    uint16_t rocketFly;
    uint16_t lightningFly;
    uint16_t laserFly;
    uint16_t quadAttack;
    uint16_t quadExpire;

    uint16_t teleport;
    uint16_t quakeTeleport[5];

    uint16_t waterIn;
    uint16_t waterOut;

    uint16_t weaponNoAmmo;
    uint16_t weaponSwitch;

    uint16_t countdown[11];

    uint16_t roar;

    uint16_t chat;

    uint16_t invulnerabilityPickup;
    uint16_t invulnerabilityExpire;
    uint16_t invulnerabilityProtect;
    uint16_t invisibilityPickup;
    uint16_t invisibilityExpire;
  } sounds;

  struct GameMediaImages {
    uint16_t health;
  } images;
} GameMedia;

/**
 * @brief A list of spawn point entities available for player spawning.
 */
typedef struct {
  /**
   * @brief Number of spawn point entities.
   */
  uint32_t count;

  /**
   * @brief Array of spawn point entity pointers.
   */
  GameEntity **spots;
} GameSpawnPoints;

/**
 * @brief The intermission state of a level: when it began, the camera it holds clients at,
 * and whether it has queued `nextMap`.
 */
typedef struct {
  /**
   * @brief Level time when intermission began.
   */
  uint32_t time;

  /**
   * @brief Camera origin during intermission.
   */
  Vec3 origin;

  /**
   * @brief Camera angles during intermission.
   */
  Vec3 angles;

  /**
   * @brief True once the intermission has queued `nextMap`. The level stays frozen in its
   * intermission until the command runs, which can be several ticks later.
   */
  bool didExit;
} GameIntermission;

/**
 * @brief The main structure for all world management. This is cleared at each
 * level load.
 */
typedef struct {
  /**
   * @brief Current server frame number.
   */
  uint32_t frameNum;

  /**
   * @brief Level time in milliseconds.
   */
  uint32_t time;

  /**
   * @brief Descriptive map name (e.g. "Stress Fractures").
   */
  char message[MAX_STRING_CHARS];

  /**
   * @brief Short server map name (e.g. "fractures").
   */
  char name[MAX_QPATH];

  /**
   * @brief Resolved world gravity (maps.lst / worldspawn / g_gravity). Seeded at
   * spawn and on cvar change; hydrated into PMoveParams by G_MovementParams().
   */
  int16_t gravity;

  /**
   * @brief Active gameplay mode.
   */
  GamePlayId gameplay;

  /**
   * @brief Active item set.
   */
  GameItems items;

  /**
   * @brief The player movement this level runs.
   */
  PMovement movement;

  /**
   * @brief What this level asked for, from its map list entry, its worldspawn or
   * Quetoo's built-in value, remembered so that setting a cvar back to "default"
   * returns to it.
   */
  struct {
    GamePlayId gameplay;
    PMovement movement;
    float gravity;
    float minClients;
    float fragLimit;
    float timeLimit;
    float numTeams;
  } requested;

  /**
   * @brief True if team play is active.
   */
  bool teams;

  /**
   * @brief Number of active teams.
   */
  int32_t numTeams;

  /**
   * @brief The minimum number of clients, humans and AI, the game fills to.
   */
  int32_t minClients;

  /**
   * @brief The AI players, by name and separated by spaces, that the game adds first when it
   * fills to `minClients`.
   */
  char ai[MAX_STRING_CHARS];

  /**
   * @brief True if the server is a practice server (`sv_practice`), which holds the intermission
   * until the player chooses what to play next.
   */
  bool practice;

  /**
   * @brief Frag limit; game ends when a player reaches this.
   */
  int32_t fragLimit;

  /**
   * @brief Score limit; game ends when a team, or a pilot in a free-for-all, reaches this. Aces
   * plays for points rather than frags.
   */
  int32_t scoreLimit;

  /**
   * @brief Objective limit; game ends when a team, or a pilot in a free-for-all, reaches this many
   * objective points. 0 for none.
   */
  int32_t objectiveLimit;

  /**
   * @brief True once the match is won, or its mission decided: it is flown on for a last minute, whose fighting
   * no longer changes the result.
   */
  bool decided;

  /**
   * @brief True if the player of a practice match flies once, as in a Sortie: once their flight is over, so is
   * their match.
   */
  bool singleLife;

  /**
   * @brief Time limit in minutes; game ends when exceeded.
   */
  int32_t timeLimit;

  /**
   * @brief Background music track.
   */
  char music[MAX_STRING_CHARS];

  /**
   * @brief Level time when scores were last updated.
   */
  uint32_t scoresTime;

  /**
   * @brief Level intermission.
   */
  GameIntermission intermission;

  /**
   * @brief Entity currently being processed by `G_RunFrame`.
   */
  GameEntity *currentEntity;

  /**
   * @brief Global spawn points (used in non-team modes).
   */
  GameSpawnPoints spawnPoints;

  /**
   * @brief Accumulated frag events for this map, POSTed at intermission.
   */
  Vector *frags;
} GameLevel;

/**
 * @brief Means of death.
 */
 typedef enum {
  MOD_UNKNOWN,
  MOD_BLASTER,
  MOD_SHOTGUN,
  MOD_SUPER_SHOTGUN,
  MOD_MACHINEGUN,
  MOD_GRENADE,
  MOD_GRENADE_SPLASH,
  MOD_ROCKET,
  MOD_ROCKET_SPLASH,
  MOD_HYPERBLASTER,
  MOD_HYPERBLASTER_CLIMB,
  MOD_LIGHTNING,
  MOD_LIGHTNING_DISCHARGE,
  MOD_RAILGUN,
  MOD_BFG_LASER,
  MOD_BFG_BLAST,
  MOD_QUAKE_SHOTGUN,
  MOD_QUAKE_SUPER_SHOTGUN,
  MOD_QUAKE_NAILGUN,
  MOD_QUAKE_SUPER_NAILGUN,
  MOD_QUAKE_GRENADE,
  MOD_QUAKE_GRENADE_SPLASH,
  MOD_QUAKE_ROCKET,
  MOD_QUAKE_ROCKET_SPLASH,
  MOD_QUAKE_THUNDERBOLT,
  MOD_QUAKE_THUNDERBOLT_DISCHARGE,
  MOD_WATER,
  MOD_SLIME,
  MOD_LAVA,
  MOD_CRUSH,
  MOD_TELEFRAG,
  MOD_FALLING,
  MOD_SUICIDE,
  MOD_EXPLOSIVE,
  MOD_TRIGGER_HURT,
  MOD_HANDGRENADE,
  MOD_HANDGRENADE_SPLASH,
  MOD_HANDGRENADE_SUICIDE,
  MOD_HANDGRENADE_KAMIKAZE,
  MOD_FIREBALL,
  MOD_ACT_OF_GOD,
  MOD_BOB,
  MOD_BALLISTICS_BLASTER,
  MOD_BALLISTICS_SHOTGUN,
  MOD_BALLISTICS_SUPER_SHOTGUN,
  MOD_BALLISTICS_MACHINEGUN,
  MOD_BALLISTICS_GRENADE,
  MOD_BALLISTICS_ROCKET,
  MOD_BALLISTICS_HYPERBLASTER,
  MOD_BALLISTICS_LIGHTNING,
  MOD_BALLISTICS_RAILGUN,
  MOD_BALLISTICS_BFG,
  MOD_BALLISTICS_QUAKE_SHOTGUN,
  MOD_BALLISTICS_QUAKE_SUPER_SHOTGUN,
  MOD_BALLISTICS_QUAKE_NAILGUN,
  MOD_BALLISTICS_QUAKE_SUPER_NAILGUN,
  MOD_BALLISTICS_QUAKE_GRENADE,
  MOD_BALLISTICS_QUAKE_ROCKET,
  MOD_BALLISTICS_QUAKE_THUNDERBOLT,
  MOD_BALLISTICS_LASER,
  MOD_BALLISTICS_GIBLETS,
  MOD_TURRET_BLASTER,
  MOD_TURRET_SHOTGUN,
  MOD_TURRET_SUPER_SHOTGUN,
  MOD_TURRET_MACHINEGUN,
  MOD_TURRET_GRENADE,
  MOD_TURRET_ROCKET,
  MOD_TURRET_HYPERBLASTER,
  MOD_TURRET_LIGHTNING,
  MOD_TURRET_RAILGUN,
  MOD_TURRET_BFG,
  MOD_TURRET_QUAKE_SHOTGUN,
  MOD_TURRET_QUAKE_SUPER_SHOTGUN,
  MOD_TURRET_QUAKE_NAILGUN,
  MOD_TURRET_QUAKE_SUPER_NAILGUN,
  MOD_TURRET_QUAKE_GRENADE,
  MOD_TURRET_QUAKE_ROCKET,
  MOD_TURRET_QUAKE_THUNDERBOLT,
  MOD_TURRET_LASER,
  MOD_TURRET_GIBLETS,
  MOD_QUAKE2_BLASTER,
  MOD_QUAKE2_SHOTGUN,
  MOD_QUAKE2_SUPER_SHOTGUN,
  MOD_QUAKE2_MACHINEGUN,
  MOD_QUAKE2_CHAINGUN,
  MOD_QUAKE2_HANDGRENADE,
  MOD_QUAKE2_GRENADE,
  MOD_QUAKE2_ROCKET,
  MOD_QUAKE2_HYPERBLASTER,
  MOD_QUAKE2_RAILGUN,
  MOD_QUAKE2_BFG_LASER,
  MOD_QUAKE2_BFG_BLAST,
  MOD_QUAKE2_BFG_EFFECT,
  MOD_FRIENDLY_FIRE = 0x8000000
} GameMeansOfDeath;

/**
 * @brief Damage flags. These can be and often are combined.
 */
#define DMG_RADIUS   0x1  // damage was indirect
#define DMG_ENERGY   0x2  // damage is from an energy based weapon
#define DMG_BULLET   0x4  // damage is from a bullet
#define DMG_NO_ARMOR 0x8  // armor does not protect from this damage
#define DMG_NO_GOD   0x10  // armor and god mode have no effect
#define DMG_NO_BLOOD 0x20  // damage to a client spawns no blood

/**
 * @brief Damage parameters for `G_Damage`.
 */
typedef struct {

 /**
  * @brief Entity receiving the damage.
  */
	GameEntity *target;

 /**
  * @brief Entity that dealt the damage (projectile, explosion, etc.).
  */
	GameEntity *inflictor;

 /**
  * @brief Entity responsible for the damage (player, etc.).
  */
	GameEntity *attacker;

 /**
  * @brief Direction the damage came from.
  */
	Vec3 dir;

 /**
  * @brief World point where the damage was applied.
  */
	Vec3 point;

 /**
  * @brief Surface normal at the damage point.
  */
	Vec3 normal;

 /**
  * @brief Amount of damage to apply.
  */
	int32_t damage;

 /**
  * @brief Knockback force to apply.
  */
	int32_t knockback;

 /**
  * @brief Damage flags (`DMG_RADIUS`, `DMG_ENERGY`, etc.).
  */
	int32_t flags;

 /**
  * @brief Means of death identifier.
  */
	GameMeansOfDeath mod;
} GameDamage;

/**
 * @brief Parameters for a burst of giblets, as scattered by a dying corpse or a
 * `ballistics_giblets`.
 */
typedef struct {
  /**
   * @brief The origin the giblets are scattered from.
   */
  Vec3 origin;

  /**
   * @brief The velocity the giblets inherit, before randomization.
   */
  Vec3 velocity;

  /**
   * @brief The number of giblets to scatter.
   */
  int32_t count;

  /**
   * @brief Upward velocity added to each giblet.
   */
  float lift;

  /**
   * @brief True to include a head among the giblets.
   */
  bool head;

  /**
   * @brief Damage each giblet inflicts on contact, or zero for harmless giblets.
   */
  int32_t damage;

  /**
   * @brief Knockback each giblet applies on contact.
   */
  int32_t knockback;

  /**
   * @brief The entity credited with damage the giblets inflict.
   */
  GameEntity *attacker;

  /**
   * @brief The means of death the giblets inflict.
   */
  uint32_t mod;

  /**
   * @brief Milliseconds each giblet is visible for, after which it sinks and fades as a
   * corpse's giblets do; zero to linger the full lifetime of a corpse's instead.
   */
  uint32_t lifetime;

} GameGiblets;

/**
 * @brief There are four teams in the default game module.
 */
typedef struct {
  /**
   * @brief Team identifier, used for comparison instead of pointer equality.
   */
  GameTeamId id;

  /**
   * @brief Short team name for HUD display.
   */
  char name[16];

    /**
   * @brief Spawn point classname.
   */
  char spawn[MAX_QPATH];

  /**
   * @brief Team player colors.
   */
  Color shirt, pants, helmet;

  /**
   * @brief Team color hue.
   */
  int16_t color;

    /**
   * @brief Team frag count.
   */
  int16_t frags;

  /**
   * @brief The team's objective points, toward the objective limit.
   */
  int16_t objectives;

    /**
   * @brief Spawn points for this team.
   */
  GameSpawnPoints spawnPoints;

  } GameTeam;

/**
 * @brief The full length of a net name, in bytes (including non-printables).
 */
#define MAX_NET_NAME 128

/**
 * @brief The maximum printable length of a net name.
 */
#define MAX_NET_NAME_PRINTABLE 30

/**
 * @brief A client's use of one weapon over the match.
 */
typedef struct {
  /**
   * @brief Shots fired. A shotgun blast or a lightning tick is one shot.
   */
  uint32_t shots;

  /**
   * @brief Living enemies damaged, counted once for each enemy in each frame.
   */
  uint32_t hits;

  /**
   * @brief Health and armor taken from living enemies.
   */
  uint32_t damage;

  /**
   * @brief Enemies killed.
   */
  uint32_t kills;

  /**
   * @brief The frame of the last hit, and the clients hit in that frame.
   */
  uint32_t hitFrame;
  uint64_t hitClients;
} GameWeaponStats;

/**
 * @brief This structure contains client data that persists over multiple spawns.
 */
typedef struct {
  /**
   * @brief Frame number when the client first entered the game.
   */
  uint32_t firstFrame;

  /**
   * @brief Raw user info key-value string.
   */
  char userInfo[MAX_INFO_STRING_STRING];

  /**
   * @brief Display name.
   */
  char netName[MAX_NET_NAME];

  /**
   * @brief Player model/skin path.
   */
  char skin[MAX_QPATH];

  /**
   * @brief Weapon handedness preference.
   */
  GameHand hand;

  /**
   * @brief The standing box last published on `CS_CLIENTS`, so that a change of
   * movement parameters republishes it.
   */
  Box3 standingBounds;

  /**
   * @brief The slot of CS_CORPSES that holds the client info this client's corpses wear.
   */
  uint8_t corpseSlot;

  /**
   * @brief Non-zero if weapons should auto-switch on pickup.
   */
  uint16_t autoSwitch;

    /**
   * @brief Current team assignment.
   */
  GameTeam *team;

  /**
   * @brief Player effect color hue.
   */
  int16_t color;

  /**
   * @brief Player clothing colors.
   */
  Color shirt, pants, helmet;

  /**
   * @brief Number of frags.
   */
  int16_t frags;

  /**
   * @brief Points: frags, and in capture the flag, the points of the flag events.
   */
  int16_t score;

    /**
   * @brief Number of deaths.
   */
  uint16_t deaths;

  /**
   * @brief True if the player has admin privileges.
   */
  bool admin;

  /**
   * @brief True if the player is a spectator.
   */
  bool spectator;

  /**
   * @brief True if the player is muted.
   */
  bool muted;

  /**
   * @brief Mask of clients this one has muted, in both chat and voice.
   */
  uint64_t mutedClients;

  /**
   * @brief Per-install GUID sent via userinfo, used for stats reporting.
   */
  char guid[MAX_QPATH];

  /**
   * @brief Shots, hits, damage and kills for each weapon, indexed by `tag - WEAPON_FIRST`.
   */
  GameWeaponStats weaponStats[WEAPON_TOTAL];

  /**
   * @brief Damage dealt to living enemies, and damage taken from any source.
   */
  uint32_t damageDealt, damageTaken;

  /**
   * @brief Assists: aircraft and balloons of the enemy's that the player harmed, and another downed.
   */
  uint32_t assists;

  /**
   * @brief Time aloft, in milliseconds: flying, and off the ground.
   */
  uint32_t flightTime;

  /**
   * @brief Objective points: what the pilot scored toward the mission's objectives.
   */
  uint32_t objectives;

  /**
   * @brief Times taken prisoner: the flights that ended on the enemy's ground, or in no man's land.
   */
  uint32_t captured;
} GameClientPersistent;

/**
 * @brief This structure is cleared on each spawn, with the persistent structure
 * explicitly copied over to preserve team membership, etc. This structure
 * extends the server-visible definition to provide all of the state management
 * the game module requires.
 */
struct GameClient {

  /**
   * @brief What the server reads out of a client. This MUST be the first member:
   * the server reads these fields at offset zero, and C guarantees a pointer to
   * a structure points at its first member. Its fields are reached without
   * naming it, so `cl->entity` is the entity bound to this client.
   */
  ServerGameClient;

  /**
   * @brief Data that persists across respawns.
   */
  GameClientPersistent persistent;

  /**
   * @brief Most recently received movement command.
   */
  PMoveCmd cmd;

  /**
   * @brief Item inventory counts indexed by item index.
   */
  int16_t inventory[ITEM_TOTAL];

  /**
   * @brief Currently active weapon.
   */
  const GameItem *weapon;

  /**
   * @brief Weapon currently being switched to.
   */
  const GameItem *nextWeapon;

  /**
   * @brief Inventory index of the current weapon's ammo.
   */
  uint16_t ammoIndex;

  /**
   * @brief Current frame button state.
   */
  uint32_t buttons;

  /**
   * @brief Previous frame button state.
   */
  uint32_t oldButtons;

  /**
   * @brief Buttons pressed this frame (edge-triggered).
   */
  uint32_t latchedButtons;

  /**
   * @brief Level time when the weapon think was last called.
   */
  uint32_t weaponThinkTime;

  /**
   * @brief Weapon may fire again when time exceeds this.
   */
  uint32_t weaponFireTime;

  /**
   * @brief Level time when the weapon was last fired.
   */
  uint32_t weaponFiredTime;

  uint32_t quake2AttackTime;
  uint32_t quake2AttackFrame;

  /**
   * @brief The looping sound of the active weapon, set by its think function each frame.
   */
  uint16_t weaponSound;

  /**
   * @brief Level time when the weapon was last changed.
   */
  uint32_t weaponChangeTime;

  /**
   * @brief Water level from the previous frame.
   */
  PMoveWaterLevel oldWaterLevel;

          /**
   * @brief Alternating barrel index for the Quake nailgun.
   * Odd = right barrel (+2 units), even = left barrel (-2 units).
   */
  uint32_t quakeNailgunBarrel;

  /**
   */
  int16_t damageArmor;

  /**
   * @brief Damage taken to health this frame.
   */
  int16_t damageHealth;

  /**
   * @brief Damage inflicted on other clients this frame.
   */
  int16_t damageInflicted;

  /**
   * @brief Maximum armor the client can carry.
   */
  int16_t maxArmor;

  /**
   * @brief Maximum health the client can be boosted to.
   */
  int16_t maxBoostHealth;

  /**
   * @brief Horizontal speed after the last move.
   */
  float speed;

  /**
   * @brief Current aiming direction angles.
   */
  Vec3 angles;

  /**
   * @brief Aiming direction vectors.
   */
  Vec3 forward, right, up;

  /**
   * @brief Angles received in the last movement command.
   */
  Vec3 cmdAngles;

  /**
   * @brief View kick angles accumulated this frame.
   */
  Vec3 kickAngles;

  /**
   * @brief Client may respawn when time exceeds this.
   */
  uint32_t respawnTime;

  /**
   * @brief Level time at which a dead client respawns without a press of attack, or 0 if
   * `g_forceRespawn` is off or the client is alive.
   */
  uint32_t forceRespawnTime;

  /**
   * @brief The corpse or head giblet this client watches while dead, until they respawn.
   */
  GameEntity *corpse;

  /**
   * @brief Respawn protection expires at this time.
   */
  uint32_t spawnProtectionTime;

  /**
   * @brief Level time when the client last touched the ground.
   */
  uint32_t groundTime;

  /**
   * @brief Falling damage becomes eligible when time exceeds this.
   */
  uint32_t boostTime;

  /**
   * @brief Drowning damage becomes eligible when time exceeds this.
   */
  uint32_t drownTime;

  /**
   * @brief Sizzle damage becomes eligible when time exceeds this.
   */
  uint32_t sizzleTime;

  /**
   * @brief Landing event fires when time exceeds this.
   */
  uint32_t landTime;

  /**
   * @brief Client may jump when time exceeds this.
   */
  uint32_t jumpTime;

  /**
   * @brief Pain sound may play when time exceeds this.
   */
  uint32_t painTime;

  /**
   * @brief Footstep sound plays when time exceeds this.
   */
  uint32_t footstepTime;

  /**
   * @brief Primary animation may update when time exceeds this.
   */
  uint32_t animation1Time;

  /**
   * @brief Secondary animation may update when time exceeds this.
   */
  uint32_t animation2Time;

  /**
   * @brief Held grenade detonates when time exceeds this.
   */
  uint32_t grenadeTime;

  /**
   * @brief Level time when the client began holding a primed grenade.
   */
  uint32_t grenadeHoldTime;

  /**
   * @brief Frame number when the grenade pin was pulled.
   */
  uint32_t grenadeHoldFrame;

  /**
   * @brief The grenade entity the client is currently holding.
   */
  GameEntity *heldGrenade;

  /**
   * @brief Pickup message is displayed until time exceeds this.
   */
  uint32_t pickupMsgTime;

  /**
   * @brief Last usable item picked up.
   */
  const GameItem *lastPickup;

  /**
   * @brief Client may chat when time exceeds this.
   */
  uint32_t chatTime;

  /**
   * @brief Quad damage is active while time is less than this.
   */
  uint32_t quadDamageTime;

  /**
   * @brief Quad damage countdown warning threshold.
   */
  uint32_t quadCountdownTime;

  /**
   * @brief Quad attack sound plays when time exceeds this.
   */
  uint32_t quadAttackTime;

  /**
   * @brief Invisibility is active while time is less than this.
   */
  uint32_t invisibilityTime;

  /**
   * @brief Invulnerability is active while time is less than this.
   */
  uint32_t invulnerabilityTime;

  /**
   * @brief Pentagram countdown warning threshold.
   */
  uint32_t invulnerabilityCountdownTime;

  /**
   * @brief Client being chased in spectator mode.
   */
  GameClient *chaseTarget;

  /**
   * @brief Previously chased client.
   */
  GameClient *oldChaseTarget;

  /**
   * @brief Last dropped item, used for variable expansion.
   */
  const GameItem *lastDropped;

  /**
   * @brief Death camera position and velocity, in world space. Valid while
   * `PMF_DEATH_CAM` is set on the player state.
   */
  Vec3 deathCamOrigin, deathCamVelocity;

  /**
   * @brief The displacement the camera eases through as it settles, away from
   * the point of death.
   */
  Vec3 deathCamOffset;

  /**
   * @brief The angles the death camera is looking through.
   */
  Vec3 deathCamAngles;

  /**
   * @brief The level time at which the death camera was armed.
   */
  uint32_t deathCamTime;

  /**
   * @brief True if the scoreboard layout flag should be set.
   */
  bool showScores;

  /**
   * @brief Scores may be sent when time exceeds this.
   */
  uint32_t scoresTime;

  };

typedef struct GameClient GameClient;

/**
 * @brief The `GameEntity` structure extends the server stub to
 * provide all of the state management the game module requires.
 */
struct GameEntity {

  /**
   * @brief What the server reads out of an entity. This MUST be the first member:
   * the server reads these fields at offset zero, and C guarantees a pointer to
   * a structure points at its first member. Its fields are reached without
   * naming it, so `ent->s.origin` is this entity's state origin.
   */
  ServerGameEntity;

  /**
   * @brief Spawn flags (`SF_ITEM_HOVER`, etc.).
   */
  uint32_t spawnFlags;

  /**
   * @brief Means of death this entity inflicts, for projectiles and other inflictors.
   */
  uint32_t mod;

  /**
   * @brief Entity flags (`FL_GOD_MODE`, etc.).
   */
  uint32_t flags;

  /**
   * @brief Physics move type.
   */
  GameMoveType moveType;

  /**
   * @brief Physics move parameters and state.
   */
  GameMoveInfo moveInfo;

  /**
   * @brief Clip mask (e.g. `CONTENTS_MASK_CLIP_PROJECTILE`).
   */
  int32_t clipMask;

  /**
   * @brief General-purpose timestamp.
   */
  uint32_t timestamp;

  /**
   * @brief Time of the last muzzle flash, throttling the flash rate of rapid
   * firing entities independently of how often they actually fire.
   */
  uint32_t flashTime;

  /**
   * @brief Target name to fire when triggered.
   */
  const char *target;

  /**
   * @brief This entity's target name.
   */
  const char *targetName;

  /**
   * @brief Message to print when triggered.
   */
  const char *message;

  /**
   * @brief Team name for multi-entity grouping.
   */
  const char *team;

  /**
   * @brief Cached pointer to the target entity.
   */
  GameEntity *targetEnt;

  /**
   * @brief Movement speed and acceleration parameters.
   */
  float speed, accel, decel;

  /**
   * @brief Direction of movement derived from angles.
   */
  Vec3 moveDir;

  /**
   * @brief Start and end positions for movers.
   */
  Vec3 pos1, pos2;

  /**
   * @brief Linear velocity.
   */
  Vec3 velocity;

  /**
   * @brief Angular velocity.
   */
  Vec3 avelocity;

  /**
   * @brief Entity mass used for physics calculations.
   */
  float mass;

  /**
   * @brief Level time of the next Think invocation.
   */
  uint32_t nextThink;

  /**
   * @brief Per-frame think callback.
   */
  void (*Think)(GameEntity *ent);

  /**
   * @brief Called when a mover is blocked.
   */
  void (*Blocked)(GameEntity *ent, GameEntity *other);

  /**
   * @brief Called on entity contact.
   */
  void (*Touch)(GameEntity *ent, GameEntity *other, const CollisionTrace *trace);

  /**
   * @brief Called when triggered.
   */
  void (*Use)(GameEntity *ent, GameEntity *other, GameEntity *activator);

  /**
   * @brief Called when damaged.
   */
  void (*Pain)(GameEntity *ent, GameEntity *other, int16_t damage, int16_t knockback);

  /**
   * @brief Called when health drops to zero.
   */
  void (*Die)(GameEntity *ent, GameEntity *attacker, uint32_t mod);

  /**
   * @brief Cooldown timer for Touch events.
   */
  uint32_t touchTime;

  /**
   * @brief Sound to play when this projectile hits a structural surface.
   */
  uint16_t hitSound;

  /**
   * @brief Time of the last push interaction.
   */
  uint32_t pushTime;

  /**
   * @brief Time of the last water ripple.
   */
  uint32_t rippleTime;

  /**
   * @brief Radius of the last water ripple.
   */
  float rippleSize;

  /**
   * @brief Current health.
   */
  int16_t health;

  /**
   * @brief Maximum health.
   */
  int16_t maxHealth;

  /**
   * @brief True if the entity is dead.
   */
  bool dead;

  /**
   * @brief True if the entity can receive damage.
   */
  bool takeDamage;

  /**
   * @brief Damage dealt on contact.
   */
  int16_t damage;

  /**
   * @brief Knockback applied on contact.
   */
  int16_t knockback;

  /**
   * @brief Radius for splash damage.
   */
  float damageRadius;

  /**
   * @brief General-purpose counter (usage varies by entity type).
   */
  int32_t count;

  /**
   * @brief Current enemy entity.
   */
  GameEntity *enemy;

  /**
   * @brief Entity that last activated/triggered this entity.
   */
  GameEntity *activator;

  /**
   * @brief First entity in a team chain.
   */
  GameEntity *teamMaster;

  /**
   * @brief Next entity in the team chain.
   */
  GameEntity *teamNext;

  /**
   * @brief Looping ambient sound index.
   */
  uint16_t sound;

  /**
   * @brief Time to wait between activations.
   */
  float wait;

  /**
   * @brief Delay before firing targets after activation.
   */
  float delay;

  /**
   * @brief Random time added to the delay.
   */
  float random;

  /**
   * @brief Ground trace result from the last physics frame.
   */
  CollisionTrace ground;

  /**
   * @brief Content type of water the entity is submerged in.
   */
  int32_t waterType;

  /**
   * @brief Current water immersion level.
   */
  PMoveWaterLevel waterLevel;

  /**
   * @brief Item definition for bonus item entities.
   */
  const GameItem *item;

  /**
   * @brief The weapons and ammo carried by a dropped backpack.
   */
  GameBackpack backpack;

  /**
   * @brief Projectile definition for `ballistics_*` and `turret_*` entities, resolved from their
   * classname at spawn time. Incomplete here; the definition is private to g_entity_target.c.
   */
  const struct GameBallisticsType *ballistics;

  /**
   * @brief AI navigation node for item path tracking.
   */
  GameAiNodeId node;

};

typedef struct GameEntity GameEntity;

#endif
