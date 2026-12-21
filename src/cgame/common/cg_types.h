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

#include "cgame/cgame.h"
#include "bg_game.h"
#include "bg_intermission.h"
#include "g_types.h"

#if defined(__CG_LOCAL_H__)

#define CG_CENTER_PRINT_LINES 8

/**
 * @brief The client game reprensetation of teams.
 */
typedef struct {
  /**
   * @brief Team ID.
   */
  GameTeamId id;

  /**
   * @brief Team name.
   */
  char name[MAX_INFO_STRING_KEY];

  /**
   * @brief Shirt color.
   */
  Color color;

  /**
   * @brief Effects color, transmitted as a hue for efficiency.
   */
  float hue;

} CGameTeamInfo;

/**
 * @brief The vote in progress, as `CS_VOTE` describes it.
 */
typedef struct {
  /**
   * @brief Whether a vote is under way.
   */
  bool active;

  /**
   * @brief What is being voted on, and its argument, if any.
   */
  char type[MAX_QPATH];
  char arg[MAX_QPATH];

  /**
   * @brief Who called it.
   */
  char initiator[MAX_QPATH];

  /**
   * @brief The tally so far, and how many may cast one.
   */
  int32_t yes, no, eligible;

  /**
   * @brief When it closes, in client time.
   */
  uint32_t deadline;
} CGameVoteState;

/**
 * @brief The intermission's map candidates, as `CS_NEXT_MAP` describes them.
 */
typedef struct {
  /**
   * @brief Whether an intermission is under way. The maps are published only for one,
   * so their absence is what says the level is still being played.
   */
  bool active;

  /**
   * @brief Whether ballots are being taken, or the next map is simply being announced.
   */
  bool voting;

  /**
   * @brief Whether this is a practice match, which offers no maps and holds until the player
   * chooses what to play next.
   */
  bool practice;

  /**
   * @brief The candidates, and the tally each has drawn. A candidate is a map list entry: a map,
   * and the scenario played on it, whose title, as the server read it, is the label. A candidate
   * without a scenario has no title, and is labelled by its map.
   */
  char maps[MAX_NEXT_MAPS][MAX_QPATH];
  char scenarios[MAX_NEXT_MAPS][MAX_QPATH];
  char titles[MAX_NEXT_MAPS][MAX_QPATH];
  int32_t votes[MAX_NEXT_MAPS];
  int32_t numMaps;

  /**
   * @brief Bumped whenever the candidates change, so that a view redraws the thumbnails
   * only when it must; resolving one enumerates the filesystem.
   */
  uint32_t generation;
} CGameNextMapState;

/**
 * @brief The local player's use of one weapon over the match.
 */
typedef struct {
  /**
   * @brief The weapon's item tag.
   */
  GameItemTag tag;

  /**
   * @brief Shots fired, enemies hit, and damage dealt to them.
   */
  uint32_t shots, hits, damage;

  /**
   * @brief Enemies killed.
   */
  uint16_t kills;
} CGameWeaponStats;

/**
 * @brief The local player's match stats, as `SV_CMD_MATCH_STATS` sends them at intermission.
 */
typedef struct {
  /**
   * @brief Damage dealt to living enemies, and damage taken from any source.
   */
  uint32_t damageDealt, damageTaken;

  /**
   * @brief Each weapon that the player used.
   */
  CGameWeaponStats weapons[WEAPON_TOTAL];
  int32_t numWeapons;

  /**
   * @brief Bumped whenever the stats arrive, so that a view rebuilds only when it must.
   */
  uint32_t generation;
} CGameMatchStats;

/**
 * @brief The client game representation of clients (players).
 */
typedef struct {
  /**
   * @brief The client info string, e.g. "newbie\enforcer/default."
   */
  char info[MAX_STRING_CHARS];

  /**
   * @brief The player name, e.g. "newbie."
   */
  char name[MAX_INFO_STRING_VALUE];

  /**
   * @brief The model name, e.g. "enforcer."
   */
  char model[MAX_INFO_STRING_VALUE];

  /**
   * @brief The skin name, e.g. "default."
   */
  char skin[MAX_INFO_STRING_VALUE];

  /**
   * @brief Shirt, pants and helmet color.
   */
  Color shirt, pants, helmet;

  /**
   * @brief Effects color, transmitted as a hue for efficiency.
   */
  float hue;

  /**
   * @brief The floor and ceiling of the client's standing box, which their model
   * is scaled and seated to.
   */
  float standingFloor, standingCeiling;

  /**
   * @brief The head model and materials.
   */
  RenderModel *head;
  RenderMaterial *headSkins[MAX_MESH_FACES];

  /**
   * @brief The torso model and materials.
   */
  RenderModel *torso;
  RenderMaterial *torsoSkins[MAX_MESH_FACES];

  /**
   * @brief The legs model and materials.
   */
  RenderModel *legs;
  RenderMaterial *legsSkins[MAX_MESH_FACES];

  /**
   * @brief The skin icon for the scoreboard.
   */
  RenderImage *icon;

  /**
   * @brief The team identifier.
   */
  CGameTeamInfo *team;

  /**
   * @brief The cached weapon muzzle position in world space, transformed from
   * the shared model-space muzzle defined in `model.cfg`.
   */
  Vec3 weaponMuzzle;
} CGameClientInfo;

/**
 * @brief How the camera frames whatever it is watching, in demo playback and while spectating a
 * live game alike. Whether it is watching anything at all is a separate question - free flight
 * is the absence of a subject, not a way of framing one - which the server answers live, and
 * `CGameSpectateState::detached` answers during playback.
 */
typedef enum {
  /**
   * @brief Through the subject's own eyes.
   */
  CAMERA_FIRST_PERSON,

  /**
   * @brief Behind the subject, at the `cg_thirdPerson*` offset, riding their facing.
   */
  CAMERA_THIRD_PERSON,

  /**
   * @brief Anchored on the subject, but aimed by the viewer: the mouse swings the camera around
   * them and `+forward`/`+back` changes its distance.
   */
  CAMERA_FOLLOW,

  /**
   * @brief Stands still ahead of the subject and off to its side, and watches them come and go by;
   * then moves on ahead of them again, as a film's camera would.
   */
  CAMERA_CINEMA,

  CAMERA_MODE_TOTAL
} CGameCameraMode;

/**
 * @brief Moves a new projectile of the viewed player from the line out of the view weapon's muzzle
 * to where the server put it, which for a bot, or for a player with other view settings, is off it.
 */
typedef struct {
  /**
   * @brief True once the entity in this slot has been seen.
   */
  bool seen;

  /**
   * @brief The spawn id of the entity in this slot, to tell a new entity from one that returns.
   */
  uint8_t spawnId;

  /**
   * @brief The time at which the anchor began, or 0 for none.
   */
  uint32_t time;

  /**
   * @brief The offset from the server's origin to the line out of the muzzle, across the
   * projectile's flight, when the anchor began.
   */
  Vec3 offset;
} CGameProjectileAnchor;

/**
 * @brief Follow camera state: mouse-driven yaw/pitch and `+forward`/`+back`-driven distance,
 * held in world space so the camera keeps its place while the subject turns.
 */
typedef struct {
  float yaw, pitch, distance;

  /**
   * @brief Whether the camera was following last frame, so that entering the mode seeds the
   * accumulator. This lives here rather than in a static so that it is cleared with the rest of
   * the follow state, which a reconnect would otherwise leave disagreeing.
   */
  bool following;
} CGameFollowState;

/**
 * @brief Cinema camera state: the spot it watches the subject from, and what it watched last.
 */
typedef struct {
  /**
   * @brief Where the camera stands, until the subject has gone by.
   */
  Vec3 anchor;

  /**
   * @brief The subject's way when the camera took its stand, along which it is watched pass.
   */
  Vec3 dir;

  /**
   * @brief How far ahead of the subject the camera took its stand.
   */
  float lead;

  /**
   * @brief When the camera took its stand, or 0 for none.
   */
  uint32_t time;

  /**
   * @brief The subject's entity, and where it was last frame, so that a new subject, or one that has
   * leapt to a spawn point, is met with a new stand.
   */
  int32_t subject;
  Vec3 last;
} CGameCinemaState;

/**
 * @brief Free-flight camera state for demo playback: a locally-owned `PM_SPECTATOR` movement
 * state driven directly by `Pm_Move`, independent of the recorded `PlayerState`.
 */
typedef struct {
  PMoveState state;
  bool initialized;

  /**
   * @brief Whether the demo camera has left the recorded player behind. Live, the equivalent
   * question is whether the server has given us a chase target, which `STAT_CHASE` answers.
   */
  bool detached;
} CGameSpectateState;

/**
 * @brief This structure holds references to frequently accessed media.
 */
typedef struct {
  struct CGameMediaSounds {
    SoundSample *chat;
    SoundSample *teamChat;

    SoundSample *blasterFire;
    SoundSample *blasterHit;
    SoundSample *shotgunFire;
    SoundSample *supershotgunFire;
    SoundSample *machinegunFire[3];
    SoundSample *machinegunHit[3];
    SoundSample *grenadelauncherFire;
    SoundSample *rocketlauncherFire;
    SoundSample *hyperblasterFire;
    SoundSample *hyperblasterHit;
    SoundSample *lightningFire;
    SoundSample *laserFire;
    SoundSample *lightningDischarge;
    SoundSample *railgunFire;
    SoundSample *bfgFire;
    SoundSample *bfgHit;

#if defined(G_HOOK)
    SoundSample *hookHit;
#endif

    SoundSample *quakeShotgunFire;
    SoundSample *quakeSuperShotgunFire;
    SoundSample *quakeNailgunFire;
    SoundSample *quakeSuperNailgunFire;
    SoundSample *quakeNailHit;
    SoundSample *quakeGrenadeLauncherFire;
    SoundSample *quakeRocketLauncherFire;

    SoundSample *quake2ShotgunFire;
    SoundSample *quake2MachinegunFire[5];
    SoundSample *quake2HyperblasterFire;

    SoundSample *explosion;
    SoundSample *teleport;
    SoundSample *respawn;
    SoundSample *sparks;
    SoundSample *fire;
    SoundSample *steam;

    SoundSample *rain;
    SoundSample *snow;
    SoundSample *ash;
    SoundSample *underwater;
    SoundSample *hits[2];
    SoundSample *gib;
  } sounds;

  struct CGameMediaSprites {
    RenderAtlasImage *particle;
    RenderAtlasImage *particle2;
    RenderAtlasImage *particle3;
    RenderAtlasImage *flash;
    RenderAtlasImage *ring;
    RenderAtlasImage *blasterFlash;
    RenderAtlasImage *anisoFlare01;
    RenderAtlasImage *snow;
    RenderAtlasImage *ash;
    RenderAtlasImage *smoke;
    RenderAtlasImage *flame;
    RenderAtlasImage *spark;
    RenderAtlasImage *bubble;
    RenderAtlasImage *teleport;
    RenderAtlasImage *teleportCore;
    RenderAtlasImage *steam;
    RenderAtlasImage *inactive;
    RenderAtlasImage *plasmaVar01;
    RenderAtlasImage *plasmaVar02;
    RenderAtlasImage *plasmaVar03;
    RenderAtlasImage *blob01;
    RenderAtlasImage *electro02;
    RenderAtlasImage *explosionFlash;
    RenderAtlasImage *explosionGlow;
    RenderAtlasImage *splash0203;
    RenderAtlasImage *impactSpark01Dot;
    RenderAtlasImage *puffCloud;
    RenderAtlasImage *waterCircle;
    RenderAtlasImage *waterRing;
    RenderAtlasImage *waterRing2;
    RenderAtlasImage *abstract01;

    RenderAnimation *explosion;
    RenderAnimation *explosionRing02;
    RenderAnimation *rocketFlame;
    RenderAnimation *blasterFlame;
    RenderAnimation *smoke04;
    RenderAnimation *smoke05;
    RenderAnimation *blasterRing;
    RenderAnimation *bfgExplosion1;
    RenderAnimation *bfgExplosion2;
    RenderAnimation *bfgExplosion3;
    RenderAnimation *poof01;
    RenderAnimation *poof02;
    RenderAnimation *blood01;
    RenderAnimation *electro01;
    RenderAnimation *fireball01;
    RenderAnimation *impactSpark01;
    RenderAnimation *hyperball01;
    RenderAnimation *fizz01;
  } sprites;

  struct CGameMediaBeams {
    RenderImage *hook;
    RenderImage *line;
    RenderImage *rail;
    RenderImage *lightning;
    RenderImage *tracer;
    RenderImage *tail;
  } beams;

  struct CGameMediaDecals {
    RenderAtlasImage *bullet[3];
    RenderAtlasImage *blood[4];
    RenderAtlasImage *burn[4];
    RenderAtlasImage *slug[4];
    RenderAtlasImage *crater[3]; // Aces's, which its own hook loads
  } decals;
} CGameMedia;

/**
 * @brief Client game state. Most of this is parsed from ConfigStrings when they change.
 */
typedef struct {
  /**
   * @brief The clients (players).
   */
  CGameClientInfo clients[MAX_CLIENTS];

  /**
   * @brief The client info each standing corpse died wearing, by CS_CORPSES slot.
   */
  CGameClientInfo corpses[MAX_CORPSES];

  /**
   * @brief The forced skin (foreskin?) client info.
   */
  CGameClientInfo forceSkin;

  /**
   * @brief The teams.
   */
  CGameTeamInfo teams[MAX_TEAMS];

  /**
   * @brief The gameplay mode.
   */
  GamePlayId gameplay;

  /**
   * @brief Active item set.
   */
  GameItems items;

  /**
   * @brief Non-zero if teams play is enabled.
   */
  int32_t numTeams;

  #if defined(G_HOOK)
/**
   * @brief Grapple hook speed, for client side prediction.
   */
  float hookPullSpeed;
#endif

  
  /**
   * @brief The current number of clients connected to the server.
   */
  int32_t numClients;

  /**
   * @brief Center print message state from `SV_CMD_CENTER_PRINT`.
   */
  struct {
    char lines[CG_CENTER_PRINT_LINES][MAX_STRING_CHARS];
    int32_t numLines;
    uint32_t time;
  } centerPrint;

  /**
   * @brief Pending view angle snap from a reliable `SV_CMD_SNAP_ANGLES` message.
   */
  bool snapAngles;

  /**
   * @brief The view angles to snap to.
   */
  Vec3 snapViewAngles;

  /**
   * @brief The vote in progress, from `CS_VOTE`.
   */
  CGameVoteState vote;

  /**
   * @brief The intermission's map candidates, from `CS_NEXT_MAP`.
   */
  CGameNextMapState nextMap;

  /**
   * @brief The local player's match stats, from `SV_CMD_MATCH_STATS`.
   */
  CGameMatchStats matchStats;

  /**
   * @brief The camera mode, cycled by `camera`.
   */
  CGameCameraMode cameraMode;

  /**
   * @brief Whether the transport and camera controls have been printed for this connection.
   */
  bool printedControls;

  /**
   * @brief Follow camera state, shared by live spectating and demo playback.
   */
  CGameFollowState follow;

  /**
   * @brief Free-flight camera state, used during demo playback only.
   */
  CGameSpectateState spectate;

  /**
   * @brief Cinema camera state, shared by live spectating and demo playback.
   */
  CGameCinemaState cinema;

  /**
   * @brief For each entity, the anchor of a new projectile of the viewed player.
   */
  CGameProjectileAnchor projectileAnchors[MAX_ENTITIES];
} CGameState;

extern CGameState cgameState;
extern GameInfo cgameInfo;

#endif
