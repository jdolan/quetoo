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

#include "cg_local.h"
#include "bg_flight.h"
#include "cg_parts.h"

#include "CounterView.h"
#include "ScoreboardView.h"
#include "HudViewController.h"
#include "TargetNameView.h"
#include "TeamScoreView.h"
#include "AircraftModelView.h"
#include "MainViewController.h"
#include "FlightControlsViewController.h"
#include "RespawnViewController.h"

/**
 * @file
 * @brief Aces flies at the scale of the real world, a unit to a metre. A player flies an aircraft:
 * the mouse is its stick, the movement keys its throttle and rudder, and the camera chases it. An
 * axis bound to `pitch`, `roll`, `yaw`, `throttle`, `radiator`, `mixture` or `flaps`, such as a
 * flight stick's, sets that control instead; with both `pitch` and `roll` bound, the mouse turns the
 * pilot's head, to look about. Unbound, the mixture follows the altitude and the radiator keeps
 * the engine at its best temperature, until the pilot moves either with its keys, and the flaps
 * stay up.
 */

/**
 * @brief The aircraft that may be drawn.
 */
#define CG_MAX_AIRCRAFT 32

/**
 * @brief Each aircraft's airframe and propeller, which spins about its hub.
 */
static const RenderModel *aircraftModels[CG_MAX_AIRCRAFT];
static const RenderModel *propellerModels[CG_MAX_AIRCRAFT][MAX_AIRCRAFT_PROPELLERS];

/**
 * @brief Each aircraft's pilot, and the rest of its crew, its observers and gunners, if it has any,
 * seated in it in its own model space, which is drawn at its pose.
 */
static const RenderModel *pilotModels[CG_MAX_AIRCRAFT];
static const RenderModel *crewModels[CG_MAX_AIRCRAFT];

/**
 * @brief What turns with each propeller but its blades: its boss or spinner, and a rotary engine.
 * It turns as the blades do, but is drawn whole, because it does not blur as they do.
 */
static const RenderModel *propellerHubModels[CG_MAX_AIRCRAFT][MAX_AIRCRAFT_PROPELLERS];

/**
 * @brief Each aircraft's control surfaces, as its `parts.cfg` has them, and their models.
 */
static CGameParts aircraftParts[CG_MAX_AIRCRAFT];
static const RenderModel *partModels[CG_MAX_AIRCRAFT][CG_MAX_PARTS];

/**
 * @brief Each aircraft's control surfaces' deflections as they are drawn, by entity, and the frame
 * they were last drawn in, so that a surface that was not drawn is not eased from where it was; and
 * the surfaces it had lost then, so that one it loses is seen to go.
 */
static struct {
  int32_t frameNum;
  float deflections[CG_NUM_DEFLECTIONS];
  int32_t lost;

  /**
   * @brief The structures that a crash has scattered from this entity, as `PMoveLostSurfaces`, and where
   * it lay when it did: a wreck stays where it crashed, so that a mask that is not where the entity is
   * is of another that had its number.
   */
  int32_t scattered;
  Vec3 scatterOrigin;
} surfaces[MAX_ENTITIES];

/**
 * @brief Wheels that leave the ground spin down over this many seconds, the time their speed takes to
 * fall to a third of what it was, and stop below CG_WHEEL_STOP metres per second of rolling speed.
 */
#define CG_WHEEL_COAST 3.f
#define CG_WHEEL_STOP .1f

/**
 * @brief Each aircraft's wheels' turn, in degrees, by entity and by part, as it was last drawn, and where
 * the aircraft was and the frame it was drawn in, so that the wheels turn by the distance it has rolled
 * since, and one that was not drawn is not turned by the distance it has moved since it was. Their
 * speed, in metres per second of ground rolled, is what they coast on in the air.
 */
typedef struct {
  int32_t frameNum;
  Vec3 origin;
  float speed;
  float degrees[CG_MAX_PARTS];
} CGameWheelRoll;

static CGameWheelRoll wheelRolls[MAX_ENTITIES];

/**
 * @brief The most pieces shed from aircraft that fall at once; the fastest a piece falls, tumbling, in
 * metres per second; and how long one lies where it fell, in milliseconds.
 */
#define CG_MAX_DEBRIS 64
#define CG_DEBRIS_DESCENT 20.f
#define CG_DEBRIS_LIFETIME 20000

/**
 * @brief A piece shot or torn off an aircraft, a control surface, which tumbles down and lies where
 * it falls for a while.
 */
typedef struct {
  RenderEntity e;
  Vec3 velocity, spin;
  uint32_t time;
  bool landed;
} CGameDebris;

static CGameDebris debris[CG_MAX_DEBRIS];
static int32_t nextDebris;

/**
 * @brief The most a propeller turns in a frame, in degrees. Any faster, its blades step so far
 * between frames that they strobe, or seem to turn slowly backward, as on film. So it turns no
 * faster than this, and a trail of fainter blades behind them shows its speed instead.
 */
#define CG_PROPELLER_STEP 12.f

/**
 * @brief The arc, in degrees, that our own propeller's trail of fainter blades covers at speed, and
 * how many blades it has.
 */
#define CG_PROPELLER_TRAIL 30.f
#define CG_PROPELLER_GHOSTS 6

/**
 * @brief How much of a propeller's opacity its blades lose at speed, where they blur, so that its
 * pilot sees through them as through a real propeller's.
 */
#define CG_PROPELLER_BLUR .75f

/**
 * @brief Below this many rpm a propeller's blades are seen, standing or turning over slowly, and
 * cast their shadow; above it they blur, and a blur casts none.
 */
#define CG_PROPELLER_SHADOW_RPM 100.f

/**
 * @brief Each aircraft's propellers' turn, in degrees, by entity.
 */
static float propellerAngles[MAX_ENTITIES];

/**
 * @brief The rate at which the throttle opens and closes, in its travel per second.
 */
#define CG_THROTTLE_RATE .5f

/**
 * @brief The interval, in milliseconds, at which a smoking or burning engine leaves its trail.
 */
#define CG_ENGINE_TRAIL_INTERVAL 40

/**
 * @brief The exhaust a running engine leaves, which is seen from afar to find an aircraft by. Its
 * puffs come every CG_EXHAUST_INTERVAL milliseconds within CG_EXHAUST_NEAR metres, at twice that
 * within CG_EXHAUST_FAR, and at three times beyond, and are drawn no farther than CG_EXHAUST_RANGE.
 * They grow up to CG_EXHAUST_MAX_SCALE times larger with distance, to stay seen, and last
 * CG_EXHAUST_LIFETIME milliseconds, fading.
 */
#define CG_EXHAUST_INTERVAL 60
#define CG_EXHAUST_NEAR 150.f
#define CG_EXHAUST_FAR 400.f
#define CG_EXHAUST_RANGE 900.f
#define CG_EXHAUST_MAX_SCALE 5.f
#define CG_EXHAUST_LIFETIME 2500
#define CG_EXHAUST_INTERVAL_STEAM 80

/**
 * @brief How far behind the pilot's eye, in metres, our own exhaust begins, seen from the cockpit: it
 * streams away behind us, rather than from the engine in front, through the windscreen.
 */
#define CG_EXHAUST_BEHIND 2.f

/**
 * @brief The dust an aircraft raises on the ground: from under its wheels as it rolls, thickest at
 * CG_DUST_SPEED metres per second, and from the turf its propeller's slipstream blows, at up to
 * CG_DUST_WASH of that at full speed, none of it fainter than CG_DUST_MIN. Its puffs come every
 * CG_DUST_INTERVAL milliseconds near, wider apart with distance as the exhaust's are, while its
 * wheels are within CG_DUST_REACH metres of the ground, and last CG_DUST_LIFETIME milliseconds. A
 * move faster than CG_DUST_SPEED_MAX is a respawn, not a roll. It is CG_DUST_COLOR at its thickest,
 * tan, added to the scene, as lit dust lightens the ground it hangs over.
 */
#define CG_DUST_COLOR MakeVec3(.3f, .25f, .17f)
#define CG_DUST_SPEED 25.f
#define CG_DUST_SPEED_MAX 100.f
#define CG_DUST_WASH .7f
#define CG_DUST_MIN .1f
#define CG_DUST_INTERVAL 100
#define CG_DUST_REACH .25f
#define CG_DUST_LIFETIME 2500

/**
 * @brief The time, by entity, at which an aircraft's exhaust, its steam and its dust are next due.
 */
static uint32_t exhaustTimes[MAX_ENTITIES], steamTimes[MAX_ENTITIES], dustTimes[MAX_ENTITIES];

/**
 * @brief A flare's light, in metres, and the interval at which it leaves its smoke. It burns in the
 * colour of its pilot, or their side's in team play, as every effect a player owns does; else this
 * red, a Very light's.
 */
#define CG_FLARE_RADIUS 60.f
#define CG_FLARE_TRAIL_INTERVAL 50
#define CG_FLARE_HUE 8.f

/**
 * @brief How far along the pilot's line of sight, in metres, the flare pistol's aim is sent: as far
 * as a byte an axis holds, for the finest aim.
 */
#define CG_FLARE_AIM 100.f

/**
 * @brief The bullets in flight that the client game draws, the spacing, in metres, of the smoke a
 * bullet leaves, and the length, in metres, of its tracer's streak.
 */
#define CG_MAX_BULLETS 512
#define CG_BULLET_SMOKE 10.f
#define CG_TRACER_LENGTH 15.f

/**
 * @brief Gravity, in metres per second squared, for the debris a bullet throws.
 */
#define CG_DEBRIS_GRAVITY 9.8f

/**
 * @brief A bullet's strike, on the ground or on an aircraft, is drawn larger with its distance beyond
 * CG_STRIKE_NEAR metres, up to CG_STRIKE_MAX_SCALE times, so that a pilot sees where his fire lands
 * and what it tears, as he would by its movement and its flash, which a screen's few pixels lose.
 */
#define CG_STRIKE_NEAR 40.f
#define CG_STRIKE_MAX_SCALE 6.f

/**
 * @brief A bullet in flight, as the game moves it, from the time it was fired: its number, the
 * game's entity, by which the game tells where it struck, and, once told, that point.
 */
typedef struct {
  int32_t number;
  Vec3 muzzle, origin, velocity;
  uint32_t time, stepped;
  float smoke;
  bool struck;
  Vec3 end;
} CGameBullet;

static CGameBullet bullets[CG_MAX_BULLETS];
static int32_t numBullets;

/**
 * @brief A bomb's length, in metres.
 */
#define CG_BOMB_LENGTH .6f

/**
 * @brief A loop of an engine running, and how the engine's speed pitches it: `offset` plus `factor`
 * times its rpm, from `min` to `max`. sounds/aircraft/SOURCES.md says where each comes from.
 */
typedef struct {
  const char *sample;
  float offset, factor, min, max;
} CGameEngineLoop;

/**
 * @brief A loop of a rotary engine, recorded at `rpm`, which the engine's speed pitches it against.
 */
typedef struct {
  const char *sample;
  float rpm;
} CGameEngineLayer;

/**
 * @brief The loops a rotary engine runs on, recorded at rising speeds, which give way to each other
 * across the speeds between them. sounds/aircraft/SOURCES.md says where each comes from, and the
 * speed it measured each at, from its firing frequency: 4.5 firings a revolution, of nine cylinders.
 */
#define CG_ENGINE_LAYERS 3

typedef struct {
  CGameEngineLayer layers[CG_ENGINE_LAYERS];
} CGameRotaryEngine;

/**
 * @brief The Clerget 9B, from the Shuttleworth Collection's Sopwith Camel.
 */
static const CGameRotaryEngine clerget = {
  .layers = {
    { "aircraft/sopwith-camel/slowrunning", 770.f },
    { "aircraft/sopwith-camel/running", 903.f },
    { "aircraft/sopwith-camel/fastrunning", 1117.f },
  },
};

/**
 * @brief The 80 hp Le Rhone 9C, from the Shuttleworth Collection's Sopwith Pup.
 */
static const CGameRotaryEngine leRhone9C = {
  .layers = {
    { "aircraft/nieuport-11/slowrunning", 623.f },
    { "aircraft/nieuport-11/running", 853.f },
    { "aircraft/nieuport-11/fastrunning", 1029.f },
  },
};

/**
 * @brief The 110 hp Le Rhone 9J, from the Shuttleworth Collection's Bristol M.1C.
 */
static const CGameRotaryEngine leRhone9J = {
  .layers = {
    { "aircraft/nieuport-17/slowrunning", 818.f },
    { "aircraft/nieuport-17/running", 969.f },
    { "aircraft/nieuport-17/fastrunning", 1117.f },
  },
};

/**
 * @brief Every rotary's engine turning with its ignition cut, by the blip switch or the magnetos:
 * noise shaped to the Pup's as it ran down, swelling with its propeller's blades, at its speed.
 */
static const CGameEngineLayer windmill = { "aircraft/rotary/windmill", 605.6f };

/**
 * @brief Every rotary's engine catching from rest: the Camel's first coughs.
 */
#define CG_ENGINE_START "aircraft/rotary/start"

/**
 * @brief An aircraft's engine: the loop it runs on, and the loop it idles on, if it has one, which
 * gives way to the other across the 400 rpm about `crossing`; or a rotary's, whose loops give way
 * to each other by its speed, and which windmills, and starts.
 */
typedef struct {
  const char *aircraft;
  CGameEngineLoop running, idle;
  float crossing;
  const CGameRotaryEngine *rotary;
} CGameEngineSound;

static const CGameEngineSound engineSounds[] = {
  {
    .aircraft = "spad-s7",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1100.f,
  },
  { .aircraft = "fokker-dr1", .rotary = &leRhone9J },
  { .aircraft = "fokker-e3", .rotary = &leRhone9C },
  {
    .aircraft = "albatros-b2",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1000.f,
  },
  { .aircraft = "sopwith-camel", .rotary = &clerget },
  { .aircraft = "nieuport-11", .rotary = &leRhone9C },
  { .aircraft = "caudron-g3", .rotary = &leRhone9C },
  { .aircraft = "caudron-g4", .rotary = &leRhone9C },
  {
    .aircraft = "raf-se5a",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1100.f,
  },
  {
    .aircraft = "breguet-14",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1000.f,
  },
  {
    .aircraft = "caproni-ca3",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 900.f,
  },
  {
    .aircraft = "gotha-g5",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 900.f,
  },
  {
    .aircraft = "handley-page-o400",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1100.f,
  },
  { .aircraft = "airco-dh2", .rotary = &leRhone9C },
  {
    .aircraft = "ansaldo-sva5",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1100.f,
  },  {
    .aircraft = "spad-s13",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1100.f,
  },
  {
    .aircraft = "fokker-d7",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1000.f,
  },
  {
    .aircraft = "fokker-d7f",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1000.f,
  },
  {
    .aircraft = "pfalz-d3",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1000.f,
  },
  { .aircraft = "sopwith-triplane", .rotary = &clerget },
  {
    .aircraft = "albatros-d5",
    .running = { "aircraft/spad-s7/running", 0.f, .00066f, 0.f, 2.f },
    .idle = { "aircraft/spad-s7/slowrunning", 0.f, .0006f, .4f, 3.f },
    .crossing = 1000.f,
  },
  { .aircraft = "siemens-schuckert-d4", .running = { "aircraft/fokker-dr1/engine", 0.f, 1.f / 1800.f, .3f, 1.4f } },
  { .aircraft = "nieuport-17", .rotary = &leRhone9J },
};

/**
 * @brief Each aircraft's engine sound, and its loops' samples, as loaded.
 */
static struct {
  const CGameEngineSound *sound;
  SoundSample *running, *idle;
  SoundSample *layers[CG_ENGINE_LAYERS], *windmill, *start;
} engines[CG_MAX_AIRCRAFT];

/**
 * @brief How fully a rotary's engine fires, by entity, from 0, its ignition cut, to 1; and when it
 * was last heard, so that an engine heard anew is heard as it is, and not as starting.
 */
typedef struct {
  float firing;
  uint32_t heard;
} CGameEngineState;

static CGameEngineState engineStates[MAX_ENTITIES];

/**
 * @brief The seconds in which a rotary's engine falls quiet as its ignition is cut, and catches
 * again: blipped on the ground, its firing stops, and starts again, within 0.1 to 0.15 s.
 */
#define CG_ENGINE_CATCH .12f

/**
 * @brief How loud a rotary's engine turning with its ignition cut is, against it firing at the same
 * speed: blipped on the ground at full throttle, 11 to 13 dB quieter.
 */
#define CG_ENGINE_WINDMILL_GAIN .25f

/**
 * @brief The share of its rated speed below which an engine that catches starts, coughing, rather
 * than catching as it windmills; and the milliseconds unheard after which an engine is heard anew.
 */
#define CG_ENGINE_START_RPM .15f
#define CG_ENGINE_HEARD 500

/**
 * @brief How many times an engine that will not catch coughs, and the milliseconds between its
 * coughs, each time the pilot tries it. A try that ends without it catching switches the magnetos
 * off again: the pilot sets the controls, and tries again.
 */
#define CG_ENGINE_COUGHS 4
#define CG_ENGINE_COUGH_INTERVAL 450

/**
 * @brief The time, in milliseconds, between the puffs of an engine that knocks, at its mildest; they
 * come faster as it detonates harder.
 */
#define CG_ENGINE_KNOCK_INTERVAL 400

/**
 * @brief The model a falling bomb is drawn with, and its scale.
 */
static const RenderModel *bombModel;
static float bombScale;

/**
 * @brief The furthest, in degrees, that the mouse pitches the pilot's head up or down.
 */
#define CG_LOOK_PITCH 80.f

/**
 * @brief How far, from 0 to 1, a press of its key moves the mixture or the radiator; and how far, in
 * metres, a press moves the pilot's seat, and the furthest it moves from where the model seats them.
 * The lever's step is fine enough to set a mixture by; a key held down repeats at the operating
 * system's rate, typically thirty presses a second once it has begun, which sweeps the lever's
 * whole travel in a second and a half.
 */
#define CG_LEVER_STEP .025f
#define CG_SEAT_STEP .02f
#define CG_SEAT_RANGE .5f

/**
 * @brief The near clipping distance, in metres, from the cockpit. The windscreen, the guns' butts
 * and the coaming are within a hand's breadth of the pilot's eye, and nearer as head tracking leans
 * him forward, so it is short. Depth is resolved to about a centimetre at 100 m, and a metre at
 * 1 km, which nothing in the world is layered more finely than.
 */
#define CG_COCKPIT_NEAR .05f

static Cvar *cg_spawn;
static Cvar *cg_fuel;
static Cvar *cg_bombs;
static Cvar *cg_markers;
static Cvar *cg_chart;
static Cvar *cg_chartAlpha;
static Cvar *cg_chartSize;
static Cvar *cg_chartZoom;
static Cvar *cg_stickCentering;
static Cvar *cg_stickRange;

/**
 * @brief The pilot's seat in each aircraft, by its index, as they last left it: the metres forward,
 * left and up from where its model seats them. Named for the aircraft, not its index, which a fleet
 * that grows would shift onto another.
 */
static Cvar *cg_seats[CG_MAX_AIRCRAFT];

static struct {
  CGameLookHook Look;
  CGameMoveHook Move;
  CGameAddEntityHook AddEntity;
  CGameMediaDidLoadHook MediaDidLoad;
  CGameUpdateThirdPersonHook UpdateThirdPerson;
  CGameParseServerCommandHook ParseServerCommand;
  CGameSceneWillPopulateHook SceneWillPopulate;
  CGameParseConfigStringHook ParseConfigString;
  CGameMoveCommandWillRunHook MoveCommandWillRun;
  CGameSceneDidPopulateHook SceneDidPopulate;
  CGameUsePredictionHook UsePrediction;
  CGameUpdateBobHook UpdateBob;
  CGamePredictionDidCompleteHook PredictionDidComplete;
  CGameUpdateHeadPoseHook UpdateHeadPose;
  CGameClipClientEntityHook ClipEntity;
  CGameBindKeysHook BindKeys;
  CGameMainMenuDidLoadHook MainMenuDidLoad;
} previous;

static bool installed;

/**
 * @brief The controls, which persist from command to command as a stick and throttle do; whether
 * the pilot has engaged the auto-level; the angles last written to the client, from which the
 * mouse moved since; the intentions last written to the command, which the keys add to; our
 * aircraft's attitude, as last predicted; where our aircraft is, and its attitude, as the camera
 * was placed from it this frame, where it is drawn; how far, in degrees of pitch and yaw, the
 * mouse has turned the pilot's head, while a stick's axes fly the aircraft; whether the pilot has
 * taken the mixture or the radiator from its automatic setting this flight; how far, in metres
 * along the aircraft's axes, they have moved their seat this flight; whether they have switched
 * the engine's magnetos off; the blip switch, which a rotary's pilot holds to interrupt its
 * ignition; and the bomb release and the flare pistol's trigger.
 */
static struct {
  PMoveControls controls;
  bool autoLevel;
  Vec3 angles;
  int16_t forward, right;
  uint32_t time;
  bool flying;
  Vec3 predicted;
  PMoveControls flown;
  Vec3 origin, attitude;
  Vec3 look;
  bool manualMixture, manualRadiator;

  /**
   * @brief The realism bits that the server allowed at the last check, as `GameRealism`, so that a
   * bit it withdraws is noticed once.
   */
  int32_t realism;

  /**
   * @brief The height of the ground beneath the view, which gives the sprites and the debris a height
   * above the ground to read the wind at.
   */
  float windGround;
  Vec3 seat;
  bool engineOff;
  InputButton blip;

  /**
   * @brief How many times, and when next, our engine coughs, as it will not catch.
   */
  int32_t coughs;
  uint32_t cough;

  /**
   * @brief When our engine next knocks, as it detonates, and whether the pilot has been told.
   */
  uint32_t knock;
  bool knocking;

  InputButton attack2, attack3;

  /**
   * @brief The respawn menu; when the pilot died, or began to wait to join, or 0 while they fly;
   * whether the menu was opened for this wait; and whether it has been seen since it was opened,
   * after which Escape may hide it.
   */
  RespawnViewController *respawn;
  uint32_t died;
  bool respawnOpened, respawnShown;

  /**
   * @brief Whether the camera follows our wreck, and the way it looks at it: the way we headed as we
   * died, level.
   */
  bool wrecked;
  Vec3 wreckForward;
} module = {
  .controls = { .throttle = .8f },
};

/**
 * @return True if the player flies an aircraft, and not a spectator, a corpse or a demo.
 */
static bool Cg_IsFlying(void) {
  return cgi.client->frame.ps.pmState.type == PM_NORMAL && !cgi.client->demoServer;
}

/**
 * @return True if the keys, the mouse and the axes fly the aircraft. While the console, chat or a
 * menu has them, the client rests every axis, the throttle's among them, so the controls are held
 * where they were left. Only the pilot engages the auto-level.
 */
static bool Cg_HasControls(void) {
  return cgi.GetKeyDest() == KEY_GAME;
}

/**
 * @return True if the server allows the realism, as its `STAT_REALISM` bit says.
 */
static bool Cg_Allows(GameRealism realism) {
  return (cgi.client->frame.ps.stats[STAT_REALISM] & realism) != 0;
}

/**
 * @brief Notices the realism that the server has withdrawn since the last check, and says so once
 * for each. An engaged auto-level is released. A mixture or radiator held at its automatic setting
 * stays where it is, as `Cg_SetLevers` no longer moves it, and the pilot is told that too.
 */
static void Cg_CheckRealism(void) {

  const int32_t realism = cgi.client->frame.ps.stats[STAT_REALISM];
  const int32_t cleared = module.realism & ~realism;

  module.realism = realism;

  if ((cleared & REALISM_AUTO_LEVEL) && module.autoLevel) {
    module.autoLevel = false;
    cgi.Print("The server no longer allows the auto-level, so it is released\n");
  }

  const PMoveAircraft *a = Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT]);

  if ((cleared & REALISM_AUTO_MIXTURE) && !a->autoMixture && !module.manualMixture) {
    cgi.Print("The server no longer allows the automatic mixture, so the mixture stays where it is\n");
  }

  if ((cleared & REALISM_AUTO_RADIATOR) && a->engine == PM_ENGINE_INLINE && !module.manualRadiator) {
    cgi.Print("The server no longer allows the automatic radiator, so the radiator stays where it is\n");
  }
}

/**
 * @brief Sets the radiator, the mixture and the flaps, by the axes bound to them, or else for the
 * pilot: the mixture to the altitude's, the radiator to hold the engine in the middle of its range,
 * and the flaps up. A bound axis that does not have the controls holds its lever where it is, as
 * does a lever the pilot has moved with its keys this flight, and as does any lever whose automatic
 * setting the server does not allow.
 */
static void Cg_SetLevers(PMoveControls *controls) {

  const PlayerState *ps = &cgi.client->frame.ps;
  const ClientAnalogState *analog = &cgi.client->analog;

  const PMoveAircraft *a = Pm_Aircraft(ps->stats[STAT_AIRCRAFT]);
  const bool hasControls = Cg_HasControls();

  Cg_CheckRealism();

  if (a->autoMixture) {
    controls->mixture = Pm_IdealMixture(a, cgi.client->predictedState.view.origin.z);
  } else if (analog->bound[ANALOG_MIXTURE]) {
    if (hasControls) {
      controls->mixture = Clampf(analog->value[ANALOG_MIXTURE], 0.f, 1.f);
    }
  } else if (!module.manualMixture && Cg_Allows(REALISM_AUTO_MIXTURE)) {
    controls->mixture = Pm_IdealMixture(a, cgi.client->predictedState.view.origin.z);
  }

  if (analog->bound[ANALOG_RADIATOR]) {
    if (hasControls) {
      controls->radiator = Clampf(analog->value[ANALOG_RADIATOR], 0.f, 1.f);
    }
  } else if (!module.manualRadiator && Cg_Allows(REALISM_AUTO_RADIATOR)) {
    const float temperature = ps->stats[STAT_ENGINE_TEMPERATURE] / 10.f;
    const float middle = .5f * (a->temperatureMin + a->temperatureMax);
    controls->radiator = Clampf(.5f + 2.f * (temperature - middle) / (a->temperatureMax - a->temperatureMin), 0.f, 1.f);
  }

  if (analog->bound[ANALOG_FLAPS]) {
    if (hasControls) {
      controls->flaps = Clampf(analog->value[ANALOG_FLAPS], 0.f, 1.f);
    }
  } else {
    controls->flaps = 0.f;
  }
}

/**
 * @brief Writes the controls into the command, and the auto-level if the pilot has engaged it, and
 * remembers the intentions written, which the keys add to as the command is sent.
 */
static void Cg_EncodeControls(PMoveCmd *cmd) {

  Pm_EncodeControls(&module.controls, cmd);

  if (module.autoLevel) {
    cmd->buttons |= BUTTON_AUTO_LEVEL;
  }

  if (module.engineOff) {
    cmd->buttons |= BUTTON_ENGINE_OFF;
  }

  // a press of the blip switch shorter than a command still interrupts the ignition for one
  if (module.blip.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_BLIP;
  }
  module.blip.state &= ~BUTTON_STATE_DOWN;

  module.forward = cmd->forward;
  module.right = cmd->right;
}

/**
 * @return The seat's cvar for our aircraft, or NULL if we fly none.
 */
static Cvar *Cg_SeatCvar(void) {

  const int32_t index = cgi.client->frame.ps.stats[STAT_AIRCRAFT];
  if (index < 0 || index >= Pm_NumAircraft() || index >= CG_MAX_AIRCRAFT) {
    return NULL;
  }

  return cg_seats[index];
}

/**
 * @return The seat as the pilot last left it in our aircraft, within CG_SEAT_RANGE of where the model
 * seats them.
 */
static Vec3 Cg_SavedSeat(void) {

  const Cvar *var = Cg_SeatCvar();

  Vec3 seat = Vec3_Zero();
  if (var && sscanf(var->string, "%f %f %f", &seat.x, &seat.y, &seat.z) != 3) {
    seat = Vec3_Zero();
  }

  return Vec3_Clamp(seat, Vec3_Scale(Vec3_One(), -CG_SEAT_RANGE), Vec3_Scale(Vec3_One(), CG_SEAT_RANGE));
}

/**
 * @brief Moves the stick by the mouse. The mouse turns the client's angles, as it always has, and
 * the angles it turned since they were last written are the stick's movement. The stick then
 * eases back to the middle, as one on a spring does. The controls are written back as the angles.
 */
static void Cg_Look_Aces(PMoveCmd *cmd) {

  previous.Look(cmd);

  if (!Cg_IsFlying()) {
    module.flying = false;
    module.look = Vec3_Zero();
    module.manualMixture = module.manualRadiator = false;
    module.seat = Vec3_Zero();
    module.engineOff = false;
    return;
  }

  const uint32_t time = cgi.client->unclampedTime;

  Vec3 delta = Vec3_Zero();
  if (module.flying) {
    for (int32_t i = 0; i < 3; i++) {
      delta.xyz[i] = fmodf(cgi.client->angles.xyz[i] - module.angles.xyz[i] + 540.f, 360.f) - 180.f;
    }

    // a large turn is the client snapping the view to a spawn point, not the mouse
    if (fabsf(delta.x) > 30.f || fabsf(delta.y) > 30.f) {
      delta = Vec3_Zero();
    }
  } else {
    module.controls.elevator = module.controls.aileron = 0.f;

    // the mixture starts where a mechanic would leave it for the field, so that a pilot whom the
    // server allows no automatic mixture is not starved of fuel before touching it
    const PMoveAircraft *a = Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT]);
    module.controls.mixture = Pm_IdealMixture(a, cgi.client->predictedState.view.origin.z);

    // one that stands on the field with its engine stopped, and its propeller still, has its
    // magnetos off: the pilot switches them on, and opens the throttle a little, to start it, as
    // one that arrives in the air, its engine running and its propeller turning, need not
    const int16_t *stats = cgi.client->frame.ps.stats;
    module.engineOff = stats[STAT_ENGINE_POWER] == 0 && stats[STAT_ENGINE_RPM] == 0;

    module.time = time;
  }

  PMoveControls *controls = &module.controls;

  if (!Cg_HasControls()) {
    module.time = time;
    Cg_SetLevers(controls);
    Cg_EncodeControls(cmd);
    module.angles = cgi.client->angles = cmd->angles;
    return;
  }

  const ClientAnalogState *analog = &cgi.client->analog;

  // a stick's axes fly the aircraft, so the mouse turns the pilot's head, to look about
  if (analog->bound[ANALOG_PITCH] && analog->bound[ANALOG_ROLL]) {
    module.look.x = Clampf(module.look.x + delta.x, -CG_LOOK_PITCH, CG_LOOK_PITCH);
    module.look.y = fmodf(module.look.y + delta.y + 540.f, 360.f) - 180.f;
  } else {
    module.look = Vec3_Zero();
  }

  const float range = Maxf(1.f, cg_stickRange->value);
  controls->elevator = Clampf(controls->elevator - delta.x / range, -1.f, 1.f);
  controls->aileron = Clampf(controls->aileron - delta.y / range, -1.f, 1.f);

  if (cg_stickCentering->value > 0.f) {
    const float seconds = (time - module.time) / 1000.f;
    const float ease = expf(-seconds / cg_stickCentering->value);
    controls->elevator *= ease;
    controls->aileron *= ease;
  }

  if (analog->bound[ANALOG_PITCH]) {
    controls->elevator = Clampf(analog->value[ANALOG_PITCH], -1.f, 1.f);
  }

  if (analog->bound[ANALOG_ROLL]) {
    controls->aileron = Clampf(analog->value[ANALOG_ROLL], -1.f, 1.f);
  }

  if (analog->bound[ANALOG_THROTTLE]) {
    controls->throttle = Clampf(analog->value[ANALOG_THROTTLE], 0.f, 1.f);
  }

  if (analog->bound[ANALOG_YAW]) {
    controls->rudder = Clampf(analog->value[ANALOG_YAW], -1.f, 1.f);
  }

  Cg_SetLevers(controls);

  // a flight begins with the seat where the pilot last left it in this aircraft
  if (!module.flying) {
    module.seat = Cg_SavedSeat();
  }

  module.time = time;
  module.flying = true;

  // the command is predicted as it is begun, so it carries every control from the first
  Cg_EncodeControls(cmd);

  module.angles = cgi.client->angles = cmd->angles;
}

/**
 * @brief Opens and closes the throttle as forward and back are held, and sets the rudder by left
 * and right. The keys add to the intentions written to the command, and travel as fractions of
 * their travel this command.
 */
static void Cg_Move_Aces(PMoveCmd *cmd) {

  previous.Move(cmd);

  if (!Cg_IsFlying() || !cmd->msec) {
    return;
  }

  PMoveControls *controls = &module.controls;
  const ClientAnalogState *analog = &cgi.client->analog;

  const float forward = (cmd->forward - module.forward) / (cgi.GetCvarValue("cl_forwardSpeed") * cmd->msec);
  const float right = (cmd->right - module.right) / (cgi.GetCvarValue("cl_rightSpeed") * cmd->msec);

  if (!analog->bound[ANALOG_THROTTLE]) {
    controls->throttle = Clampf(controls->throttle + forward * CG_THROTTLE_RATE * cmd->msec / 1000.f, 0.f, 1.f);
  }

  if (!analog->bound[ANALOG_YAW]) {
    controls->rudder = Clampf(right, -1.f, 1.f);
  }

  Cg_SetLevers(controls);
  Cg_EncodeControls(cmd);
}

/**
 * @brief Copies the skin that a client's or a corpse's info holds, which the server publishes as
 * `<aircraft>/<livery>`, or nothing, for a spectator.
 */
static void Cg_InfoSkin(const char *info, char *skin, size_t size) {

  // the info is the team, the name and the model/skin, separated by backslashes
  for (int32_t i = 0; i < 2 && info; i++) {
    info = strchr(info, '\\');
    info = info ? info + 1 : NULL;
  }

  *skin = '\0';
  if (info) {
    Str_Copy(skin, info, size);

    char *end = Str_FindChar(skin, '\\');
    if (end) {
      *end = '\0';
    }
  }
}

/**
 * @return The aircraft a client's or a corpse's info names, by its model, or -1 if it names none.
 */
static int32_t Cg_InfoAircraft(const char *info) {

  char model[MAX_QPATH];
  Cg_InfoSkin(info, model, sizeof(model));

  char *slash = Str_FindChar(model, '/');
  if (slash) {
    *slash = '\0';
  }

  // a spectator's info names no aircraft
  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (!Str_CaseCompare(model, Pm_Aircraft(i)->name)) {
      return i;
    }
  }

  return -1;
}

/**
 * @return The aircraft the entity is: its player's model, by their client info, or for a wreck its
 * corpse's, or -1 if it is none. The server publishes a pilot's skin as the aircraft they fly.
 */
static int32_t Cg_AircraftIndex(const ClientEntity *ent) {
  return Cg_InfoAircraft(Cg_ClientInfo(ent)->info);
}

/**
 * @brief The livery that is the aircraft as modelled, which every aircraft has, and which needs no
 * file. Any other livery is a `<livery>.skin` file in the aircraft's directory, in the format of a
 * model skin (see `Cg_LoadModelSkin`): the aircraft's materials, and what each is in the livery.
 */
#define CG_LIVERY_DEFAULT "default"

/**
 * @brief The most liveries that are loaded for a level, of all aircraft, and the most characters in
 * a livery's name.
 */
#define CG_MAX_LIVERIES 64
#define CG_MAX_LIVERY_NAME 32

/**
 * @brief A livery of an aircraft that is loaded: its materials, which are the level's media.
 */
typedef struct {
  int32_t aircraft;
  char name[CG_MAX_LIVERY_NAME];
  CGameModelSkin skin;
} CGameLivery;

/**
 * @brief The liveries loaded for this level, which are loaded as a client or the respawn menu first
 * asks for them. A livery that has no file is kept, with nothing in it, so that it is not sought
 * again each frame.
 */
static CGameLivery liveries[CG_MAX_LIVERIES];
static int32_t numLiveries;

/**
 * @return True if the name may be a livery's: a short word of letters, digits, hyphens and
 * underscores. A client's info is another pilot's word, and the name becomes a path.
 */
static bool Cg_IsLiveryName(const char *name) {

  const size_t length = strlen(name);
  if (!length || length >= CG_MAX_LIVERY_NAME) {
    return false;
  }

  for (size_t i = 0; i < length; i++) {
    if (!isalnum((unsigned char) name[i]) && name[i] != '-' && name[i] != '_') {
      return false;
    }
  }

  return true;
}

/**
 * @brief Loads the aircraft's livery, unless it is loaded.
 * @return The livery's materials, or `NULL` for the default, which is the aircraft as modelled, as it
 * is for a name that is no livery's, or one that cannot be kept. A livery whose file cannot be
 * read is the default, with a warning.
 */
static const CGameModelSkin *Cg_LoadLivery(int32_t index, const char *name) {

  if (index < 0 || index >= Pm_NumAircraft() || !Cg_IsLiveryName(name) || !Str_CaseCompare(name, CG_LIVERY_DEFAULT)) {
    return NULL;
  }

  for (int32_t i = 0; i < numLiveries; i++) {
    if (liveries[i].aircraft == index && !Str_CaseCompare(liveries[i].name, name)) {
      return &liveries[i].skin;
    }
  }

  if (numLiveries == CG_MAX_LIVERIES) {
    return NULL;
  }

  CGameLivery *livery = &liveries[numLiveries++];

  livery->aircraft = index;
  Str_Copy(livery->name, name, sizeof(livery->name));

  const char *path = va("models/aircraft/%s/%s.skin", Pm_AircraftModel(Pm_Aircraft(index)), name);
  if (!Cg_LoadModelSkin(path, &livery->skin)) {
    Cg_Warn("Failed to load livery %s\n", path);
  }

  return &livery->skin;
}

/**
 * @return The livery an info's skin names, loaded, as the aircraft's `<aircraft>/<livery>`, or `NULL`
 * for its default.
 */
static const CGameModelSkin *Cg_InfoLivery(const char *info) {

  const int32_t index = Cg_InfoAircraft(info);
  if (index < 0) {
    return NULL;
  }

  char skin[MAX_QPATH];
  Cg_InfoSkin(info, skin, sizeof(skin));

  const char *slash = Str_FindChar(skin, '/');
  return slash ? Cg_LoadLivery(index, slash + 1) : NULL;
}

/**
 * @return The livery the entity wears, by their client info, or for a wreck its corpse's, or `NULL`
 * for the aircraft as modelled. The server publishes a pilot's skin as the aircraft and the livery they
 * fly; the livery of a bot, whom the server chooses, is no different.
 */
static const CGameModelSkin *Cg_AircraftLivery(const ClientEntity *ent) {
  return Cg_InfoLivery(Cg_ClientInfo(ent)->info);
}

/**
 * @brief The names that `Cg_EnumerateLiveries` has found.
 */
typedef struct {
  char (*names)[MAX_QPATH];
  int32_t count, max;
} CGameLiveryNames;

/**
 * @brief `FsEnumerator` for `Cg_EnumerateLiveries`, which adds each `.skin` file's name.
 */
static void Cg_EnumerateLiveries_add(const char *path, void *data) {

  CGameLiveryNames *found = data;

  char name[MAX_QPATH];
  StripExtension(Basename(path), name, sizeof(name));

  // the default is the aircraft as modelled, and is first of all; a file by its name is not another
  if (!Cg_IsLiveryName(name) || !Str_CaseCompare(name, CG_LIVERY_DEFAULT) || found->count == found->max) {
    return;
  }

  Str_Copy(found->names[found->count++], name, MAX_QPATH);
}

/**
 * @brief Orders names, as `Cg_EnumerateLiveries` offers them.
 */
static int Cg_EnumerateLiveries_comparator(const void *a, const void *b) {
  return Str_Compare(a, b);
}

/**
 * @brief Finds the liveries an aircraft has: its default, and then each `.skin` file in its directory,
 * by name, in order.
 * @param names Receives the names.
 * @param max The most names that `names` holds.
 * @return The number of names, which is at least one for a known aircraft, and otherwise none.
 */
int32_t Cg_EnumerateLiveries(int32_t index, char (*names)[MAX_QPATH], int32_t max) {

  if (index < 0 || index >= Pm_NumAircraft() || max < 1) {
    return 0;
  }

  Str_Copy(names[0], CG_LIVERY_DEFAULT, MAX_QPATH);

  CGameLiveryNames found = { .names = names + 1, .max = max - 1 };

  cgi.EnumerateFiles(va("models/aircraft/%s/*.skin", Pm_AircraftModel(Pm_Aircraft(index))), Cg_EnumerateLiveries_add, &found);

  qsort(names + 1, found.count, MAX_QPATH, Cg_EnumerateLiveries_comparator);

  return found.count + 1;
}

/**
 * @return True if the entity's trail is due another puff at the interval, in milliseconds, and sets
 * the time of the one after.
 */
static bool Cg_TrailDue(uint32_t *time, uint32_t interval) {

  if (*time > cgi.client->unclampedTime) {
    return false;
  }

  *time = cgi.client->unclampedTime + interval;
  return true;
}

/**
 * @return The interval, in milliseconds, at which a trail of the near interval leaves its puffs,
 * which widens with the distance it is seen from.
 */
static uint32_t Cg_TrailInterval(uint32_t interval, float distance) {
  return distance < CG_EXHAUST_NEAR ? interval : distance < CG_EXHAUST_FAR ? 2 * interval : 3 * interval;
}

/**
 * @return The velocity of the air at the point, in metres per second: the level's wind, at the point's
 * height above the ground beneath the view, which is near enough for a puff of smoke, and cheap.
 */
static Vec3 Cg_WindAt(const Vec3 point) {

  const PMoveWind *wind = Pm_GetWind();
  if (wind->speed <= 0.f && wind->gust <= 0.f && wind->turbulence <= 0.f) {
    return Vec3_Zero();
  }

  return Pm_WindAt(point, Maxf(0.f, point.z - module.windGround));
}

/**
 * @brief Adds a sprite that the wind carries, a puff of smoke, steam, dust or fire: it starts with the
 * wind's velocity, and what slows it, its friction, leaves it drifting downwind, as it fades.
 */
static void Cg_AddWindSprite(const CGameSprite *sprite) {

  CGameSprite s = *sprite;

  const Vec3 wind = Cg_WindAt(s.origin);
  if (!Vec3_Equal(wind, Vec3_Zero())) {
    s.velocity = Vec3_Add(s.velocity, wind);
    s.acceleration = Vec3_Fmaf(s.acceleration, s.friction * Clampf01(Vec3_Length(wind) / 2.f), Vec3_Normalize(wind));
  }

  Cg_AddSprite(&s);
}

/**
 * @brief A thin exhaust that a running engine leaves behind it, so that others can find the
 * aircraft. It darkens the sky behind it, and darkens it more with the engine's speed. A rotary's is
 * a light bluish grey from its castor oil, and an inline's a darker grey-brown.
 */
static void Cg_EngineExhaust(const PMoveAircraft *a, const Vec3 engine, const Vec3 forward, float rpm, float distance) {

  const float speed = Clampf01(rpm / a->rpmMax);
  const float scale = Clampf(distance / CG_EXHAUST_NEAR, 1.f, CG_EXHAUST_MAX_SCALE);

  const Vec3 tint = a->engine == PM_ENGINE_INLINE ? MakeVec3(.77f, .72f, .78f) : MakeVec3(.88f, .92f, .88f);

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(Vec3_Fmaf(engine, -1.f, forward), Vec3_RandomRange(-.1f, .1f)),
    .velocity = Vec3_Scale(forward, -2.f),
    .friction = 3.f,
    .lifetime = CG_EXHAUST_LIFETIME + Randomf() * 800,
    .size = RandomRangef(.5f, .75f) * (.6f + .6f * speed) * scale,
    .sizeVelocity = 2.f * scale,
    .rotation = RandomRadian(),
    .color = Vec3_Mix(Vec3_One(), tint, .3f + .7f * speed),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @return True if our engine's ignition is live, as the pilot has set it this instant, before the
 * game's word of it arrives: its magnetos are on, and its blip switch, if it has one, is not held.
 */
static bool Cg_OwnIgnition(const PMoveAircraft *a) {

  uint8_t buttons = 0;
  if (module.engineOff) {
    buttons |= BUTTON_ENGINE_OFF;
  }
  if (module.blip.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    buttons |= BUTTON_BLIP;
  }

  return Pm_Ignition(a, buttons);
}

/**
 * @brief Coughs and puffs a dark smoke from our engine, as it will not catch, and tells the pilot
 * why. The engine is stopped, its magnetos on and its tanks not dry, and the controls are not
 * where it catches: its throttle closed, or its mixture hopeless. The controls set right while it
 * coughs catch it; if they are not by its last cough, the try is over, and the magnetos go off, so
 * that it does not start of itself as the throttle is opened later: the pilot tries again. No
 * recording of an engine that coughs and fails to catch is among the sounds, so it is silent.
 */
static void Cg_EngineSputter(const PMoveAircraft *a, const Vec3 engine, const Vec3 forward, float distance) {

  const PlayerState *ps = &cgi.client->frame.ps;
  const float altitude = cgi.client->predictedState.view.origin.z;

  const bool stopped = ps->stats[STAT_ENGINE_POWER] <= 0 && ps->stats[STAT_ENGINE_HEALTH] > 0 && ps->inventory[AMMO_FUEL] > 0;

  if (!stopped || !Cg_OwnIgnition(a) || Pm_EngineCatches(a, &module.controls, altitude)) {
    module.coughs = 0;
    module.cough = 0;
    return;
  }

  const uint32_t now = cgi.client->unclampedTime;
  if (now < module.cough) {
    return;
  }

  if (module.coughs == CG_ENGINE_COUGHS) {
    module.engineOff = true;
    module.coughs = 0;
    module.cough = 0;
    return;
  }

  if (module.coughs == 0) {
    PMoveControls open = module.controls;
    open.throttle = 1.f;
    cgi.Print("The engine will not catch: %s, and start it again\n", Pm_EngineCatches(a, &open, altitude) ? "open the throttle" : "set the mixture");
  }

  module.coughs++;
  module.cough = now + CG_ENGINE_COUGH_INTERVAL;

  for (int32_t i = 0; i < 3; i++) {
    Cg_EngineExhaust(a, engine, forward, .5f * a->rpmMax, distance);
  }
}

/**
 * @brief Puffs a dark smoke from our engine, as it detonates: its altitude throttle is open below
 * the height that asks for it. The pilot is told once, and the engine loses power, which its speed
 * and the climb show. No recording of an engine knocking is among the sounds, so it is silent.
 */
static void Cg_EngineKnock(const PMoveAircraft *a, const Vec3 engine, const Vec3 forward, float distance) {

  const PlayerState *ps = &cgi.client->frame.ps;
  const float altitude = cgi.client->predictedState.view.origin.z;

  const float detonation = Pm_Detonation(a, &module.controls, altitude);

  if (detonation <= 0.f || ps->stats[STAT_ENGINE_POWER] <= 0 || !Cg_OwnIgnition(a)) {
    module.knocking = false;
    return;
  }

  if (!module.knocking) {
    module.knocking = true;
    cgi.Print("The engine is knocking: close the altitude throttle\n");
  }

  const uint32_t now = cgi.client->unclampedTime;
  if (now < module.knock) {
    return;
  }

  module.knock = now + (uint32_t) (CG_ENGINE_KNOCK_INTERVAL * (1.f - .6f * detonation));

  for (int32_t i = 0; i < 2; i++) {
    Cg_EngineExhaust(a, engine, forward, .5f * a->rpmMax, distance);
  }
}

/**
 * @brief Dust that an aircraft raises from the ground under it, beside its wheels: tan, larger
 * and fainter than its exhaust, and thicker as it rolls faster, or as its slipstream, which blows it
 * back along the heading, blows harder.
 */
static void Cg_GroundDust(const Vec3 ground, const Vec3 heading, float roll, float wash) {

  const float thickness = Maxf(roll, wash);
  const Vec3 side = MakeVec3(heading.y, -heading.x, 0.f);

  Vec3 origin = Vec3_Fmaf(ground, RandomRangef(-1.f, 1.f), side);
  origin = Vec3_Add(Vec3_Fmaf(origin, .5f, Vec3_Up()), Vec3_RandomRange(-.2f, .2f));

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = origin,
    .velocity = Vec3_Add(Vec3_Scale(heading, -6.f * wash), MakeVec3(RandomRangef(-.5f, .5f), RandomRangef(-.5f, .5f), RandomRangef(.2f, .6f))),
    .friction = 1.f,
    .lifetime = CG_DUST_LIFETIME + Randomf() * 600,
    .size = RandomRangef(1.5f, 2.25f) * (.6f + .4f * thickness),
    .sizeVelocity = 1.5f + 1.5f * thickness,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .color = Vec3_Scale(CG_DUST_COLOR, .3f + .7f * thickness),
  });
}

/**
 * @brief Trails smoke behind an engine that is worn or damaged, darker and thicker as it fails, and
 * flames and black smoke behind one that burns, from just behind its propeller. A water-cooled engine
 * above its safe temperature trails white steam.
 */
static void Cg_EngineTrail(const ClientEntity *ent, const Vec3 engine, bool smoke, bool steam) {

  const int32_t effects = ent->current.effects;

  const bool fire = effects & EF_ENGINE_FIRE;
  const bool heavy = (effects & EF_ENGINE_STATE) == EF_ENGINE_HEAVY;

  if (steam) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(engine, Vec3_RandomRange(-.3f, .3f)),
      .velocity = Vec3_Add(Vec3_RandomRange(-.6f, .6f), Vec3_Up()),
      .acceleration.z = 1.f,
      .lifetime = 1500 + Randomf() * 500,
      .size = RandomRangef(.8f, 1.2f),
      .sizeVelocity = 2.5f,
      .rotationVelocity = RandomRangef(-.5f, .5f),
      .color = MakeVec3(.7f, .72f, .75f),
    });
  }

  if (!smoke) {
    return;
  }

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(engine, Vec3_RandomRange(-.3f, .3f)),
    .velocity = Vec3_RandomRange(-.5f, .5f),
    .acceleration.z = .5f,
    .lifetime = 3000 + Randomf() * 1000,
    .size = RandomRangef(1.25f, 1.875f) * (heavy ? 1.6f : 1.f),
    .sizeVelocity = heavy ? 3.75f : 2.5f,
    .rotationVelocity = RandomRangef(-.5f, .5f),
    .color = fire ? MakeVec3(.08f, .08f, .08f) : heavy ? MakeVec3(.34f, .32f, .29f) : MakeVec3(.6f, .6f, .6f),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });

  if (fire) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = Vec3_Add(engine, Vec3_RandomRange(-.2f, .2f)),
      .velocity = Vec3_RandomRange(-.5f, .5f),
      .lifetime = 300 + Randomf() * 200,
      .size = RandomRangef(.8f, 1.6f),
      .sizeVelocity = -1.f,
      .color = ColorHSV(RandomRangef(20.f, 45.f), 1.f, 1.f).vec3,
    });
  }
}

/**
 * @return The point, in the aircraft's own frame, where the client game draws it: our own where we
 * predict it, and the others where they are interpolated.
 */
static Vec3 Cg_AircraftPoint(const ClientEntity *ent, const Vec3 point) {

  Vec3 origin = ent->origin, angles = ent->angles;

  if (ent == cgi.client->entity && Cg_IsFlying()) {
    origin = module.origin;
    angles = module.attitude;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  Vec3 p = Vec3_Fmaf(origin, point.x, forward);
  p = Vec3_Fmaf(p, -point.y, right);
  return Vec3_Fmaf(p, point.z, up);
}

/**
 * @brief Finds the ground under an aircraft's main wheels, if they are within CG_DUST_REACH metres of it,
 * which is where it raises dust, and where its wheels turn as it rolls.
 * @param ground Receives the point on the ground, under the wheels, if there is one.
 * @return True if the wheels are within reach of ground that is level enough to roll on.
 */
static bool Cg_WheelsGround(const ClientEntity *ent, const PMoveAircraft *a, Vec3 *ground) {

  const Vec3 wheels = Cg_AircraftPoint(ent, a->wheels);
  const CollisionTrace tr = cgi.Trace(wheels, Vec3_Fmaf(wheels, -CG_DUST_REACH, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);

  if (tr.fraction < 1.f && tr.plane.normal.z > .7f) {
    *ground = tr.end;
    return true;
  }

  return false;
}

/**
 * @brief A gun's flash and its report, and the bullet it fires, which the client game moves as the
 * game does. The flash flies on with the aircraft, ahead of the pilot, rather than hanging where it
 * fired while the aircraft flies through it.
 */
static void Cg_Gunfire(const ClientEntity *ent, const Vec3 gun, int32_t number, const Vec3 velocity) {

  const Vec3 muzzle = Cg_AircraftPoint(ent, gun);
  const Vec3 dir = Vec3_Normalize(velocity);
  const Vec3 aircraftVelocity = Vec3_Fmaf(velocity, -PM_BULLET_SPEED, dir);

  // in daylight, a gun's flash lights little beyond its own barrel and cowling
  Cg_AddLight(&(const CGameLight) {
    .origin = muzzle,
    .radius = 1.5f,
    .color = MakeVec3(.9f, .8f, .5f),
    .intensity = 1.f,
    .decay = 40,
  });

  Cg_AddSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = Vec3_Fmaf(muzzle, .2f, dir),
    .velocity = aircraftVelocity,
    .rotation = RandomRadian(),
    .size = .5f,
    .lifetime = 60,
    .color = MakeVec3(1.f, .9f, .7f),
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = ent->origin,
    .entity = ent,
    .sample = cgameMedia.sounds.machinegunFire[RandomRangeu(0, lengthof(cgameMedia.sounds.machinegunFire))],
    .pitch = RandomRangei(-5, 6),
  });

  if (numBullets == CG_MAX_BULLETS) {
    return;
  }

  bullets[numBullets++] = (CGameBullet) {
    .number = number,
    .muzzle = muzzle,
    .origin = muzzle,
    .velocity = velocity,
    .time = cgi.client->unclampedTime,
    .stepped = cgi.client->unclampedTime,
  };
}

/**
 * @return How much larger to draw a bullet's strike at the point, for its distance from the view.
 */
static float Cg_StrikeScale(const Vec3 point) {
  return Clampf(Vec3_Distance(point, cgi.view->origin) / CG_STRIKE_NEAR, 1.f, CG_STRIKE_MAX_SCALE);
}

/**
 * @brief A bullet striking the ground or a building, as Quetoo's own bullets strike, in metres and in
 * the colours of earth: a splash of earth thrown up, and its spikes along the ground, both darkening
 * what lies behind them, clods tossed out that fall, a puff of tan dust, and a mark where it struck.
 * The clods do not bounce, which would trace each one every frame: they fall into the ground.
 */
static void Cg_BulletImpact(const Vec3 point, const Vec3 normal) {

  const float scale = Cg_StrikeScale(point);
  const Vec3 origin = Vec3_Fmaf(point, .05f, normal);
  const Vec3 earth = MakeVec3(.42f, .35f, .27f);
  const float splash = RandomRangef(1.3f, 1.7f) * scale;

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = origin,
    .rotation = RandomRadian(),
    .size = splash,
    .lifetime = 320,
    .color = earth,
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = origin,
    .rotation = RandomRadian(),
    .size = splash,
    .lifetime = 320,
    .color = earth,
    .endColor = Vec3_One(),
    .dir = normal,
    .flags = SPRITE_DARKEN,
  });

  for (int32_t i = 0; i < 8; i++) {
    const uint32_t lifetime = RandomRangeu(800, 1200);
    const float size = RandomRangef(.06f, .16f) * Minf(scale, 3.f);

    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = origin,
      .velocity = Vec3_Scale(Vec3_Mix(Vec3_RandomDir(), normal, .5f), RandomRangef(3.f, 4.5f)),
      .acceleration.z = -CG_DEBRIS_GRAVITY,
      .size = size,
      .sizeVelocity = -size * .6f,
      .lifetime = lifetime,
      .color = MakeVec3(.3f, .25f, .2f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  // the dust, lit, lightens the ground it rises from, as the dust of a rolling aircraft does
  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.puffCloud,
    .origin = Vec3_Fmaf(point, .15f, normal),
    .velocity = Vec3_Scale(normal, .3f),
    .size = RandomRangef(1.f, 1.7f) * scale,
    .sizeVelocity = 2.f * scale,
    .rotation = RandomRadian(),
    .lifetime = 800,
    .color = MakeVec3(.4f, .34f, .24f),
  });

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.bullet[Randomi() % lengthof(cgameMedia.decals.bullet)],
    .origin = point,
    .radius = RandomRangef(.4f, .6f),
    .color = Color3bv(0x2a2018),
    .lifetime = 12000 + Randomf() * 10000,
    .rotation = RandomRadian(),
  });
}

/**
 * @brief A bullet entering water: a small ring and a few droplets.
 */
static void Cg_BulletSplash(const Vec3 point) {

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.waterRing,
    .origin = Vec3_Add(point, MakeVec3(0.f, 0.f, .05f)),
    .size = .2f,
    .sizeVelocity = 1.5f,
    .lifetime = 500,
    .color = MakeVec3(.8f, .9f, 1.f),
  });

  for (int32_t i = 0; i < 4; i++) {
    const uint32_t lifetime = RandomRangeu(400, 700);
    const float size = RandomRangef(.08f, .14f);

    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = point,
      .velocity = MakeVec3(RandomRangef(-1.5f, 1.5f), RandomRangef(-1.5f, 1.5f), RandomRangef(2.f, 5.f)),
      .acceleration.z = -CG_DEBRIS_GRAVITY,
      .size = size,
      .sizeVelocity = -size / MILLIS_TO_SECONDS(lifetime),
      .lifetime = lifetime,
      .color = MakeVec3(.8f, .9f, 1.f),
      .lighting = 1.f,
    });
  }
}

/**
 * @brief Ends the tracer of the bullet that the game says struck at the point: the latest fired of
 * that number, as the game reuses a spent bullet's.
 */
static void Cg_BulletStruck(int32_t number, const Vec3 point) {

  for (int32_t i = numBullets - 1; i >= 0; i--) {
    if (bullets[i].number == number && !bullets[i].struck) {
      bullets[i].struck = true;
      bullets[i].end = point;
      return;
    }
  }
}

/**
 * @brief Moves the bullets in flight, and draws their trails: each is a tracer, a burning streak
 * whose head glows large enough to be seen far off, and leaves faint smoke. A bullet is done where
 * the game says it struck, or when it is spent. It is not traced here: the game traces each, and
 * tells what it strikes, so that its strike is the game's and is paid for once. Until the word comes,
 * it flies on into what it struck, hidden there.
 */
static void Cg_AddBullets(void) {

  const uint32_t time = cgi.client->unclampedTime;

  for (int32_t i = 0; i < numBullets; i++) {
    CGameBullet *b = &bullets[i];

    Vec3 origin = b->origin, velocity = b->velocity;
    Pm_ProjectileMove(&origin, &velocity, PM_BULLET_DRAG, (time - b->stepped) / 1000.f);

    Vec3 end = origin;
    bool done = time - b->time > PM_BULLET_LIFE;

    // struck, it is drawn to the point it struck, unless it has flown past it while the word came
    if (b->struck) {
      done = true;
      end = Vec3_Dot(Vec3_Subtract(b->end, b->origin), b->velocity) > 0.f ? b->end : b->origin;
    }

    float length;
    const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(end, b->origin), &length);

    for (b->smoke += length; b->smoke > CG_BULLET_SMOKE; b->smoke -= CG_BULLET_SMOKE) {
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.smoke,
        .origin = Vec3_Fmaf(end, -b->smoke, dir),
        .size = .15f,
        .sizeVelocity = .4f,
        .rotation = RandomRadian(),
        .lifetime = 1500,
        .color = MakeVec3(.2f, .2f, .2f),
        .lighting = 1.f,
      });
    }

    const float distance = Vec3_Distance(end, cgi.view->origin);
    const Vec3 color = MakeVec3(1.f, .45f, .15f);

    if (length > 0.f) {
      cgi.AddBeam(cgi.view, &(RenderBeam) {
        .start = end,
        .end = Vec3_Fmaf(end, -Minf(CG_TRACER_LENGTH, Vec3_Distance(end, b->muzzle)), dir),
        .size = Maxf(.08f, distance * .0015f),
        .image = cgameMedia.beams.tracer,
        .color = color,
      });
    }

    cgi.AddSprite(cgi.view, &(RenderSprite) {
      .media = (RenderMedia *) cgameMedia.sprites.explosionGlow,
      .origin = end,
      .size = Maxf(.6f, distance * .008f),
      .color = color,
    });

    if (done) {
      bullets[i--] = bullets[--numBullets];
      continue;
    }

    b->origin = origin;
    b->velocity = velocity;
    b->stepped = time;
  }
}

/**
 * @brief How long after the pilot dies the respawn menu opens, in milliseconds, so that they see
 * their end first.
 */
#define CG_RESPAWN_MENU_DELAY 1500

/**
 * @brief Opens the respawn menu as the pilot joins, as a spectator who has not chosen their side,
 * or a moment after they die; counts down in it while it is up; and closes it once they fly. It
 * takes the keys from the game the first time it may: at once, or as the console that had them
 * closes. Once seen, Escape hides it, as any menu, and brings it back. They may leave it for the
 * main menu, and it comes back as they return to the game, so that a spectator, who has no other
 * way in, is never stranded. A dead pilot may press fire to respawn as ever.
 */
static void Cg_UpdateRespawn(void) {

  const PlayerState *ps = &cgi.client->frame.ps;

  const bool joining = ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE] && ps->pmState.type != PM_FREEZE;
  const bool dead = ps->pmState.type == PM_DEAD && !ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE];

  if (cgi.client->demoServer || !(joining || dead)) {
    module.died = 0;
    module.respawnShown = false;
    if (module.respawnOpened) {
      module.respawnOpened = false;
      if (cgi.TopViewController() == (ViewController *) module.respawn) {
        cgi.PopViewController();
        if (cgi.GetKeyDest() == KEY_UI) {
          cgi.SetKeyDest(KEY_GAME);
        }
      }
    }
    return;
  }

  if (!module.died) {
    module.died = cgi.client->unclampedTime ?: 1;
  }

  // a dead pilot sees their end before it first opens
  if (!module.respawnOpened && dead && cgi.client->unclampedTime - module.died < CG_RESPAWN_MENU_DELAY) {
    return;
  }

  if (!module.respawn) {
    module.respawn = (RespawnViewController *) $((ViewController *) alloc(RespawnViewController), init);
  }

  const ViewController *menu = (ViewController *) module.respawn;

  // as the wait begins, and as they return to the game from the main menu they left it for
  if (!menu->parentViewController && (!module.respawnOpened || cgi.GetKeyDest() == KEY_GAME)) {
    if (!module.respawnOpened) {
      module.respawn->requested = false;
    }

    cgi.PushViewController((ViewController *) module.respawn);

    module.respawnOpened = true;
    module.respawnShown = false;
  }

  if (cgi.TopViewController() == menu) {
    if (cgi.GetKeyDest() == KEY_UI) {
      module.respawnShown = true;
    } else if (!module.respawnShown && cgi.GetKeyDest() == KEY_GAME) {
      cgi.SetKeyDest(KEY_UI);
      module.respawnShown = true;
    }
  }

  $(module.respawn, update);
}

/**
 * @brief Throws a part off an aircraft, from where it was drawn: it carries on at the aircraft's
 * speed, kicked away from it, and tumbles.
 */
static void Cg_ShedPart(const RenderEntity *part, const Vec3 velocity) {

  CGameDebris *d = &debris[nextDebris];
  nextDebris = (nextDebris + 1) % CG_MAX_DEBRIS;

  *d = (CGameDebris) {
    .e = *part,
    .velocity = Vec3_Add(velocity, MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), RandomRangef(1.f, 4.f))),
    .spin = MakeVec3(RandomRangef(-360.f, 360.f), RandomRangef(-360.f, 360.f), RandomRangef(-360.f, 360.f)),
    .time = cgi.client->unclampedTime,
  };

  d->e.id = d;
  d->e.effects &= ~EF_SELF;
}

/**
 * @brief The most structures that are in the air or lie on the ground at once, as pieces; the fastest a
 * piece falls, in metres per second; how long, in milliseconds, one lasts and how much of it fades
 * away; how long a landed piece takes to settle flat; and how far a piece is taken to drift, in
 * seconds of its speed, while the ground below its path is found.
 */
#define CG_MAX_PIECES 8
#define CG_PIECE_MEMBERS 12
#define CG_PIECE_DESCENT 30.f
#define CG_PIECE_LIFETIME 30000
#define CG_PIECE_FADE 3000
#define CG_PIECE_SETTLE .4f
#define CG_PIECE_DRIFT 4.f

/**
 * @brief How far, in metres, from the centre line an engine is, to be on a wing and not the fuselage.
 */
#define CG_WING_ENGINE 1.f

/**
 * @brief A structure that separated from an aircraft, in the air or on the ground: its model, and the
 * models of the control surfaces and wheels nested in it, each with where it was, from the structure's
 * pivot, in the aircraft's axes as it came apart, which the piece carries rigidly as it tumbles.
 * Pieces are cosmetic, and the client game's alone: no entity of the server's is one.
 */
typedef struct {
  RenderEntity e;
  Vec3 axes[3];
  Vec3 translation;
} CGamePieceMember;

typedef struct {
  CGamePieceMember members[CG_PIECE_MEMBERS];
  int32_t numMembers;

  /**
   * @brief The pivot, in the world, and the piece's forward, left and up, which turn as it tumbles.
   */
  Vec3 origin, velocity;
  Vec3 axes[3];

  /**
   * @brief The angular velocity, in radians per second about the world's axes.
   */
  Vec3 spin;

  /**
   * @brief How far the pivot is above the lowest point of the piece as it lies flat, and the height of
   * the ground that it falls to, found once as it separated, or -FLT_MAX if there is none.
   */
  float rest, ground;

  uint32_t time, landedTime;
  bool landed;
  Vec3 landedOrigin, landedAxes[3];
} CGamePiece;

static CGamePiece pieces[CG_MAX_PIECES];
static int32_t nextPiece;

/**
 * @return The bit of `PMoveLostSurfaces` that is the structure's.
 */
static int32_t Cg_StructureBit(CGameBreak structure) {

  switch (structure) {
    case CG_BREAK_LEFT:
      return PM_LOST_WING_LEFT;
    case CG_BREAK_RIGHT:
      return PM_LOST_WING_RIGHT;
    case CG_BREAK_TAIL:
      return PM_LOST_TAIL;
    default:
      return 0;
  }
}

/**
 * @return The index of the structure that the part is, or is nested in, or -1.
 */
static int32_t Cg_PartOwner(const CGameParts *parts, int32_t i) {

  for (; i >= 0; i = parts->parts[i].parent) {
    if (parts->parts[i].structure) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief Separates a structure from an aircraft, as a piece of its own: the structure's model, and every
 * control surface and wheel that is nested in it, as they were drawn on the aircraft, which now carries
 * them as it tumbles. It begins at the aircraft's velocity, with a kick, and falls with gravity and
 * drag. One trace, as it begins, finds the ground below where it is bound, so that it is not traced
 * for as it falls; it lands there, settles flat, lies a while, and fades.
 * @param owner The structure's part.
 * @param aircraft The aircraft's entity as it is drawn, whose pose and livery the piece takes.
 * @param velocity The aircraft's velocity, which the piece leaves at.
 * @param kick Added to it, in the aircraft's own axes: x forward, y to the left, z up.
 */
static void Cg_SeparatePiece(const CGameParts *parts, const RenderModel *const *models, int32_t owner, const RenderEntity *aircraft,
                             const CGameModelSkin *livery, const float deflections[CG_NUM_DEFLECTIONS], const float *rolls,
                             const Vec3 velocity, const Vec3 kick) {

  CGamePiece *piece = &pieces[nextPiece];
  nextPiece = (nextPiece + 1) % CG_MAX_PIECES;

  memset(piece, 0, sizeof(*piece));

  const CGamePart *structure = &parts->parts[owner];

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);
  const Vec3 left = Vec3_Negate(right);

  piece->axes[0] = forward;
  piece->axes[1] = left;
  piece->axes[2] = up;

  piece->origin = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(aircraft->origin, structure->pivot.x, forward), structure->pivot.y, left), structure->pivot.z, up);
  piece->rest = structure->rest;

  for (int32_t i = 0; i < parts->numParts && piece->numMembers < CG_PIECE_MEMBERS; i++) {
    if (!models[i] || Cg_PartOwner(parts, i) != owner) {
      continue;
    }

    CGamePieceMember *member = &piece->members[piece->numMembers++];

    member->e = *aircraft;
    member->e.model = models[i];
    member->e.effects &= ~EF_SELF;
    Cg_ApplyModelSkin(livery, &member->e);

    Cg_PartFrame(parts, i, deflections, rolls, member->axes, &member->translation);
    member->translation = Vec3_Subtract(member->translation, structure->pivot);
  }

  // it leaves at the aircraft's speed, thrown off it, and tumbles about a random axis, mostly its own
  // length, as a wing's lift and drag turn it
  piece->velocity = Vec3_Add(velocity, Vec3_Add(Vec3_Add(Vec3_Scale(forward, kick.x), Vec3_Scale(left, kick.y)), Vec3_Scale(up, kick.z)));
  piece->spin = Vec3_Add(Vec3_Scale(forward, RandomRangef(-6.f, 6.f)), Vec3_RandomRange(-3.f, 3.f));
  piece->time = cgi.client->unclampedTime;

  // the ground below it, where it will have drifted to as its drag takes its speed: one trace
  const float tau = CG_PIECE_DESCENT * CG_PIECE_DESCENT / PM_GRAVITY;
  const Vec3 horizontal = MakeVec3(piece->velocity.x, piece->velocity.y, 0.f);
  const float drift = tau * logf(1.f + PM_GRAVITY * Vec3_Length(horizontal) * CG_PIECE_DRIFT / (CG_PIECE_DESCENT * CG_PIECE_DESCENT));
  const Vec3 bound = Vec3_Fmaf(piece->origin, drift, Vec3_Normalize(horizontal));
  const Vec3 above = Vec3_Fmaf(bound, Minf(structure->radius, 3.f) + 1.f, Vec3_Up());
  const CollisionTrace tr = cgi.Trace(above, Vec3_Fmaf(above, -8192.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  // one that starts in the ground, as a wreck's do, is already down, and is thrown up from it
  piece->ground = tr.startSolid ? piece->origin.z - piece->rest : (tr.fraction < 1.f ? tr.end.z : -FLT_MAX);
}

/**
 * @brief Scatters an aircraft's structures that are still on it, from a crash: each is thrown from the
 * point of impact, up and away, and lands about it, a wing or the tail at a time. What is left of it
 * is the fuselage, which burns where it lies.
 * @param ent The aircraft that crashed.
 * @param impact Where it struck.
 */
static void Cg_ScatterAircraft(const ClientEntity *ent, const Vec3 impact) {

  const int32_t index = Cg_AircraftIndex(ent);
  if (index < 0 || !aircraftModels[index]) {
    return;
  }

  const CGameParts *parts = &aircraftParts[index];

  PMoveControls controls;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(ent->current.data, &controls, &rpm, &lost);

  RenderEntity aircraft = {
    .id = ent,
    .model = aircraftModels[index],
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .effects = ent->current.effects,
  };

  const float deflections[CG_NUM_DEFLECTIONS] = { 0.f };

  Vec3 forward, right, up;
  Vec3_Vectors(ent->angles, &forward, &right, &up);
  const Vec3 left = Vec3_Negate(right);

  for (int32_t i = 0; i < parts->numParts; i++) {
    const CGamePart *part = &parts->parts[i];
    const int32_t bit = Cg_StructureBit(part->structure);

    if (!bit || (lost & bit) || (surfaces[ent->current.number].scattered & bit) || !partModels[index][i]) {
      continue;
    }

    // thrown from where it struck, level with it and a little up
    const Vec3 center = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(ent->origin, part->pivot.x, forward), part->pivot.y, left), part->pivot.z, up);
    Vec3 away = Vec3_Subtract(center, impact);
    away.z = 0.f;
    away = Vec3_Length(away) < .1f ? Vec3_RandomRange(-1.f, 1.f) : away;
    away.z = 0.f;
    away = Vec3_Normalize(away);

    const Vec3 kick = Vec3_Add(Vec3_Scale(away, RandomRangef(5.f, 11.f)), MakeVec3(0.f, 0.f, RandomRangef(3.f, 8.f)));

    // the kick is in the aircraft's axes, to which the world's is turned back
    const Vec3 local = MakeVec3(Vec3_Dot(kick, forward), Vec3_Dot(kick, left), Vec3_Dot(kick, up));

    Cg_SeparatePiece(parts, partModels[index], i, &aircraft, Cg_AircraftLivery(ent), deflections, NULL, Vec3_Zero(), local);

    surfaces[ent->current.number].scattered |= bit;
  }

  surfaces[ent->current.number].scatterOrigin = ent->current.origin;
}

/**
 * @brief Moves the pieces that separated from aircraft, which fall, tumbling, as drag lets them, to the
 * ground that was found below them; land and settle flat; lie where they landed; and fade, and are
 * gone.
 */
static void Cg_AddPieces(void) {

  const float dt = cgi.client->worldMsec / 1000.f;
  const uint32_t now = cgi.client->unclampedTime;

  for (int32_t i = 0; i < CG_MAX_PIECES; i++) {
    CGamePiece *piece = &pieces[i];
    if (!piece->numMembers) {
      continue;
    }

    const uint32_t age = now - piece->time;
    if (age > CG_PIECE_LIFETIME) {
      piece->numMembers = 0;
      continue;
    }

    if (!piece->landed) {
      piece->velocity.z -= PM_GRAVITY * dt;

      // drag that grows as the square of its speed through the air holds it to its descent, and the
      // air carries it downwind
      const Vec3 wind = Cg_WindAt(piece->origin);
      piece->velocity = Vec3_Subtract(piece->velocity, wind);

      const float drag = PM_GRAVITY * Vec3_Length(piece->velocity) / (CG_PIECE_DESCENT * CG_PIECE_DESCENT);
      piece->velocity = Vec3_Add(Vec3_Scale(piece->velocity, Maxf(0.f, 1.f - drag * dt)), wind);
      piece->spin = Vec3_Scale(piece->spin, Maxf(0.f, 1.f - .15f * dt));

      piece->origin = Vec3_Fmaf(piece->origin, dt, piece->velocity);

      float rate;
      const Vec3 axis = Vec3_NormalizeLength(piece->spin, &rate);
      if (rate > 0.f) {
        for (int32_t j = 0; j < 3; j++) {
          piece->axes[j] = Vec3_Normalize(Cg_TurnVector(piece->axes[j], axis, rate * dt));
        }
      }

      if (piece->velocity.z <= 0.f && piece->origin.z - piece->rest <= piece->ground) {
        piece->landed = true;
        piece->landedTime = now;
        piece->landedOrigin = piece->origin;
        memcpy(piece->landedAxes, piece->axes, sizeof(piece->axes));
        piece->velocity = Vec3_Zero();
      }
    } else {

      // it settles, flat, upright, at the heading that it fell with, onto the ground
      const float t = Smoothf(Clampf01((now - piece->landedTime) / (1000.f * CG_PIECE_SETTLE)), 0.f, 1.f);

      Vec3 level = piece->landedAxes[0];
      level.z = 0.f;
      if (Vec3_Length(level) < .2f) {
        level = piece->landedAxes[1];
        level.z = 0.f;
        level = Vec3_Cross(Vec3_Up(), level);
      }
      level = Vec3_Normalize(level);

      const Vec3 flat[3] = { level, Vec3_Cross(Vec3_Up(), level), Vec3_Up() };

      piece->axes[2] = Vec3_Normalize(Vec3_Mix(piece->landedAxes[2], flat[2], t));
      piece->axes[0] = Vec3_Normalize(Vec3_Subtract(Vec3_Mix(piece->landedAxes[0], flat[0], t), Vec3_Scale(piece->axes[2], Vec3_Dot(Vec3_Mix(piece->landedAxes[0], flat[0], t), piece->axes[2]))));
      piece->axes[1] = Vec3_Cross(piece->axes[2], piece->axes[0]);

      piece->origin.z = Mixf(piece->landedOrigin.z, piece->ground + piece->rest, t);
    }

    // in its last moments it fades
    const uint32_t left = CG_PIECE_LIFETIME - age;
    const float fade = left < CG_PIECE_FADE ? (float) left / CG_PIECE_FADE : 1.f;

    for (int32_t j = 0; j < piece->numMembers; j++) {
      CGamePieceMember *member = &piece->members[j];

      member->e.id = member;
      Cg_PartPlace(member->axes, member->translation, piece->axes[0], piece->axes[1], piece->axes[2], piece->origin,
                   &member->e.origin, &member->e.angles);

      if (fade < 1.f) {
        member->e.color.w = fade;
        member->e.effects |= EF_BLEND | EF_NO_SHADOW;
      }

      cgi.AddEntity(cgi.view, &member->e);
    }
  }
}

/**
 * @brief Moves the pieces shed from aircraft, which fall, tumbling, no faster than their drag lets
 * them, until they strike something, and adds them to the scene. A piece lies where it fell for a
 * while, and then is gone.
 */
static void Cg_AddDebris(void) {

  const float dt = cgi.client->worldMsec / 1000.f;

  for (int32_t i = 0; i < CG_MAX_DEBRIS; i++) {
    CGameDebris *d = &debris[i];
    if (!d->e.model) {
      continue;
    }

    if (cgi.client->unclampedTime - d->time > CG_DEBRIS_LIFETIME) {
      d->e.model = NULL;
      continue;
    }

    if (!d->landed) {
      d->velocity.z -= PM_GRAVITY * dt;

      // drag that grows as the square of its speed through the air holds it to its descent, and the
      // air carries it downwind
      const Vec3 wind = Cg_WindAt(d->e.origin);
      d->velocity = Vec3_Subtract(d->velocity, wind);

      const float drag = PM_GRAVITY * Vec3_Length(d->velocity) / (CG_DEBRIS_DESCENT * CG_DEBRIS_DESCENT);
      d->velocity = Vec3_Add(Vec3_Scale(d->velocity, Maxf(0.f, 1.f - drag * dt)), wind);

      d->e.angles = Vec3_ClampEuler(Vec3_Fmaf(d->e.angles, dt, d->spin));

      const Vec3 end = Vec3_Fmaf(d->e.origin, dt, d->velocity);
      const CollisionTrace tr = cgi.Trace(d->e.origin, end, Box3f(.2f, .2f, .2f), NULL, CONTENTS_MASK_SOLID);

      d->e.origin = tr.end;
      d->landed = tr.fraction < 1.f || tr.startSolid;
    }

    cgi.AddEntity(cgi.view, &d->e);
  }
}

/**
 * @brief The most windsocks a level may stand.
 */
#define CG_MAX_WINDSOCKS 32

/**
 * @brief The windsock's models: its pole, which stands still, its frame, which turns, and its sock's
 * segments, from the mouth to the tail, each bent at its joints.
 */
static struct {
  const RenderModel *pole, *frame, *segments[CG_WINDSOCK_SEGMENTS];
} windsockModels;

/**
 * @brief The level's windsocks, `misc_windsock`, which the client game reads from its entities and
 * draws, each where it stands, at the foot of its pole, as the wind at it hangs it; and the time they
 * were last moved through it. The game has no use for them, and frees them.
 */
static struct {
  Vec3 origin;
  float angle;
  CGameWindsock sock;
} windsocks[CG_MAX_WINDSOCKS];

static int32_t numWindsocks;
static uint32_t windsockTime;

/**
 * @return The wind at the windsock that stands at the origin: at its sock, its height above the ground.
 */
static Vec3 Cg_WindsockWind(const Vec3 origin) {
  return Pm_WindAt(Vec3_Fmaf(origin, CG_WINDSOCK_HEIGHT, Vec3_Up()), CG_WINDSOCK_HEIGHT);
}

/**
 * @brief Loads the windsock's models, and finds the level's windsocks among its entities, each hung
 * as the wind at it hangs it now, its tail fluttering in a phase of its own.
 */
static void Cg_LoadWindsocks(void) {

  windsockModels.pole = cgi.LoadModel("models/mapobjects/windsock/pole.obj");
  windsockModels.frame = cgi.LoadModel("models/mapobjects/windsock/frame.obj");

  for (int32_t i = 0; i < CG_WINDSOCK_SEGMENTS; i++) {
    windsockModels.segments[i] = cgi.LoadModel(va("models/mapobjects/windsock/sock%d.obj", i));
  }

  numWindsocks = 0;
  windsockTime = cgi.client->time;

  const CollisionBsp *bsp = cgi.WorldModel()->bsp->collision;
  for (int32_t i = 0; i < bsp->numEntities; i++) {
    const Entity *def = bsp->entities[i];

    if (Str_Compare(cgi.EntityValue(def, "classname")->string, "misc_windsock")) {
      continue;
    }

    if (numWindsocks == CG_MAX_WINDSOCKS) {
      Cg_Warn("More than %d misc_windsock\n", CG_MAX_WINDSOCKS);
      break;
    }

    const Vec3 origin = cgi.EntityValue(def, "origin")->vec3;
    const float angle = cgi.EntityValue(def, "angle")->value;
    const float phase = fmodf(fabsf(origin.x * .013f + origin.y * .029f), 2.f * (float) M_PI);

    windsocks[numWindsocks].origin = origin;
    windsocks[numWindsocks].angle = angle;
    Cg_WindsockInit(&windsocks[numWindsocks].sock, Cg_WindsockWind(origin), angle, phase);

    numWindsocks++;
  }
}

/**
 * @brief Adds a part of a windsock to the scene, as a map's model is: scenery, which dissolves at
 * `r_entityDistance`.
 */
static void Cg_AddWindsockPart(const RenderModel *model, const Vec3 origin, const Vec3 angles) {

  if (model) {
    cgi.AddEntity(cgi.view, &(const RenderEntity) {
      .model = model,
      .origin = origin,
      .angles = angles,
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
      .effects = EF_SCENERY,
    });
  }
}

/**
 * @brief Moves each windsock through the wind at it since the last frame, and adds it to the scene: its
 * pole, its frame turned downwind, and its sock's segments, each bent at its joints.
 */
static void Cg_AddWindsocks(void) {

  const uint32_t time = cgi.client->time;
  const float seconds = time > windsockTime ? (time - windsockTime) / 1000.f : 0.f;
  windsockTime = time;

  for (int32_t i = 0; i < numWindsocks; i++) {
    CGameWindsock *sock = &windsocks[i].sock;
    const Vec3 origin = windsocks[i].origin;

    Cg_WindsockUpdate(sock, Cg_WindsockWind(origin), seconds);

    Cg_AddWindsockPart(windsockModels.pole, origin, MakeVec3(0.f, windsocks[i].angle, 0.f));

    const Vec3 angles = MakeVec3(0.f, sock->yaw, 0.f);
    Cg_AddWindsockPart(windsockModels.frame, origin, angles);

    Vec3 forward, right, up;
    Vec3_Vectors(angles, &forward, &right, &up);

    for (int32_t j = 0; j < CG_WINDSOCK_SEGMENTS; j++) {
      Vec3 axes[3], translation, segmentOrigin, segmentAngles;
      Cg_WindsockFrame(sock, j, axes, &translation);
      Cg_PartPlace(axes, translation, forward, Vec3_Negate(right), up, origin, &segmentOrigin, &segmentAngles);
      Cg_AddWindsockPart(windsockModels.segments[j], segmentOrigin, segmentAngles);
    }
  }
}

/**
 * @brief Adds the bullets in flight to the scene, the pieces shed from aircraft, and the windsocks.
 */
static void Cg_SceneDidPopulate_Aces(const ClientFrame *frame) {

  previous.SceneDidPopulate(frame);

  Cg_AddBullets();

  Cg_AddDebris();
  Cg_AddPieces();

  Cg_AddWindsocks();
}

/**
 * @brief Opens, updates and closes the respawn menu, on the main thread, as a menu must be.
 */
static void Cg_SceneWillPopulate_Aces(const ClientFrame *frame) {

  previous.SceneWillPopulate(frame);

  Pm_SetWindTime(cgi.client->time);

  const Vec3 eye = cgi.view->origin;
  const CollisionTrace ground = cgi.Trace(eye, Vec3_Fmaf(eye, -300.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);
  module.windGround = ground.startSolid ? eye.z : ground.end.z;

  Cg_UpdateRespawn();
}

/**
 * @brief A bullet striking an aircraft: a small flash, a puff of what it tore through, and shreds of
 * doped fabric and splinters that the slipstream leaves behind, tumbling as they fall. Most are dark,
 * darkening what lies behind them, and seen against the sky; a few light splinters are added.
 */
static void Cg_Hit(const Vec3 point, const Vec3 normal) {

  const float scale = Cg_StrikeScale(point);

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = Vec3_Fmaf(point, .05f, normal),
    .rotation = RandomRadian(),
    .size = .3f * scale,
    .lifetime = 100,
    .color = MakeVec3(1.f, .9f, .7f),
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Fmaf(point, .1f, normal),
    .velocity = Vec3_Scale(normal, .8f),
    .size = .25f * scale,
    .sizeVelocity = .5f * scale,
    .rotation = RandomRadian(),
    .lifetime = 700,
    .color = MakeVec3(.5f, .48f, .45f),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });

  static const struct {
    Vec3 color;
    RenderSpriteFlags flags;
  } shreds[] = {
    { .color = { .x = .32f, .y = .29f, .z = .24f }, .flags = SPRITE_DARKEN }, // doped fabric
    { .color = { .x = .22f, .y = .18f, .z = .14f }, .flags = SPRITE_DARKEN }, // dirty fabric
    { .color = { .x = .14f, .y = .12f, .z = .1f }, .flags = SPRITE_DARKEN }, // dark bits
    { .color = { .x = .45f, .y = .32f, .z = .18f } }, // splinters
  };

  for (int32_t i = 0; i < 10; i++) {
    const uint32_t lifetime = RandomRangeu(1000, 1600);
    const float size = RandomRangef(.06f, .14f) * Minf(scale, 2.5f);

    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Fmaf(point, .05f, normal),
      .velocity = Vec3_Add(Vec3_Scale(normal, RandomRangef(1.f, 4.f)), Vec3_RandomRange(-3.f, 3.f)),
      .acceleration.z = -CG_DEBRIS_GRAVITY,
      .friction = 1.f,
      .size = size,
      .sizeVelocity = -size / MILLIS_TO_SECONDS(lifetime) * .5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-10.f, 10.f),
      .lifetime = lifetime,
      .color = shreds[i % lengthof(shreds)].color,
      .endColor = (shreds[i % lengthof(shreds)].flags & SPRITE_DARKEN) ? Vec3_One() : Vec3_Zero(),
      .flags = shreds[i % lengthof(shreds)].flags,
    });
  }
}

/**
 * @brief A crater in the ground at the origin, of the radius, in metres, that its thrown earth
 * reaches; its bowl is about a third of that. It is seen from the air long after the smoke has gone,
 * and fades after a few minutes.
 */
static void Cg_Crater(const Vec3 origin, float radius) {

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.crater[Randomi() % lengthof(cgameMedia.decals.crater)],
    .origin = origin,
    .radius = radius,
    .color = COLOR_RGB_WHITE,
    .lifetime = 120000 + Randomf() * 60000,
    .rotation = RandomRadian(),
  });
}

/**
 * @brief A bomb bursting: a flash, a fireball, and a column of earth and smoke.
 */
static void Cg_Burst(const Vec3 origin) {

  const Vec3 center = Vec3_Add(origin, MakeVec3(0.f, 0.f, 2.f));

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 40.f,
    .color = MakeVec3(1.f, .6f, .3f),
    .intensity = 3.f,
    .decay = 600,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosion,
    .origin = center,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 10.f,
    .sizeVelocity = 4.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  // the shockwave races out along the ground, as the rocket's ring does, to the edge of the blast
  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosionRing02,
    .origin = Vec3_Add(origin, MakeVec3(0.f, 0.f, .5f)),
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosionRing02, 20),
    .size = 6.f,
    .sizeVelocity = 160.f,
    .sizeAcceleration = -160.f,
    .rotation = RandomRadian(),
    .dir = Vec3_Up(),
    .color = MakeVec3(.6f, .55f, .5f),
  });

  // and leaves a crater, seen from the air long after the smoke has gone
  Cg_Crater(origin, RandomRangef(9.f, 12.f));

  for (int32_t i = 0; i < 8; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-2.f, 2.f)),
      .velocity = MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), RandomRangef(4.f, 12.f)),
      .size = RandomRangef(3.f, 5.f),
      .sizeVelocity = 2.f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(3000.f, 5000.f),
      .color = MakeVec3(.25f, .22f, .18f),
      .lighting = 1.f,
    });
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = origin,
    .sample = cgameMedia.sounds.explosion,
  });
}

/**
 * @brief An aircraft crashing: a flash, a fireball and black smoke, and a crater, smaller than a
 * bomb's burst. Its wreck burns on, by its engine's fire.
 */
static void Cg_Crash(const Vec3 origin) {

  const Vec3 center = Vec3_Add(origin, MakeVec3(0.f, 0.f, 1.f));

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 25.f,
    .color = MakeVec3(1.f, .55f, .25f),
    .intensity = 2.f,
    .decay = 800,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosion,
    .origin = center,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 6.f,
    .sizeVelocity = 3.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  Cg_Crater(origin, RandomRangef(5.f, 7.f));

  for (int32_t i = 0; i < 6; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-1.5f, 1.5f)),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(3.f, 8.f)),
      .size = RandomRangef(2.f, 3.5f),
      .sizeVelocity = 1.5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(2500.f, 4000.f),
      .color = MakeVec3(.08f, .07f, .06f),
      .lighting = 1.f,
    });
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = origin,
    .sample = cgameMedia.sounds.explosion,
  });
}

/**
 * @brief A balloon striking the ground, burning: a bomb's burst and its crater, and more: fireballs
 * of burning hydrogen, a column of black smoke that rises high, and flames that it leaves lying about.
 */
static void Cg_BalloonCrash(const Vec3 origin) {

  Cg_Burst(origin);

  const Vec3 center = Vec3_Add(origin, MakeVec3(0.f, 0.f, 4.f));

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 90.f,
    .color = MakeVec3(1.f, .55f, .2f),
    .intensity = 4.f,
    .decay = 1500,
  });

  for (int32_t i = 0; i < 6; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.explosion,
      .origin = Vec3_Add(center, MakeVec3(RandomRangef(-9.f, 9.f), RandomRangef(-9.f, 9.f), RandomRangef(0.f, 6.f))),
      .velocity = MakeVec3(0.f, 0.f, RandomRangef(1.f, 5.f)),
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, RandomRangef(18.f, 26.f)),
      .size = RandomRangef(10.f, 16.f),
      .sizeVelocity = 5.f,
      .rotation = RandomRadian(),
      .color = MakeVec3(1.f, 1.f, 1.f),
    });
  }

  // the column of smoke that hangs over a burning balloon
  for (int32_t i = 0; i < 16; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, MakeVec3(RandomRangef(-6.f, 6.f), RandomRangef(-6.f, 6.f), RandomRangef(0.f, 5.f))),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(10.f, 22.f)),
      .size = RandomRangef(6.f, 10.f),
      .sizeVelocity = 3.5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(6000.f, 9000.f),
      .color = MakeVec3(.07f, .06f, .05f),
      .lighting = 1.f,
    });
  }

  for (int32_t i = 0; i < 14; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = Vec3_Add(origin, MakeVec3(RandomRangef(-8.f, 8.f), RandomRangef(-8.f, 8.f), RandomRangef(.5f, 3.f))),
      .velocity = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), RandomRangef(3.f, 9.f)),
      .lifetime = RandomRangef(900.f, 1800.f),
      .size = RandomRangef(4.f, 8.f),
      .sizeVelocity = -2.f,
      .color = ColorHSV(RandomRangef(20.f, 45.f), 1.f, 1.f).vec3,
    });
  }
}

/**
 * @brief Parses the effects of aircraft and their weapons.
 */
static bool Cg_ParseServerCommand_Aces(int32_t cmd) {

  if (cmd != SV_CMD_AIRCRAFT_EFFECT) {
    return previous.ParseServerCommand(cmd);
  }

  const GameAircraftEffect effect = cgi.ReadByte();
  switch (effect) {
    case AE_GUNFIRE: {
      const int32_t entity = cgi.ReadShort();
      const int32_t gun = cgi.ReadByte();
      const int32_t bullet = cgi.ReadShort();
      const Vec3 velocity = cgi.ReadPosition();
      if (entity < 0 || entity >= MAX_ENTITIES) {
        Cg_Warn("Bad entity %d\n", entity);
        return true;
      }
      const ClientEntity *ent = &cgi.client->entities[entity];
      const int32_t index = Cg_AircraftIndex(ent);
      if (index < 0) {
        Cg_Warn("Gunfire from %d, which is no aircraft\n", entity);
        return true;
      }
      const PMoveAircraft *a = Pm_Aircraft(index);

      // a gun past the fixed guns is a gunner's, at one of the aircraft's mounts
      if (gun >= MAX_AIRCRAFT_GUNS) {
        const int32_t mount = gun - MAX_AIRCRAFT_GUNS;
        if (mount >= a->numMounts) {
          Cg_Warn("Bad mount %d for %s\n", mount, a->name);
          return true;
        }
        Cg_Gunfire(ent, a->mounts[mount].gun, bullet, velocity);
        break;
      }

      if (gun >= a->numGuns) {
        Cg_Warn("Bad gun %d for %s\n", gun, a->name);
        return true;
      }
      Cg_Gunfire(ent, a->guns[gun], bullet, velocity);
      break;
    }
    case AE_HIT: {
      const int32_t bullet = cgi.ReadShort();
      const Vec3 point = cgi.ReadPosition();
      const Vec3 normal = cgi.ReadDir();
      Cg_Hit(point, normal);
      Cg_BulletStruck(bullet, point);
      break;
    }
    case AE_IMPACT: {
      const int32_t bullet = cgi.ReadShort();
      const Vec3 point = cgi.ReadPosition();
      const Vec3 normal = cgi.ReadDir();
      if (cgi.ReadByte()) {
        Cg_BulletImpact(point, normal);
      }
      Cg_BulletStruck(bullet, point);
      break;
    }
    case AE_SPLASH:
      Cg_BulletSplash(cgi.ReadPosition());
      break;
    case AE_BURST:
      Cg_Burst(cgi.ReadPosition());
      break;
    case AE_BALLOON_CRASH:
      Cg_BalloonCrash(cgi.ReadPosition());
      break;
    case AE_CRASH: {
      const Vec3 origin = cgi.ReadPosition();
      const int32_t entity = cgi.ReadShort();
      Cg_Crash(origin);
      if (entity >= 0 && entity < MAX_ENTITIES) {
        Cg_ScatterAircraft(&cgi.client->entities[entity], origin);
      }
      break;
    }
    default:
      Cg_Error("Bad aircraft effect %d\n", effect);
  }

  return true;
}

/**
 * @brief Plays one of an engine's loops this frame, at the engine, pitched by its speed.
 */
static void Cg_EngineLoop(const ClientEntity *ent, const Vec3 engine, SoundSample *sample, const CGameEngineLoop *loop, float rpm, float gain) {

  if (!sample || gain < .01f) {
    return;
  }

  const float pitch = Maxf(Clampf(loop->offset + loop->factor * rpm, loop->min, loop->max), .05f);

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .origin = engine,
    .entity = ent,
    .flags = S_PLAY_LOOP | S_PLAY_FRAME,
    .pitch = (int32_t) lroundf(log2f(pitch) * TONES_PER_OCTAVE),
    .gain = gain,
  });
}

/**
 * @brief Plays one of a rotary engine's loops this frame, at the engine, pitched by its speed
 * against the speed it was recorded at.
 */
static void Cg_EngineLayer(const ClientEntity *ent, const Vec3 engine, SoundSample *sample, const CGameEngineLayer *layer, float rpm, float gain) {

  if (!sample || gain < .01f) {
    return;
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .origin = engine,
    .entity = ent,
    .flags = S_PLAY_LOOP | S_PLAY_FRAME,
    .pitch = (int32_t) lroundf(log2f(Clampf(rpm / layer->rpm, .05f, 2.f)) * TONES_PER_OCTAVE),
    .gain = gain,
  });
}

/**
 * @brief Sounds a rotary engine, at its speed: its loops recorded about its speed, as loud as the
 * power it makes, giving way to the sound of it windmilling as its ignition is cut, by the blip switch
 * or the magnetos, and back as it catches. The speed is the game's, which turns the engine against its
 * inertia, so that a blip's sound falls as the engine slows. One that catches from rest coughs.
 */
static void Cg_RotarySound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm, float power, bool firing) {

  const CGameRotaryEngine *rotary = engines[index].sound->rotary;
  const float rated = Pm_Aircraft(index)->rpm;
  const uint32_t now = cgi.client->unclampedTime;

  CGameEngineState *state = &engineStates[ent->current.number];
  if (now - state->heard > CG_ENGINE_HEARD) {
    state->firing = firing;
  } else if (firing && state->firing == 0.f && rpm < CG_ENGINE_START_RPM * rated && engines[index].start) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = engines[index].start,
      .origin = engine,
      .entity = ent,
      .gain = .4f + .6f * Minf(power, 1.f),
    });
  }
  state->heard = now;

  const float step = cgi.client->worldMsec / 1000.f / CG_ENGINE_CATCH;
  state->firing = firing ? Minf(1.f, state->firing + step) : Maxf(0.f, state->firing - step);

  const float turning = Clampf01(rpm / rated);
  Cg_EngineLayer(ent, engine, engines[index].windmill, &windmill, rpm, CG_ENGINE_WINDMILL_GAIN * turning * (1.f - state->firing));

  if (state->firing <= 0.f) {
    return;
  }

  // the loops recorded either side of the engine's speed give way to each other at equal power; they
  // come in as an engine that has caught from rest speeds up, after its first coughs
  const float gain = (.4f + .6f * Minf(power, 1.f)) * state->firing * Clampf01(rpm / (2.f * CG_ENGINE_START_RPM * rated));
  const CGameEngineLayer *layers = rotary->layers;

  int32_t below = 0;
  while (below < CG_ENGINE_LAYERS - 1 && rpm >= layers[below + 1].rpm) {
    below++;
  }

  if (below == CG_ENGINE_LAYERS - 1 || rpm <= layers[0].rpm) {
    Cg_EngineLayer(ent, engine, engines[index].layers[below], &layers[below], rpm, gain);
    return;
  }

  const float mix = (rpm - layers[below].rpm) / (layers[below + 1].rpm - layers[below].rpm);
  Cg_EngineLayer(ent, engine, engines[index].layers[below], &layers[below], rpm, gain * cosf(mix * .5f * (float) M_PI));
  Cg_EngineLayer(ent, engine, engines[index].layers[below + 1], &layers[below + 1], rpm, gain * sinf(mix * .5f * (float) M_PI));
}

/**
 * @brief Sounds an aircraft's engine, at its speed, and as loud as the power it makes: its idle
 * loop giving way to its running loop as it speeds up. A stopped engine is silent. A rotary is
 * Cg_RotarySound's.
 */
static void Cg_EngineSound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm, float power, bool firing) {

  const CGameEngineSound *sound = engines[index].sound;
  if (sound && sound->rotary) {
    Cg_RotarySound(ent, index, engine, rpm, power, firing);
    return;
  }

  // an engine that does not fire, its ignition cut or its engine out, is not heard, though the air
  // windmills its propeller
  if (!sound || power <= 0.f || !firing) {
    return;
  }

  const float gain = .4f + .6f * Minf(power, 1.f);

  float running = 1.f;
  if (engines[index].idle) {
    running = Clampf((rpm - sound->crossing + 200.f) / 400.f, 0.f, 1.f);
    Cg_EngineLoop(ent, engine, engines[index].idle, &sound->idle, rpm, gain * (1.f - running));
  }

  Cg_EngineLoop(ent, engine, engines[index].running, &sound->running, rpm, gain * running);
}

/**
 * @brief Presents a signal flare: a light, burning, that trails white smoke, in its pilot's own color,
 * or red. Not their team's: a side has no color in aces.
 */
static void Cg_AddFlare(ClientEntity *ent) {

  float hue = ent->current.client < MAX_CLIENTS ? cgameState.clients[ent->current.client].hue : -1.f;
  const Vec3 color = Cg_EffectColor(&hue, CG_FLARE_HUE);

  cgi.AddLight(cgi.view, &(const RenderLight) {
    .origin = ent->origin,
    .radius = CG_FLARE_RADIUS,
    .color = color,
    .intensity = 1.5f,
  });

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.flame,
    .origin = ent->origin,
    .lifetime = 60,
    .size = RandomRangef(.8f, 1.2f),
    .color = color,
  });

  if (ent->timestamp > cgi.client->unclampedTime) {
    return;
  }

  ent->timestamp = cgi.client->unclampedTime + CG_FLARE_TRAIL_INTERVAL;

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = ent->origin,
    .velocity = Vec3_RandomRange(-.3f, .3f),
    .lifetime = 4000 + Randomf() * 1000,
    .size = .5f,
    .sizeVelocity = 1.f,
    .color = MakeVec3(.9f, .9f, .9f),
  });
}

/**
 * @brief Presents a falling bomb, nose down along its fall.
 */
static void Cg_AddBomb(ClientEntity *ent) {

  if (!bombModel) {
    return;
  }

  const Vec3 velocity = Vec3_Subtract(ent->current.origin, ent->prev.origin);

  cgi.AddEntity(cgi.view, &(const RenderEntity) {
    .id = ent,
    .model = bombModel,
    .origin = ent->origin,
    .angles = Vec3_Equal(velocity, Vec3_Zero()) ? ent->angles : Vec3_Euler(Vec3_Normalize(velocity)),
    .scale = bombScale,
    .lerp = 1.f,
    .color = Vec4_One(),
  });
}

/**
 * @return True if the part is shed by the lost surfaces: its control is lost, or that of a part it is
 * nested in, and it is not fixed, as a warping wing is.
 */
static bool Cg_PartShed(const CGameParts *parts, int32_t i, int32_t lost) {

  static const int32_t drivers[CG_NUM_DEFLECTIONS] = {
    [CG_DEFLECTION_ELEVATOR] = PM_LOST_ELEVATOR,
    [CG_DEFLECTION_AILERON] = PM_LOST_AILERONS,
    [CG_DEFLECTION_RUDDER] = PM_LOST_RUDDER,
  };

  for (; i >= 0; i = parts->parts[i].parent) {
    const CGamePart *part = &parts->parts[i];
    if (!part->fixed && !part->wheels && !part->structure && (lost & drivers[part->driver])) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Turns an aircraft's wheels by the distance it has rolled along its heading since it was last
 * drawn, over the ground divided by their radius, and so backward as it rolls backward. In the air
 * they coast, spinning down from the speed they left the ground at over CG_WHEEL_COAST seconds, as
 * their bearings and the wind slow them. The distance is of the aircraft as it is drawn: our own is
 * smooth with prediction, and another's with the lerp, as no tick of 25 ms is. A move faster than
 * CG_DUST_SPEED_MAX is a respawn, not a roll.
 * @return The turn, in degrees, of each part that is the aircraft's wheels, or `NULL` if it has none.
 */
static const float *Cg_RollWheels(const ClientEntity *ent, const PMoveAircraft *a, const CGameParts *parts, const RenderEntity *aircraft) {

  int32_t numWheels = 0;
  for (int32_t i = 0; i < parts->numParts; i++) {
    numWheels += parts->parts[i].wheels;
  }

  if (!numWheels) {
    return NULL;
  }

  const int32_t frameNum = cgi.client->frame.frameNum;
  const float seconds = cgi.client->worldMsec / 1000.f;

  CGameWheelRoll *roll = &wheelRolls[ent->current.number];

  const Vec3 moved = Vec3_Subtract(aircraft->origin, roll->origin);
  const bool fresh = frameNum - roll->frameNum > 2;

  roll->frameNum = frameNum;
  roll->origin = aircraft->origin;

  if (fresh || Vec3_Length(moved) > CG_DUST_SPEED_MAX * Maxf(seconds, QUETOO_TICK_SECONDS)) {
    roll->speed = 0.f;
    return roll->degrees;
  }

  if (seconds <= 0.f) {
    return roll->degrees;
  }

  Vec3 forward;
  Vec3_Vectors(aircraft->angles, &forward, NULL, NULL);

  float distance = Vec3_Dot(moved, forward);

  // standing still, they stand; on the ground, they roll as it rolls; in the air, they coast down
  Vec3 ground;
  if (distance == 0.f) {
    roll->speed = 0.f;
  } else if (Cg_WheelsGround(ent, a, &ground)) {
    roll->speed = distance / seconds;
  } else {
    roll->speed *= expf(-seconds / CG_WHEEL_COAST);
    if (fabsf(roll->speed) < CG_WHEEL_STOP) {
      roll->speed = 0.f;
    }
    distance = roll->speed * seconds;
  }

  if (distance != 0.f) {
    for (int32_t i = 0; i < parts->numParts; i++) {
      if (parts->parts[i].wheels) {
        roll->degrees[i] = fmodf(roll->degrees[i] + Cg_WheelDegrees(&parts->parts[i], distance), 360.f);
      }
    }
  }

  return roll->degrees;
}

/**
 * @brief Draws an aircraft's control surfaces, each as an entity of its own, turned about its hinge
 * by the deflection its pilot flies. Our own aircraft's are those we flew in our last predicted move,
 * which no network delay or loss has touched; another's are in its entity's data, which arrives
 * 25 ms apart, and are mixed by the frame's lerp. Either way a surface moves toward what is flown
 * and does not jump to it, as a pilot's stick does not. Its wheels are drawn the same way, turned by
 * the distance it rolls.
 * @param aircraft The aircraft's entity, as it is drawn, whose pose and effects the parts take.
 * @param livery The aircraft's livery, which each part wears as the airframe does, or `NULL`.
 */
static void Cg_AddSurfaces(const ClientEntity *ent, int32_t index, const RenderEntity *aircraft, const CGameModelSkin *livery) {

  const CGameParts *parts = &aircraftParts[index];
  if (!parts->numParts) {
    return;
  }

  const float *rolls = Cg_RollWheels(ent, Pm_Aircraft(index), parts, aircraft);

  PMoveControls previousControls, currentControls;
  float rpm;
  int32_t previousLost, lost;
  Pm_UnpackAircraftData(ent->prev.data, &previousControls, &rpm, &previousLost);
  Pm_UnpackAircraftData(ent->current.data, &currentControls, &rpm, &lost);

  PMoveControls flown;
  if (ent == cgi.client->entity && Cg_IsFlying() && Cg_UsePrediction()) {
    flown = module.flown;
  } else {
    const float lerp = cgi.client->lerp;
    flown.elevator = Mixf(previousControls.elevator, currentControls.elevator, lerp);
    flown.aileron = Mixf(previousControls.aileron, currentControls.aileron, lerp);
    flown.rudder = Mixf(previousControls.rudder, currentControls.rudder, lerp);
  }

  // a lost control turns nothing: a fixed part it turned goes slack
  flown.elevator = (lost & PM_LOST_ELEVATOR) ? 0.f : flown.elevator;
  flown.aileron = (lost & PM_LOST_AILERONS) ? 0.f : flown.aileron;
  flown.rudder = (lost & PM_LOST_RUDDER) ? 0.f : flown.rudder;

  const float target[CG_NUM_DEFLECTIONS] = {
    [CG_DEFLECTION_ELEVATOR] = flown.elevator,
    [CG_DEFLECTION_AILERON] = flown.aileron,
    [CG_DEFLECTION_RUDDER] = flown.rudder,
  };

  // an entity not drawn last frame, or new to this client, starts where it is flown, and with the
  // surfaces it has lost already gone; one that loses a surface as it is drawn is seen to shed it
  float *drawn = surfaces[ent->current.number].deflections;
  const int32_t frameNum = cgi.client->frame.frameNum;
  const bool fresh = frameNum - surfaces[ent->current.number].frameNum > 2;

  const int32_t shed = fresh ? 0 : lost & ~surfaces[ent->current.number].lost;
  surfaces[ent->current.number].lost = lost;

  // a crash scatters a wreck's wings and tail once, where it lies; another entity's are not
  if (surfaces[ent->current.number].scattered &&
      (!(ent->current.effects & EF_CORPSE) || Vec3_Distance(ent->current.origin, surfaces[ent->current.number].scatterOrigin) > 5.f)) {
    surfaces[ent->current.number].scattered = 0;
  }
  const int32_t apart = lost | surfaces[ent->current.number].scattered;

  if (fresh) {
    memcpy(drawn, target, sizeof(target));
  } else {
    const float seconds = cgi.client->worldMsec / 1000.f;
    for (int32_t i = 0; i < CG_NUM_DEFLECTIONS; i++) {
      drawn[i] = Cg_SmoothDeflection(drawn[i], target[i], seconds);
    }
  }
  surfaces[ent->current.number].frameNum = frameNum;

  const Vec3 velocity = Vec3_Scale(Vec3_Subtract(ent->current.origin, ent->prev.origin), 1.f / QUETOO_TICK_SECONDS);

  // a structure that has just separated, with the surfaces and wheels nested in it, falls as a piece
  for (int32_t i = 0; i < parts->numParts; i++) {
    const int32_t bit = Cg_StructureBit(parts->parts[i].structure);
    if (bit && (shed & bit) && partModels[index][i]) {
      const CGamePart *structure = &parts->parts[i];

      // thrown clear of the aircraft: a wing out to its side and up, the tail back
      const Vec3 kick = structure->structure == CG_BREAK_TAIL
          ? MakeVec3(-RandomRangef(2.f, 5.f), RandomRangef(-2.f, 2.f), RandomRangef(0.f, 2.f))
          : MakeVec3(RandomRangef(-1.f, 1.f), (structure->structure == CG_BREAK_LEFT ? 1.f : -1.f) * RandomRangef(3.f, 7.f), RandomRangef(1.f, 4.f));

      Cg_SeparatePiece(parts, partModels[index], i, aircraft, livery, drawn, rolls, velocity, kick);
    }
  }

  for (int32_t i = 0; i < parts->numParts; i++) {
    if (!partModels[index][i]) {
      continue;
    }

    // a structure that has separated, or has been scattered, takes what is nested in it
    const int32_t owner = Cg_PartOwner(parts, i);
    if (owner >= 0 && (apart & Cg_StructureBit(parts->parts[owner].structure))) {
      continue;
    }

    const bool gone = Cg_PartShed(parts, i, lost);
    if (gone && !Cg_PartShed(parts, i, shed)) {
      continue;
    }

    RenderEntity part = *aircraft;
    part.model = partModels[index][i];
    Cg_ApplyModelSkin(livery, &part);
    Cg_PartPose(parts, i, drawn, rolls, aircraft->origin, aircraft->angles, &part.origin, &part.angles);

    if (gone) {
      Cg_ShedPart(&part, velocity);
    } else {
      cgi.AddEntity(cgi.view, &part);
    }
  }
}

/**
 * @brief The kite balloons' models, and the observer's parachute, which the game gives its entities
 * as it would any model, and which are told apart by it.
 */
static const RenderModel *balloonModel, *chuteModel;

/**
 * @brief The balloons' liveries, by the side the game tells by a balloon's animation: the Entente's
 * roundel at 1 and the Central Powers' cross at 2, both skins of the envelope. Side 0, which is neither's,
 * has none, and is the envelope as it is modelled.
 */
static CGameModelSkin balloonSkins[3];

/**
 * @brief The balloon's burning, from the top of its envelope, which the game tells it by its entity's
 * fire, and how much of it has burnt, by its animation: flames, black smoke that streams off, and the
 * light of it. A burning wreck on the ground burns the same, from a point, and less as it burns out.
 */
#define CG_BALLOON_FIRE_INTERVAL 40
#define CG_BALLOON_LENGTH 28.f

static void Cg_BalloonFire(ClientEntity *ent, float burn, bool wreck) {

  if (!Cg_TrailDue(&ent->timestamp, CG_BALLOON_FIRE_INTERVAL)) {
    return;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(ent->angles, &forward, &right, &up);

  // a wreck's fire, in its game's word, dies down to nothing, and what burns is less
  const float strength = wreck ? burn : .4f + .6f * burn;

  Cg_AddLight(&(const CGameLight) {
    .origin = Vec3_Fmaf(ent->origin, wreck ? 3.f : 5.f, Vec3_Up()),
    .radius = (wreck ? 40.f : 70.f) * (.4f + .6f * strength),
    .color = MakeVec3(1.f, .55f, .25f),
    .intensity = 2.f,
    .decay = 120,
  });

  const int32_t flames = 1 + (int32_t) (strength * 5.f);

  for (int32_t i = 0; i < flames; i++) {
    Vec3 point;

    if (wreck) {
      point = Vec3_Add(ent->origin, MakeVec3(RandomRangef(-7.f, 7.f), RandomRangef(-7.f, 7.f), RandomRangef(.5f, 2.f)));
    } else {
      // along the top of the envelope, where it burns first, and spreading with the fire
      const float reach = .3f + .7f * burn;
      point = Vec3_Fmaf(ent->origin, RandomRangef(-1.f, 1.f) * CG_BALLOON_LENGTH * .45f * reach, forward);
      point = Vec3_Fmaf(point, RandomRangef(-2.5f, 2.5f), right);
      point = Vec3_Fmaf(point, RandomRangef(2.5f, 4.8f), up);
    }

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = point,
      .velocity = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), RandomRangef(3.f, 8.f)),
      .lifetime = 500 + Randomf() * 500,
      .size = RandomRangef(3.f, 6.5f) * (wreck ? .7f : 1.f),
      .sizeVelocity = -2.f,
      .rotation = RandomRadian(),
      .color = ColorHSV(RandomRangef(15.f, 45.f), 1.f, 1.f).vec3,
    });
  }

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(ent->origin, MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), wreck ? 2.f : 5.f)),
    .velocity = MakeVec3(RandomRangef(-1.5f, 1.5f), RandomRangef(-1.5f, 1.5f), RandomRangef(6.f, 12.f)),
    .size = RandomRangef(5.f, 8.f),
    .sizeVelocity = 3.f,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .lifetime = 4000 + Randomf() * 3000,
    .color = MakeVec3(.07f, .06f, .05f),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @brief Presents a balloon, the observer's parachute, or a balloon's wreck that burns where it fell,
 * which are the entities that are no aircraft and no client: a balloon is drawn as its model, charred as
 * it burns, with its tether to the winch, which is where its entity's termination is, until it burns
 * through; and its fire.
 * @return True if the entity is one of them, and is drawn.
 */
static bool Cg_AddBalloon(ClientEntity *ent) {

  const EntityState *s = &ent->current;
  const RenderModel *model = s->model1 ? cgi.client->models[s->model1] : NULL;

  const bool burning = s->effects & EF_ENGINE_FIRE;

  // a wreck is a fire on the ground, which has no model
  if (!model) {
    if (!burning) {
      return false;
    }
    Cg_BalloonFire(ent, s->animation1 / 255.f, true);
    return true;
  }

  if (model == chuteModel) {
    cgi.AddEntity(cgi.view, &(const RenderEntity) {
      .id = ent,
      .model = model,
      .origin = ent->origin,
      .angles = ent->angles,
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
    });
    return true;
  }

  if (model != balloonModel) {
    return false;
  }

  // the fabric chars from buff to black as the fire spreads
  const float burn = s->animation1 / 255.f;
  const float char_ = 1.f - .88f * Smoothf(burn, 0.f, 1.f);

  RenderEntity e = {
    .id = ent,
    .model = model,
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = MakeVec4(char_, char_, char_, 1.f),
  };

  Cg_ApplyModelSkin(s->animation2 < lengthof(balloonSkins) ? &balloonSkins[s->animation2] : NULL, &e);

  cgi.AddEntity(cgi.view, &e);

  if (!Vec3_Equal(ent->termination, Vec3_Zero())) {
    cgi.AddBeam(cgi.view, &(const RenderBeam) {
      .start = Pm_BalloonTether(ent->origin, ent->angles),
      .end = ent->termination,
      .color = MakeVec3(.34f, .22f, .1f),
      .image = cgameMedia.beams.hook,
      .size = .5f,
      .flags = SPRITE_BEAM_REPEAT,
      .lighting = .6f,
    });
  }

  if (burning) {
    Cg_BalloonFire(ent, burn, false);
  }

  return true;
}

/**
 * @brief Presents a player as the aircraft they fly, at the angles it flies at, with its propeller
 * spinning. Our own is where the camera was placed from, so that the two never part, and is drawn
 * around the cockpit as well as from behind.
 */
static void Cg_AddEntity_Aces(ClientEntity *ent) {

  if (ent->current.effects & EF_FLARE) {
    Cg_AddFlare(ent);
    return;
  }

  if (ent->current.effects & EF_BOMB) {
    Cg_AddBomb(ent);
    return;
  }

  if (!(ent->current.effects & EF_CLIENT)) {
    if (!Cg_AddBalloon(ent)) {
      previous.AddEntity(ent);
    }
    return;
  }

  // a client in the world, or their wreck, is an aircraft; a spectator, whose own entity is sent to
  // them all the same, or the dead, who watch their wreck, are not drawn at all
  if (ent->current.model1 != MODEL_CLIENT) {
    return;
  }

  const int32_t index = Cg_AircraftIndex(ent);
  if (index < 0 || !aircraftModels[index]) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  const CGameModelSkin *livery = Cg_AircraftLivery(ent);

  // the propeller turns at the engine's speed, which its entity carries; the power the engine
  // makes we know only for our own
  PMoveControls controls;
  float rpm, power = 1.f;
  int32_t lost;
  Pm_UnpackAircraftData(ent->current.data, &controls, &rpm, &lost);

  RenderEntity e = {
    .id = ent,
    .model = aircraftModels[index],
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .effects = ent->current.effects,
  };

  if (ent == cgi.client->entity && Cg_IsFlying()) {
    e.origin = module.origin;
    e.angles = module.attitude;

    rpm = cgi.client->frame.ps.stats[STAT_ENGINE_RPM];
    power = cgi.client->frame.ps.stats[STAT_ENGINE_POWER] / 1000.f;

    // from the cockpit, it is all around us
    if (Cg_ViewIsSelf()) {
      e.effects |= EF_SELF;
    }
  }

  Cg_ApplyModelSkin(livery, &e);

  cgi.AddEntity(cgi.view, &e);

  // its pilot sits in it, seen from anywhere but his own eyes, and the rest of its crew, whom he
  // sees from the cockpit too; none in a livery
  if (pilotModels[index] && !(e.effects & EF_SELF)) {
    RenderEntity crew = e;
    crew.model = pilotModels[index];
    Cg_ApplyModelSkin(NULL, &crew);
    cgi.AddEntity(cgi.view, &crew);
  }

  if (crewModels[index]) {
    RenderEntity crew = e;
    crew.model = crewModels[index];
    Cg_ApplyModelSkin(NULL, &crew);
    cgi.AddEntity(cgi.view, &crew);
  }

  Cg_AddSurfaces(ent, index, &e, livery);

  Vec3 forward, right, up;
  Vec3_Vectors(e.angles, &forward, &right, &up);

  // from the cockpit, our own steam would only fog the view, and our exhaust begins behind us; the
  // damage smoke is left
  const bool own = e.effects & EF_SELF;
  const float distance = Vec3_Distance(e.origin, cgi.view->origin);
  const bool flying = ent == cgi.client->entity && Cg_IsFlying();

  // the game's word that the engine fires, which is the only one for another aircraft's, and which
  // our own pilot's blip switch and magnetos do not wait for
  const bool firing = (ent->current.effects & EF_ENGINE_STATE) != EF_ENGINE_OUT && (!flying || Cg_OwnIgnition(a));
  const bool running = firing && rpm > 0.f;

  const bool exhaust = running && distance < CG_EXHAUST_RANGE &&
                       Cg_TrailDue(&exhaustTimes[ent->current.number], Cg_TrailInterval(CG_EXHAUST_INTERVAL, distance));
  const bool steam = !own && (ent->current.effects & EF_ENGINE_STATE) == EF_ENGINE_STEAM && distance < CG_EXHAUST_RANGE &&
                     Cg_TrailDue(&steamTimes[ent->current.number], CG_EXHAUST_INTERVAL_STEAM);
  const bool smoke = (ent->current.effects & (EF_ENGINE_SMOKE | EF_ENGINE_FIRE)) &&
                     Cg_TrailDue(&ent->timestamp, CG_ENGINE_TRAIL_INTERVAL);

  // each engine smokes and burns from its own part, and the first sounds for them all
  bool sounded = false;
  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] != PM_ZONE_ENGINE) {
      continue;
    }

    const Vec3 c = Box3_Center(a->hitBoxes[i]);

    Vec3 engine = Vec3_Fmaf(e.origin, c.x, forward);
    engine = Vec3_Fmaf(engine, -c.y, right);
    engine = Vec3_Fmaf(engine, c.z, up);

    if (smoke || steam) {
      Cg_EngineTrail(ent, engine, smoke, steam);
    }

    if (flying && !sounded) {
      Cg_EngineSputter(a, Vec3_Fmaf(engine, 2.f, forward), forward, distance);
      Cg_EngineKnock(a, Vec3_Fmaf(engine, 2.f, forward), forward, distance);
    }

    if (exhaust) {
      const float behind = Vec3_Dot(Vec3_Subtract(cgi.view->origin, engine), forward) - CG_EXHAUST_BEHIND;
      Cg_EngineExhaust(a, own ? Vec3_Fmaf(engine, behind, forward) : engine, forward, rpm, distance);
    }

    if (!sounded) {
      Cg_EngineSound(ent, index, engine, rpm, power, firing);
      sounded = true;
    }
  }

  // on the ground, it raises dust as it rolls, and as its slipstream blows the turf; ours, seen from
  // the cockpit, rises behind us, as our exhaust does, rather than over the cockpit as we roll on
  if (distance < CG_EXHAUST_RANGE) {
    const Vec3 moved = Vec3_Scale(Vec3_Subtract(ent->current.origin, ent->prev.origin), 1.f / QUETOO_TICK_SECONDS);
    const float speed = hypotf(moved.x, moved.y);

    const float roll = speed < CG_DUST_SPEED_MAX ? Clampf01(speed / CG_DUST_SPEED) : 0.f;
    const float wash = running ? CG_DUST_WASH * powf(Clampf01(rpm / a->rpmMax), 3.f) : 0.f;

    if (Maxf(roll, wash) > CG_DUST_MIN && Cg_TrailDue(&dustTimes[ent->current.number], Cg_TrailInterval(CG_DUST_INTERVAL, distance))) {
      Vec3 ground;
      if (Cg_WheelsGround(ent, a, &ground)) {
        const Vec3 heading = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));

        if (own) {
          ground = Vec3_Fmaf(ground, Minf(0.f, Vec3_Dot(Vec3_Subtract(cgi.view->origin, ground), heading) - CG_EXHAUST_BEHIND), heading);
        }

        Cg_GroundDust(ground, heading, roll, wash);
      }
    }
  }

  // the propellers turn no faster than they can be drawn without strobing, and trail their speed
  const float speed = rpm * 6.f * cgi.client->worldMsec / 1000.f;
  const float trail = Minf(speed, CG_PROPELLER_TRAIL);
  const float blur = CG_PROPELLER_BLUR * Smoothf(speed, CG_PROPELLER_STEP, 2.f * CG_PROPELLER_TRAIL);

  float *phase = &propellerAngles[ent->current.number];
  *phase = fmodf(*phase + Minf(speed, CG_PROPELLER_STEP), 360.f);

  const Vec3 origin = e.origin, angles = e.angles;
  const int32_t effects = e.effects;

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *propeller = &a->propellers[i];

    if (!propellerModels[index][i]) {
      continue;
    }

    // an engine out on a wing that has gone goes with it
    if ((propeller->hub.y > CG_WING_ENGINE && (lost & PM_LOST_WING_LEFT)) || (propeller->hub.y < -CG_WING_ENGINE && (lost & PM_LOST_WING_RIGHT))) {
      continue;
    }

    e.model = propellerModels[index][i];
    Cg_ApplyModelSkin(livery, &e);
    e.origin = Vec3_Fmaf(origin, propeller->hub.x, forward);
    e.origin = Vec3_Fmaf(e.origin, -propeller->hub.y, right);
    e.origin = Vec3_Fmaf(e.origin, propeller->hub.z, up);

    // the blades, and then fainter blades behind them, when they turn fast enough to trail any. Only
    // our own propeller trails: it is the one seen close, from the cockpit or the chase camera, and the
    // trail is six more entities and draws for each propeller, which other aircraft cannot spare
    const int32_t ghosts = trail < 1.f || ent != cgi.client->entity ? 0 : CG_PROPELLER_GHOSTS;
    for (int32_t j = 0; j <= ghosts; j++) {
      e.angles = angles;
      e.angles.z += propeller->spin * (*phase - trail * j / CG_PROPELLER_GHOSTS);
      e.color.w = (1.f - blur) * (j ? .6f * (1.f - j / (CG_PROPELLER_GHOSTS + 1.f)) : 1.f);
      // only the blades themselves cast a shadow, and only while they turn slowly enough to be seen:
      // a blur's, or a ghost's, would be a solid blade sweeping the ground and the wings. The hub,
      // below, is always seen, and always casts its own
      const bool shadow = j == 0 && rpm < CG_PROPELLER_SHADOW_RPM;
      e.effects = effects | (e.color.w < 1.f ? EF_BLEND : 0) | (shadow ? 0 : EF_NO_SHADOW);

      cgi.AddEntity(cgi.view, &e);
    }

    if (propellerHubModels[index][i]) {
      e.model = propellerHubModels[index][i];
      Cg_ApplyModelSkin(livery, &e);
      e.angles = angles;
      e.angles.z += propeller->spin * *phase;
      e.color.w = 1.f;
      e.effects = effects;

      cgi.AddEntity(cgi.view, &e);
    }
  }
}

/**
 * @brief Whether each aircraft's media is loaded for this level.
 */
static bool aircraftLoaded[CG_MAX_AIRCRAFT];

/**
 * @brief Loads the aircraft's media, unless it is loaded: its model, its pilot, its control surfaces,
 * its propellers and its engine's sounds. An aircraft is loaded as an entity that is it may first be
 * seen, as a client's or a corpse's info names it, rather than every one as the level loads.
 */
static void Cg_LoadAircraft(int32_t i) {

  if (i < 0 || i >= Pm_NumAircraft() || aircraftLoaded[i]) {
    return;
  }

  aircraftLoaded[i] = true;

  const char *name = Pm_Aircraft(i)->name;
  const char *directory = Pm_AircraftModel(Pm_Aircraft(i));

  aircraftModels[i] = cgi.LoadModel(va("models/aircraft/%s/%s.obj", directory, directory));
  if (!aircraftModels[i]) {
    Cg_Warn("Failed to load aircraft %s\n", name);
  } else if (Vec3_Equal(aircraftModels[i]->mesh->eye, Vec3_Zero())) {
    Cg_Warn("Aircraft %s has no eye in its model.cfg, so its cockpit is its middle\n", name);
  }

  pilotModels[i] = cgi.LoadModel(va("models/aircraft/%s/pilot.obj", directory));
  if (!pilotModels[i]) {
    Cg_Warn("Failed to load %s's pilot\n", name);
  }

  // the rest of its crew, an aircraft of more than one seat's, which is not one alone
  const char *crew = va("models/aircraft/%s/crew.obj", directory);
  crewModels[i] = cgi.LoadFile(crew, NULL) == -1 ? NULL : cgi.LoadModel(crew);

  // its control surfaces, which are drawn apart from it, if its data has them
  memset(&aircraftParts[i], 0, sizeof(aircraftParts[i]));
  memset(partModels[i], 0, sizeof(partModels[i]));

  void *cfg;
  if (cgi.LoadFile(va("models/aircraft/%s/parts.cfg", directory), &cfg) != -1) {
    char error[MAX_STRING_CHARS];
    if (Cg_ParseParts(cfg, &aircraftParts[i], error, sizeof(error))) {
      for (int32_t j = 0; j < aircraftParts[i].numParts; j++) {
        const CGamePart *part = &aircraftParts[i].parts[j];
        if (*part->model) {
          partModels[i][j] = cgi.LoadModel(va("models/aircraft/%s/%s", directory, part->model));
          if (!partModels[i][j]) {
            Cg_Warn("Failed to load %s's %s\n", name, part->model);
          }
        }
      }
    } else {
      Cg_Warn("Invalid parts.cfg for %s: %s\n", name, error);
      memset(&aircraftParts[i], 0, sizeof(aircraftParts[i]));
    }
    cgi.FreeFile(cfg);
  }

  for (int32_t j = 0; j < Pm_Aircraft(i)->numPropellers; j++) {
    const char *model = Pm_Aircraft(i)->propellers[j].model;
    propellerModels[i][j] = cgi.LoadModel(va("models/aircraft/%s/%s.obj", directory, model));
    if (!propellerModels[i][j]) {
      Cg_Warn("Failed to load %s's %s\n", name, model);
    }

    // a propeller with nothing but blades has no hub
    const char *hub = va("models/aircraft/%s/%s-hub.obj", directory, model);
    propellerHubModels[i][j] = cgi.LoadFile(hub, NULL) == -1 ? NULL : cgi.LoadModel(hub);
  }

  for (size_t j = 0; j < lengthof(engineSounds); j++) {
    const CGameEngineSound *sound = &engineSounds[j];
    if (Str_Compare(sound->aircraft, name)) {
      continue;
    }

    engines[i].sound = sound;
    if (sound->rotary) {
      for (int32_t k = 0; k < CG_ENGINE_LAYERS; k++) {
        engines[i].layers[k] = cgi.LoadSample(sound->rotary->layers[k].sample, ASSET_CONTEXT_SOUNDS);
      }
      engines[i].windmill = cgi.LoadSample(windmill.sample, ASSET_CONTEXT_SOUNDS);
      engines[i].start = cgi.LoadSample(CG_ENGINE_START, ASSET_CONTEXT_SOUNDS);
      continue;
    }

    engines[i].running = cgi.LoadSample(sound->running.sample, ASSET_CONTEXT_SOUNDS);
    if (sound->idle.sample) {
      engines[i].idle = cgi.LoadSample(sound->idle.sample, ASSET_CONTEXT_SOUNDS);
    }
  }
}

/**
 * @brief Loads the aircraft's media, if it is not loaded, for the respawn menu's preview of it.
 * @return The aircraft's model, or `NULL` if it has none.
 */
const RenderModel *Cg_LoadAircraftModel(int32_t index) {

  if (index < 0 || index >= Pm_NumAircraft()) {
    return NULL;
  }

  Cg_LoadAircraft(index);

  return aircraftModels[index];
}

/**
 * @see AircraftModelView.h
 * @remarks The airframe is only its fuselage now that its wings and tail are parts of their own, as
 * its control surfaces and wheels are, so the preview frames all of them. A part keeps the
 * airframe's space; a propeller's is its hub's.
 */
Box3 Cg_AircraftPreviewBounds(int32_t index) {

  if (!Cg_LoadAircraftModel(index)) {
    return Box3_Zero();
  }

  Box3 bounds = aircraftModels[index]->bounds;

  const CGameParts *parts = &aircraftParts[index];
  for (int32_t i = 0; i < parts->numParts; i++) {
    if (partModels[index][i]) {
      bounds = Box3_Union(bounds, partModels[index][i]->bounds);
    }
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  for (int32_t i = 0; i < a->numPropellers; i++) {
    if (propellerModels[index][i]) {
      bounds = Box3_Union(bounds, Box3_Translate(propellerModels[index][i]->bounds, a->propellers[i].hub));
    }
  }

  return bounds;
}

/**
 * @brief Adds an aircraft to a view as it is at rest: its crew, its control surfaces undeflected,
 * and its propellers turned to the angle, which are drawn whole, without the blur of speed. It wears
 * the livery, by its name, or the default if it has no such livery.
 */
void Cg_AddAircraftPreview(RenderView *view, int32_t index, const char *liveryName, const Vec3 origin, const Vec3 angles, float propeller) {

  if (!Cg_LoadAircraftModel(index)) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  const CGameModelSkin *livery = Cg_LoadLivery(index, liveryName);

  RenderEntity e = {
    .model = aircraftModels[index],
    .origin = origin,
    .angles = angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
  };

  Cg_ApplyModelSkin(livery, &e);

  cgi.AddEntity(view, &e);

  const RenderModel *crews[] = { pilotModels[index], crewModels[index] };
  for (size_t i = 0; i < lengthof(crews); i++) {
    if (crews[i]) {
      RenderEntity crew = e;
      crew.model = crews[i];
      Cg_ApplyModelSkin(NULL, &crew);
      cgi.AddEntity(view, &crew);
    }
  }

  const CGameParts *parts = &aircraftParts[index];
  const float deflections[CG_NUM_DEFLECTIONS] = { 0.f };

  for (int32_t i = 0; i < parts->numParts; i++) {
    if (!partModels[index][i]) {
      continue;
    }

    RenderEntity part = e;
    part.model = partModels[index][i];
    Cg_ApplyModelSkin(livery, &part);
    Cg_PartPose(parts, i, deflections, NULL, origin, angles, &part.origin, &part.angles);

    cgi.AddEntity(view, &part);
  }

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *blades = &a->propellers[i];

    RenderEntity p = e;
    p.origin = Vec3_Fmaf(origin, blades->hub.x, forward);
    p.origin = Vec3_Fmaf(p.origin, -blades->hub.y, right);
    p.origin = Vec3_Fmaf(p.origin, blades->hub.z, up);
    p.angles.z += blades->spin * propeller;

    if (propellerModels[index][i]) {
      p.model = propellerModels[index][i];
      Cg_ApplyModelSkin(livery, &p);
      cgi.AddEntity(view, &p);
    }

    if (propellerHubModels[index][i]) {
      p.model = propellerHubModels[index][i];
      Cg_ApplyModelSkin(livery, &p);
      cgi.AddEntity(view, &p);
    }
  }
}

/**
 * @brief Loads the aircraft that a client's or a corpse's info names, if it names one, and its
 * livery.
 */
static void Cg_LoadAircraftByInfo(const char *info) {

  if (*info) {
    Cg_LoadAircraft(Cg_InfoAircraft(info));
    Cg_InfoLivery(info);
  }
}

/**
 * @brief Takes the level's wind from `CS_WIND`, so that the prediction flies through the air that the
 * server's moves do. A server with none leaves the air calm.
 */
static void Cg_ParseWind(void) {

  PMoveWind wind = { 0 };
  sscanf(cgi.ConfigString(CS_WIND), "%f %f %f %f", &wind.speed, &wind.angle, &wind.gust, &wind.turbulence);

  Pm_SetWind(&wind);
}

/**
 * @brief Moves each predicted command through the wind as it blows at the client's time.
 */
static void Cg_MoveCommandWillRun_Aces(PMove *pm, const ClientCmd *cmd) {

  Pm_SetWindTime(cgi.client->time);

  previous.MoveCommandWillRun(pm, cmd);
}

/**
 * @brief Loads the aircraft that a client's or a corpse's changed info names, if it is new to the
 * level, and leaves the info itself to the built-in handling.
 */
static bool Cg_ParseConfigString_Aces(int32_t index) {

  if (index == CS_WIND) {
    Cg_ParseWind();
  }

  if ((index >= CS_CLIENTS && index < CS_CLIENTS + MAX_CLIENTS) ||
      (index >= CS_CORPSES && index < CS_CORPSES + MAX_CORPSES)) {
    Cg_LoadAircraftByInfo(cgi.ConfigString(index));
  }

  return previous.ParseConfigString(index);
}

/**
 * @brief Loads the aircraft that the level's clients and wrecks are, the bomb, the balloons and the
 * windsocks.
 */
static void Cg_MediaDidLoad_Aces(void) {

  previous.MediaDidLoad();

  Cg_ParseWind();

  assert(Pm_NumAircraft() <= CG_MAX_AIRCRAFT);

  // the level's media are new: only the aircraft its clients and its wrecks are, are loaded
  memset(aircraftLoaded, 0, sizeof(aircraftLoaded));
  memset(liveries, 0, sizeof(liveries));
  numLiveries = 0;
  memset(aircraftModels, 0, sizeof(aircraftModels));
  memset(pilotModels, 0, sizeof(pilotModels));
  memset(crewModels, 0, sizeof(crewModels));
  memset(propellerModels, 0, sizeof(propellerModels));
  memset(propellerHubModels, 0, sizeof(propellerHubModels));
  memset(aircraftParts, 0, sizeof(aircraftParts));
  memset(partModels, 0, sizeof(partModels));
  memset(engines, 0, sizeof(engines));

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    Cg_LoadAircraftByInfo(cgi.ConfigString(CS_CLIENTS + i));
  }

  for (int32_t i = 0; i < MAX_CORPSES; i++) {
    Cg_LoadAircraftByInfo(cgi.ConfigString(CS_CORPSES + i));
  }

  numBullets = 0;

  // the debris and the pieces shed on the last level hold its models, which are gone
  memset(debris, 0, sizeof(debris));
  memset(pieces, 0, sizeof(pieces));
  nextPiece = 0;

  // the trails' times are the last level's clock, which starts again at 0
  memset(exhaustTimes, 0, sizeof(exhaustTimes));
  memset(steamTimes, 0, sizeof(steamTimes));
  memset(dustTimes, 0, sizeof(dustTimes));

  balloonModel = cgi.LoadModel("models/mapobjects/balloon/balloon.obj");
  chuteModel = cgi.LoadModel("models/mapobjects/balloon/parachute.obj");

  memset(balloonSkins, 0, sizeof(balloonSkins));
  for (int32_t i = 1; i < (int32_t) lengthof(balloonSkins); i++) {
    if (!Cg_LoadModelSkin(va("models/mapobjects/balloon/team%d.skin", i), &balloonSkins[i])) {
      Cg_Warn("Failed to load the balloon's livery for team %d\n", i);
    }
  }

  Pm_SetWindTime(cgi.client->time);
  Cg_LoadWindsocks();

  bombModel = cgi.LoadModel("models/projectiles/bomb/tris.obj");
  if (bombModel) {
    const Vec3 size = Box3_Size(bombModel->bounds);
    bombScale = CG_BOMB_LENGTH / Maxf(Maxf(size.x, size.y), Maxf(size.z, 1.f));
  } else {
    Cg_Warn("Failed to load the bomb\n");
  }
}

/**
 * @brief The camera's place while our pilot is dead, in metres: behind and above the way they
 * headed as they died.
 */
#define CG_WRECK_DISTANCE 30.f
#define CG_WRECK_HEIGHT 10.f

/**
 * @brief Follows our wreck down, from behind and above the way we headed as we died, level, so that
 * it does not turn with the wreck's spin, and watches it crash and burn.
 */
static void Cg_WreckCamera(void) {

  const ClientEntity *wreck = cgi.client->entity;

  if (!module.wrecked) {
    module.wrecked = true;
    const float yaw = Radians(module.attitude.y);
    module.wreckForward = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
  }

  cgi.client->thirdPerson = true;

  Vec3 origin = Vec3_Fmaf(wreck->origin, -CG_WRECK_DISTANCE, module.wreckForward);
  origin.z += CG_WRECK_HEIGHT;

  const CollisionTrace tr = cgi.Trace(wreck->origin, origin, Box3f(1.f, 1.f, 1.f), wreck, CONTENTS_MASK_SOLID);
  cgi.view->origin = tr.end;

  cgi.view->angles = Vec3_Euler(Vec3_Normalize(Vec3_Subtract(wreck->origin, cgi.view->origin)));
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
}

/**
 * @brief Places the camera, from our aircraft's middle and its attitude: in the cockpit, at the
 * pilot's eye that its model names; or chasing it, offset by `cg_thirdPersonX`, `Y` and `Z` in
 * metres along its axes, in any camera mode but first person, or with `cg_thirdPerson`. Dead, it
 * follows our wreck.
 */
static void Cg_UpdateThirdPerson_Aces(const PlayerState *ps) {

  if (ps->pmState.type == PM_DEAD && !ps->stats[STAT_CHASE]) {
    Cg_WreckCamera();
    return;
  }

  module.wrecked = false;

  if (!Cg_IsFlying()) {
    previous.UpdateThirdPerson(ps);
    return;
  }

  // the view's predicted angles are the command's, which carry the controls, not the attitude
  if (Cg_UsePrediction()) {
    cgi.view->angles = module.predicted;
    Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
  }

  module.origin = cgi.view->origin;
  module.attitude = cgi.view->angles;

  // the common camera's own switch chases too, as it does every other client game's player
  if (cgameState.cameraMode == CAMERA_FIRST_PERSON && !cg_thirdPerson->value) {
    cgi.client->thirdPerson = false;

    const RenderModel *model = aircraftModels[Mini(Maxi(ps->stats[STAT_AIRCRAFT], 0), Pm_NumAircraft() - 1)];
    const Vec3 eye = Vec3_Add(model ? model->mesh->eye : Vec3_Zero(), module.seat);

    Vec3 origin = Vec3_Fmaf(module.origin, eye.x, cgi.view->forward);
    origin = Vec3_Fmaf(origin, -eye.y, cgi.view->right);
    cgi.view->origin = Vec3_Fmaf(origin, eye.z, cgi.view->up);

    cgi.view->nearDistance = CG_COCKPIT_NEAR;
    return;
  }

  cgi.client->thirdPerson = true;

  // the common camera's turn about its subject, in degrees, turns the chase about our aircraft
  cgi.view->angles = Vec3_ClampEuler(MakeVec3(module.attitude.x + cg_thirdPersonPitch->value + module.look.x,
                                              module.attitude.y + cg_thirdPersonYaw->value + module.look.y,
                                              module.attitude.z));
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);

  Vec3 origin = Vec3_Fmaf(module.origin, cg_thirdPersonX->value, cgi.view->forward);
  origin = Vec3_Fmaf(origin, cg_thirdPersonY->value, cgi.view->right);
  origin = Vec3_Fmaf(origin, cg_thirdPersonZ->value, cgi.view->up);

  // the camera meets the world, not our own aircraft's reach, nor another's
  const CollisionTrace tr = cgi.Trace(module.origin, origin, Box3f(1.f, 1.f, 1.f), cgi.client->entity, CONTENTS_MASK_SOLID);
  cgi.view->origin = tr.end;
}

/**
 * @brief Keeps our aircraft's predicted attitude, which the movement holds in its view angles,
 * for the camera.
 */
static void Cg_PredictionDidComplete_Aces(const PMove *pm) {

  previous.PredictionDidComplete(pm);

  module.predicted = pm->s.viewAngles;
  module.flown = Pm_FlownControls();
}

/**
 * @brief Turns the cockpit view by the pilot's head, as the mouse has turned it: it yaws about the
 * aircraft's up, then pitches about its turned right, as Cg_ApplyHeadPose turns it by the tracker.
 */
static void Cg_LookAbout(void) {

  if (Vec3_Equal(module.look, Vec3_Zero())) {
    return;
  }

  Vec3 forward = cgi.view->forward, right = cgi.view->right, up = cgi.view->up;

  const float yaw = Radians(module.look.y);
  forward = Vec3_RotateAxis(forward, up, yaw);
  right = Vec3_RotateAxis(right, up, yaw);

  // a positive pitch looks down, as the mouse turned the client's angles, which is a turn the
  // other way about the right vector, as Cg_ApplyHeadPose's is; and as the chase camera's
  const float pitch = -Radians(module.look.x);
  forward = Vec3_RotateAxis(forward, right, pitch);
  up = Vec3_RotateAxis(up, right, pitch);

  cgi.view->forward = forward;
  cgi.view->right = right;
  cgi.view->up = up;
  cgi.view->angles = Vec3_EulerVectors(forward, right, up);
}

/**
 * @brief The head turns and moves within the cockpit, a unit being a metre; the chase camera holds
 * still.
 */
static void Cg_UpdateHeadPose_Aces(const PlayerState *ps) {

  if (!Cg_IsFlying()) {
    previous.UpdateHeadPose(ps);
    return;
  }

  if (!cgi.client->thirdPerson) {
    Cg_LookAbout();
    Cg_ApplyHeadPose(1.f);
  }
}

/**
 * @brief Our own aircraft, predicted, passes through other aircraft, as the game moves it with a clip
 * mask clear of them: they meet only by their parts.
 */
static bool Cg_ClipEntity_Aces(const ClientEntity *mover, const ClientEntity *ent) {

  if (mover && mover == cgi.client->entity && Cg_IsFlying() && (ent->current.effects & EF_CLIENT)) {
    return false;
  }

  return previous.ClipEntity ? previous.ClipEntity(mover, ent) : true;
}

/**
 * @brief An aircraft does not walk, so its cockpit does not bob.
 */
static void Cg_UpdateBob_Aces(const PlayerState *ps) {

  if (Cg_IsFlying()) {
    cgameView.bob = 0.f;
    return;
  }

  previous.UpdateBob(ps);
}

/**
 * @brief Predicts our aircraft from the chase camera as from the cockpit. The common client game
 * predicts only in the first person, where the view is the player's own; the chase camera only
 * places the camera.
 */
static bool Cg_UsePrediction_Aces(void) {

  if (Cg_IsFlying()) {
    return cg_predict->value && cgi.client->deltaFrame;
  }

  return previous.UsePrediction();
}

/**
 * @return True if the HUD has an aircraft's instruments to read: the player's own, or those of the
 * player they chase. A free spectator has none.
 */
static bool Cg_HasInstruments(const PlayerState *ps) {
  return !ps->stats[STAT_SPECTATOR] || ps->stats[STAT_CHASE];
}

#define _Class _InstrumentView

/**
 * @brief The readings an InstrumentView shows.
 */
typedef enum {
  INSTRUMENT_AIRSPEED,
  INSTRUMENT_HEADING,
  INSTRUMENT_ALTITUDE,
  INSTRUMENT_BULLETS,
  INSTRUMENT_BOMBS,
  INSTRUMENT_FUEL,
  INSTRUMENT_RPM,
  INSTRUMENT_TEMPERATURE,
  INSTRUMENT_SCORE,
} Instrument;

static const EnumName instrumentNames[] = MakeEnumNames(
  MakeEnumAlias(INSTRUMENT_AIRSPEED, airspeed),
  MakeEnumAlias(INSTRUMENT_HEADING, heading),
  MakeEnumAlias(INSTRUMENT_ALTITUDE, altitude),
  MakeEnumAlias(INSTRUMENT_BULLETS, bullets),
  MakeEnumAlias(INSTRUMENT_BOMBS, bombs),
  MakeEnumAlias(INSTRUMENT_FUEL, fuel),
  MakeEnumAlias(INSTRUMENT_RPM, rpm),
  MakeEnumAlias(INSTRUMENT_TEMPERATURE, temperature),
  MakeEnumAlias(INSTRUMENT_SCORE, score)
);

typedef struct InstrumentViewInterface InstrumentViewInterface;

/**
 * @brief A captioned reading of the aircraft in view: its airspeed, its heading, its altitude, or
 * what it has left to fire. Configured in JSON by `caption` and `instrument`.
 * @extends CounterView
 */
typedef struct {
  CounterView counterView;
  InstrumentViewInterface *interface[0];
  Instrument instrument;
} InstrumentView;

struct InstrumentViewInterface {
  CounterViewInterface counterViewInterface;
};

Class *_InstrumentView(void);

static void InstrumentView_awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  InstrumentView *this = (InstrumentView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("instrument", InletTypeEnum, &this->instrument, (ident) instrumentNames)
  );

  $(self, bind, inlets, dictionary);
}

static View *InstrumentView_init(View *self) {
  return (View *) $((CounterView *) self, initWithCaption, NULL, COUNTER_VIEW_NO_STAT);
}

/**
 * @brief Hides the instrument while there is no aircraft to read, so that its card is not left empty.
 */
static void InstrumentView_updateBindings(View *self, ident data) {

  if (data) {
    const bool reads = Cg_HasInstruments(&((const ClientFrame *) data)->ps);
    $(self, setVisibility, reads ? ViewVisibilityVisible : ViewVisibilityHidden);
  }

  super(View, self, updateBindings, data);
}

/**
 * @brief Reads the instrument: the airspeed in km/h, the compass heading in degrees from north,
 * the altitude in metres, the bullets or the bombs left, the fuel left in litres, the engine's
 * speed in RPM, or its temperature. The engine's health and the pilot's are never shown: a failing
 * engine shows in its speed and its heat, and a wounded pilot in how the aircraft answers them.
 */
static const char *InstrumentView_textForFrame(CounterView *self, const ClientFrame *frame) {

  const InstrumentView *this = (InstrumentView *) self;
  const PlayerState *ps = &frame->ps;

  if (!Cg_HasInstruments(ps)) {
    return " ";
  }

  switch (this->instrument) {
    case INSTRUMENT_AIRSPEED:
      snprintf(self->text, sizeof(self->text), "%d km/h", (int32_t) lroundf(Vec3_Length(ps->pmState.velocity) * 3.6f));
      break;
    case INSTRUMENT_HEADING: {
      const int32_t heading = (int32_t) lroundf(90.f - ps->pmState.viewAngles.y);
      snprintf(self->text, sizeof(self->text), "%03d", ((heading % 360) + 360) % 360);
      break;
    }
    case INSTRUMENT_ALTITUDE:
      snprintf(self->text, sizeof(self->text), "%d m", (int32_t) lroundf(ps->pmState.origin.z));
      break;
    case INSTRUMENT_BULLETS:
      snprintf(self->text, sizeof(self->text), "%d", ps->inventory[AMMO_BULLETS]);
      break;
    case INSTRUMENT_BOMBS:
      snprintf(self->text, sizeof(self->text), "%d", ps->inventory[AMMO_BOMBS]);
      break;
    case INSTRUMENT_FUEL:
      snprintf(self->text, sizeof(self->text), "%d L", ps->inventory[AMMO_FUEL] / 10);
      break;
    case INSTRUMENT_RPM:
      snprintf(self->text, sizeof(self->text), "%d", ps->stats[STAT_ENGINE_RPM]);
      break;
    case INSTRUMENT_TEMPERATURE:
      snprintf(self->text, sizeof(self->text), "%d\u00b0C", (int32_t) lroundf(ps->stats[STAT_ENGINE_TEMPERATURE] / 10.f));
      break;
    case INSTRUMENT_SCORE:
      snprintf(self->text, sizeof(self->text), "%d", ps->stats[STAT_SCORE]);
      break;
  }

  return self->text;
}

static void InstrumentView_initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->awakeWithDictionary = InstrumentView_awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = InstrumentView_init;
  ((ViewInterface *) clazz->interface)->updateBindings = InstrumentView_updateBindings;

  ((CounterViewInterface *) clazz->interface)->textForFrame = InstrumentView_textForFrame;
}

Class *_InstrumentView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "InstrumentView",
      .superclass = _CounterView(),
      .instanceSize = sizeof(InstrumentView),
      .interfaceSize = sizeof(InstrumentViewInterface),
      .initialize = InstrumentView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _WindArrowView

/**
 * @brief An arrow that points the way the wind blows, relative to the heading of the aircraft in
 * view: up is the way it flies, so that a headwind points down, straight at the pilot, a tailwind
 * points up, and a wind from the left points right. Drawn with the renderer's primitives, so that it
 * turns to any angle; its size and its color are the stylesheet's.
 * @extends View
 */
typedef struct WindArrowViewInterface WindArrowViewInterface;

typedef struct {
  View view;
  WindArrowViewInterface *interface[0];

  /**
   * @brief The angle, in radians, that the wind blows toward, from the aircraft's nose, anticlockwise
   * as seen from above.
   */
  float angle;

  /**
   * @brief The arrow is not drawn in calm air.
   */
  bool calm;

  /**
   * @brief The arrow's color.
   * @remarks This view's `color` is bound from its computed style.
   */
  SDL_Color color;
} WindArrowView;

struct WindArrowViewInterface {
  ViewInterface viewInterface;
};

Class *_WindArrowView(void);

static void WindArrowView_render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  const WindArrowView *this = (WindArrowView *) self;
  if (this->calm) {
    return;
  }

  const SDL_Rect frame = $(self, renderFrame);

  const float cx = frame.x + .5f * frame.w, cy = frame.y + .5f * frame.h;
  const float r = .45f * Minf(frame.w, frame.h);

  // on the screen, up is the way the aircraft flies, and its right is to the right
  const Vec2 d = MakeVec2(-sinf(this->angle), -cosf(this->angle));
  const Vec2 p = MakeVec2(-d.y, d.x);

  const Vec2 tip = MakeVec2(cx + d.x * r, cy + d.y * r);
  const Vec2 tail = MakeVec2(cx - d.x * r, cy - d.y * r);
  const Vec2 base = MakeVec2(tip.x - d.x * .6f * r, tip.y - d.y * .6f * r);

  #define WIND_POINT(origin, side) ((SDL_Point) { (int) lroundf((origin).x + p.x * (side)), (int) lroundf((origin).y + p.y * (side)) })

  const SDL_Point head[] = { WIND_POINT(tip, 0.f), WIND_POINT(base, .38f * r), WIND_POINT(base, -.38f * r) };
  const SDL_Point shaft[] = { WIND_POINT(tail, .1f * r), WIND_POINT(base, .1f * r), WIND_POINT(base, -.1f * r), WIND_POINT(tail, -.1f * r) };

  #undef WIND_POINT

  $(renderer, drawPolygonFilled, shaft, 4, 0, &this->color, NULL);
  $(renderer, drawPolygonFilled, head, 3, 0, &this->color, NULL);
}

/**
 * @brief Binds the arrow's color from the computed style.
 */
static void WindArrowView_applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  WindArrowView *this = (WindArrowView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("color", InletTypeColor, &this->color, NULL)
  );

  $(self, bind, inlets, style->attributes);
}

static void WindArrowView_initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->applyStyle = WindArrowView_applyStyle;
  ((ViewInterface *) clazz->interface)->render = WindArrowView_render;
}

Class *_WindArrowView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "WindArrowView",
      .superclass = _View(),
      .instanceSize = sizeof(WindArrowView),
      .interfaceSize = sizeof(WindArrowViewInterface),
      .initialize = WindArrowView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _WindView

/**
 * @brief How long, in seconds, the wind that the indicator shows takes to follow the wind at the
 * aircraft, so that gusts and turbulence do not make the arrow jitter.
 */
#define CG_WIND_SMOOTHING 1.2f

/**
 * @brief The wind at the aircraft in view, at its height above the ground: a speed, in the units of the
 * airspeed beside it, after an arrow pointing the way it blows, relative to the aircraft's heading. It is
 * what `Pm_WindAt` says it is there, read as the client game does, and so shows the wind at any height,
 * wherever the aircraft is. "calm" in still air.
 * @extends CounterView
 */
typedef struct WindViewInterface WindViewInterface;

typedef struct {
  CounterView counterView;
  WindViewInterface *interface[0];
  WindArrowView *arrow;

  /**
   * @brief The wind, smoothed over the last second or so, and whether it has been set.
   */
  Vec3 wind;
  bool primed;
} WindView;

struct WindViewInterface {
  CounterViewInterface counterViewInterface;
};

Class *_WindView(void);

static View *WindView_init(View *self) {

  WindView *this = (WindView *) $((CounterView *) self, initWithCaption, NULL, COUNTER_VIEW_NO_STAT);
  if (this) {

    // the arrow sits inline, before the speed, so that the wind reads as tall as the instruments beside it
    StackView *reading = $(alloc(StackView), initWithFrame, NULL);
    $((View *) reading, addClassName, "reading");

    this->arrow = (WindArrowView *) $((View *) alloc(WindArrowView), initWithFrame, NULL);

    $((View *) reading, addSubview, (View *) this->arrow);
    $((View *) reading, addSubview, (View *) this->counterView.value);
    $((View *) this, addSubview, (View *) reading);

    release(this->arrow);
    release(reading);
  }

  return (View *) this;
}

static const char *WindView_textForFrame(CounterView *self, const ClientFrame *frame) {

  WindView *this = (WindView *) self;
  const PlayerState *ps = &frame->ps;

  if (!Cg_HasInstruments(ps)) {
    this->arrow->calm = true;
    return " ";
  }

  // the wind at the aircraft's own position and height above the ground
  const Vec3 origin = ps->pmState.origin;
  const CollisionTrace ground = cgi.Trace(origin, Vec3_Fmaf(origin, -300.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  Pm_SetWindTime(cgi.client->time);
  const Vec3 wind = Pm_WindAt(origin, ground.startSolid ? 0.f : ground.fraction * 300.f);

  if (this->primed) {
    const float dt = cgi.client->frameMsec / 1000.f;
    this->wind = Vec3_Mix(this->wind, wind, 1.f - expf(-dt / CG_WIND_SMOOTHING));
  } else {
    this->wind = wind;
    this->primed = true;
  }

  const float speed = hypotf(this->wind.x, this->wind.y);

  this->arrow->calm = speed < .3f;
  if (this->arrow->calm) {
    snprintf(self->text, sizeof(self->text), "calm");
    return self->text;
  }

  // relative to its nose: the way the wind blows, less the way the aircraft points
  const float blowing = atan2f(this->wind.y, this->wind.x);
  this->arrow->angle = blowing - Radians(ps->pmState.viewAngles.y);

  snprintf(self->text, sizeof(self->text), "%d km/h", (int32_t) lroundf(speed * 3.6f));
  return self->text;
}

static void WindView_initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->init = WindView_init;

  ((CounterViewInterface *) clazz->interface)->textForFrame = WindView_textForFrame;
}

Class *_WindView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "WindView",
      .superclass = _CounterView(),
      .instanceSize = sizeof(WindView),
      .interfaceSize = sizeof(WindViewInterface),
      .initialize = WindView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _GaugeView

/**
 * @brief A bar of how much of something is left. Its track is the view's background, and what is left
 * fills it from the left in its `color`; both, and its size, are the stylesheet's.
 * @extends View
 */
typedef struct GaugeViewInterface GaugeViewInterface;

typedef struct {
  View view;
  GaugeViewInterface *interface[0];

  /**
   * @brief The fraction that is left, from 0 to 1.
   */
  float fraction;

  /**
   * @brief The color of what is left.
   * @remarks This view's `color` is bound from its computed style.
   */
  SDL_Color color;
} GaugeView;

struct GaugeViewInterface {
  ViewInterface viewInterface;
};

Class *_GaugeView(void);

static void GaugeView_render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  const GaugeView *this = (GaugeView *) self;

  SDL_Rect frame = $(self, renderFrame);
  frame.w = (int) lroundf(frame.w * Clampf(this->fraction, 0.f, 1.f));

  if (frame.w > 0) {
    $(renderer, drawRectFilled, &frame, &this->color);
  }
}

/**
 * @brief Binds the color of what is left from the computed style.
 */
static void GaugeView_applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  GaugeView *this = (GaugeView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("color", InletTypeColor, &this->color, NULL)
  );

  $(self, bind, inlets, style->attributes);
}

static void GaugeView_initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->applyStyle = GaugeView_applyStyle;
  ((ViewInterface *) clazz->interface)->render = GaugeView_render;
}

Class *_GaugeView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "GaugeView",
      .superclass = _View(),
      .instanceSize = sizeof(GaugeView),
      .interfaceSize = sizeof(GaugeViewInterface),
      .initialize = GaugeView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _ConsumableView

/**
 * @brief A card of what the aircraft in view has left to fire, to drop or to burn: its bullets, its
 * bombs or its fuel. Configured in JSON as an InstrumentView, and by `gauge`, which adds a bar of how
 * much of the aircraft's full load is left. While it holds none, as an aircraft that carries no bombs
 * does, the card is classed `empty`, and the stylesheet dims it.
 * @extends InstrumentView
 */
typedef struct ConsumableViewInterface ConsumableViewInterface;

typedef struct {
  InstrumentView instrumentView;
  ConsumableViewInterface *interface[0];

  /**
   * @brief The bar of how much is left, or NULL for a consumable that is only counted.
   */
  GaugeView *gauge;
} ConsumableView;

struct ConsumableViewInterface {
  InstrumentViewInterface instrumentViewInterface;
};

Class *_ConsumableView(void);

static void ConsumableView_awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  ConsumableView *this = (ConsumableView *) self;

  bool gauge = false;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("gauge", InletTypeBool, &gauge, NULL)
  );

  $(self, bind, inlets, dictionary);

  if (gauge && this->gauge == NULL) {
    this->gauge = (GaugeView *) $((View *) alloc(GaugeView), initWithFrame, NULL);

    $(self, addSubview, (View *) this->gauge);
    release(this->gauge);
  }
}

/**
 * @brief Fills the gauge with what is left of the aircraft's full load: the bullets that all of its
 * guns hold, the bombs that it can carry, or the fuel that its tank holds, of which the pilot may have
 * taken only some.
 */
static void ConsumableView_updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  if (data == NULL) {
    return;
  }

  ConsumableView *this = (ConsumableView *) self;
  const PlayerState *ps = &((const ClientFrame *) data)->ps;

  const int32_t index = ps->stats[STAT_AIRCRAFT];
  const PMoveAircraft *a = index >= 0 && index < Pm_NumAircraft() ? Pm_Aircraft(index) : NULL;

  int32_t count = 0, capacity = 0;

  switch (this->instrumentView.instrument) {
    case INSTRUMENT_BULLETS:
      count = ps->inventory[AMMO_BULLETS];
      capacity = a ? a->bullets * a->numGuns : 0;
      break;
    case INSTRUMENT_BOMBS:
      count = ps->inventory[AMMO_BOMBS];
      capacity = a ? a->maxBombs : 0;
      break;
    case INSTRUMENT_FUEL:
      // in decilitres, as the inventory counts it
      count = ps->inventory[AMMO_FUEL];
      capacity = a ? (int32_t) lroundf(a->fuel * 10.f) : 0;
      break;
    default:
      break;
  }

  if (this->gauge) {
    this->gauge->fraction = capacity > 0 ? Clampf(count / (float) capacity, 0.f, 1.f) : 0.f;
  }

  const bool empty = count <= 0;

  if (empty != $(self, hasClassName, "empty")) {
    if (empty) {
      $(self, addClassName, "empty");
    } else {
      $(self, removeClassName, "empty");
    }
  }
}

static void ConsumableView_initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->awakeWithDictionary = ConsumableView_awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->updateBindings = ConsumableView_updateBindings;
}

Class *_ConsumableView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "ConsumableView",
      .superclass = _InstrumentView(),
      .instanceSize = sizeof(ConsumableView),
      .interfaceSize = sizeof(ConsumableViewInterface),
      .initialize = ConsumableView_initialize,
    });
  });

  return clazz;
}

#undef _Class

/**
 * @brief The colors of friend and foe, which the views that tell them apart take from their styles, by
 * `x-aces-friendly-color` and `x-aces-enemy-color`.
 */
typedef struct {
  SDL_Color friendly, enemy;
} CGameSideColors;

/**
 * @brief Binds the colors of friend and foe from the view's style.
 */
static void Cg_BindSideColors(View *view, const Style *style, CGameSideColors *sides) {

  const Inlet inlets[] = MakeInlets(
    MakeInlet("x-aces-friendly-color", InletTypeColor, &sides->friendly, NULL),
    MakeInlet("x-aces-enemy-color", InletTypeColor, &sides->enemy, NULL)
  );

  $(view, bind, inlets, style->attributes);
}

/**
 * @brief Resolves the color of a team as the player in view sees it: their own team's is the friendly
 * color, and any other's the enemy's, as a pilot tells friend from foe, whichever side they fly for. A
 * team has no color of its own in aces, where each side is known by its aircraft: so a spectator, who
 * flies for neither, sees none.
 * @return True with the color, or false for no team, or for a viewer of no team.
 */
static bool Cg_SideColor(const CGameTeamInfo *team, const CGameSideColors *sides, SDL_Color *color) {

  const int32_t index = cgi.client->frame.ps.stats[STAT_TEAM];
  if (!team || index < 0 || index >= cgameState.numTeams) {
    return false;
  }

  *color = team == &cgameState.teams[index] ? sides->friendly : sides->enemy;
  return true;
}

#define _Class _TeamStripeView

/**
 * @brief A stripe along the foot of a team's score card, in the friendly color for the player's own
 * team and the enemy's for the other, as Cg_SideColor resolves it. Its size and its place are the
 * stylesheet's. Configured in JSON by `team`, from 1, or 0, the default, for the team of the player in
 * view. Hidden when that team does not play, or for a spectator, who flies for neither.
 * @extends View
 */
typedef struct TeamStripeViewInterface TeamStripeViewInterface;

typedef struct {
  View view;
  TeamStripeViewInterface *interface[0];

  /**
   * @brief The team, from 1, or 0 for the team of the player in view.
   */
  int32_t team;

  /**
   * @brief The colors of friend and foe, from the stylesheet, and the stripe's.
   */
  CGameSideColors sides;
  SDL_Color color;
} TeamStripeView;

struct TeamStripeViewInterface {
  ViewInterface viewInterface;
};

Class *_TeamStripeView(void);

static void TeamStripeView_awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  TeamStripeView *this = (TeamStripeView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("team", InletTypeInteger, &this->team, NULL)
  );

  $(self, bind, inlets, dictionary);
}

static void TeamStripeView_applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  Cg_BindSideColors(self, style, &((TeamStripeView *) self)->sides);
}

static void TeamStripeView_render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  const TeamStripeView *this = (TeamStripeView *) self;

  const SDL_Rect frame = $(self, renderFrame);
  $(renderer, drawRectFilled, &frame, &this->color);
}

/**
 * @brief Takes the color of friend or foe, or hides the stripe if the team does not play.
 */
static void TeamStripeView_updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  if (data == NULL) {
    return;
  }

  TeamStripeView *this = (TeamStripeView *) self;

  // a numbered team counts from 1, and the team of the player in view, as STAT_TEAM does, from 0
  const int32_t index = this->team ? this->team - 1 : ((const ClientFrame *) data)->ps.stats[STAT_TEAM];
  const bool plays = index >= 0 && index < cgameState.numTeams;

  const bool shown = plays && Cg_SideColor(&cgameState.teams[index], &this->sides, &this->color);

  $(self, setVisibility, shown ? ViewVisibilityVisible : ViewVisibilityHidden);
}

static void TeamStripeView_initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->applyStyle = TeamStripeView_applyStyle;
  ((ViewInterface *) clazz->interface)->awakeWithDictionary = TeamStripeView_awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->render = TeamStripeView_render;
  ((ViewInterface *) clazz->interface)->updateBindings = TeamStripeView_updateBindings;
}

Class *_TeamStripeView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "TeamStripeView",
      .superclass = _View(),
      .instanceSize = sizeof(TeamStripeView),
      .interfaceSize = sizeof(TeamStripeViewInterface),
      .initialize = TeamStripeView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _AcesTeamScoreView

/**
 * @brief A team's score on its card: the team's name over its score, in the stylesheet's colors, which
 * read against any sky, and a stripe along the card's foot, friendly or the enemy's to the player in
 * view. Configured in JSON as a TeamScoreView.
 * @extends TeamScoreView
 */
typedef struct AcesTeamScoreViewInterface AcesTeamScoreViewInterface;

typedef struct {
  TeamScoreView teamScoreView;
  AcesTeamScoreViewInterface *interface[0];

  /**
   * @brief The stripe of friend or foe.
   */
  TeamStripeView *stripe;
} AcesTeamScoreView;

struct AcesTeamScoreViewInterface {
  TeamScoreViewInterface teamScoreViewInterface;
};

Class *_AcesTeamScoreView(void);

static void AcesTeamScoreView_awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  AcesTeamScoreView *this = (AcesTeamScoreView *) self;

  // CounterView's init awakes this with its own layout before the stripe is made: the stripe takes
  // the team when the HUD's layout awakes it
  if (this->stripe) {
    this->stripe->team = this->teamScoreView.team;
  }
}

static View *AcesTeamScoreView_init(View *self) {

  AcesTeamScoreView *this = (AcesTeamScoreView *) super(View, self, init);
  if (this) {
    this->stripe = (TeamStripeView *) $((View *) alloc(TeamStripeView), initWithFrame, NULL);

    $((View *) this, addSubview, (View *) this->stripe);
    release(this->stripe);
  }

  return (View *) this;
}

/**
 * @see TeamScoreView::colorForTeam(const TeamScoreView *, const CGameTeamInfo *, SDL_Color *)
 * @details The side is told by the stripe, and the score's color is the stylesheet's.
 */
static bool AcesTeamScoreView_colorForTeam(const TeamScoreView *self, const CGameTeamInfo *team, SDL_Color *color) {
  return false;
}

static void AcesTeamScoreView_initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->awakeWithDictionary = AcesTeamScoreView_awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = AcesTeamScoreView_init;

  ((TeamScoreViewInterface *) clazz->interface)->colorForTeam = AcesTeamScoreView_colorForTeam;
}

Class *_AcesTeamScoreView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesTeamScoreView",
      .superclass = _TeamScoreView(),
      .instanceSize = sizeof(AcesTeamScoreView),
      .interfaceSize = sizeof(AcesTeamScoreViewInterface),
      .initialize = AcesTeamScoreView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _AcesTargetNameView

/**
 * @brief The name of the pilot under the gunsight, in the color of friend or foe, as Cg_SideColor
 * resolves their team, and not their team's: a side has no color in aces. Configured in JSON as a
 * TargetNameView.
 * @extends TargetNameView
 */
typedef struct AcesTargetNameViewInterface AcesTargetNameViewInterface;

typedef struct {
  TargetNameView targetNameView;
  AcesTargetNameViewInterface *interface[0];

  /**
   * @brief The colors of friend and foe, from the stylesheet.
   */
  CGameSideColors sides;
} AcesTargetNameView;

struct AcesTargetNameViewInterface {
  TargetNameViewInterface targetNameViewInterface;
};

Class *_AcesTargetNameView(void);

static void AcesTargetNameView_applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  Cg_BindSideColors(self, style, &((AcesTargetNameView *) self)->sides);
}

/**
 * @see TargetNameView::colorForTeam(const TargetNameView *, const CGameTeamInfo *, SDL_Color *)
 */
static bool AcesTargetNameView_colorForTeam(const TargetNameView *self, const CGameTeamInfo *team, SDL_Color *color) {
  return Cg_SideColor(team, &((const AcesTargetNameView *) self)->sides, color);
}

static void AcesTargetNameView_initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->applyStyle = AcesTargetNameView_applyStyle;

  ((TargetNameViewInterface *) clazz->interface)->colorForTeam = AcesTargetNameView_colorForTeam;
}

Class *_AcesTargetNameView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesTargetNameView",
      .superclass = _TargetNameView(),
      .instanceSize = sizeof(AcesTargetNameView),
      .interfaceSize = sizeof(AcesTargetNameViewInterface),
      .initialize = AcesTargetNameView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _InstrumentPanelView

/**
 * @brief The panel along the foot of the screen that the instruments sit in: dark, and of no team's
 * color, so that they read against any sky. Hidden while there is no aircraft to read. What it holds is the HUD's JSON, and how it looks its stylesheet.
 * @extends View
 */
typedef struct InstrumentPanelViewInterface InstrumentPanelViewInterface;

typedef struct {
  View view;
  InstrumentPanelViewInterface *interface[0];
} InstrumentPanelView;

struct InstrumentPanelViewInterface {
  ViewInterface viewInterface;
};

Class *_InstrumentPanelView(void);

static void InstrumentPanelView_updateBindings(View *self, ident data) {

  if (data) {
    const bool reads = Cg_HasInstruments(&((const ClientFrame *) data)->ps);
    $(self, setVisibility, reads ? ViewVisibilityVisible : ViewVisibilityHidden);
  }

  super(View, self, updateBindings, data);
}

static void InstrumentPanelView_initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->updateBindings = InstrumentPanelView_updateBindings;
}

Class *_InstrumentPanelView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "InstrumentPanelView",
      .superclass = _View(),
      .instanceSize = sizeof(InstrumentPanelView),
      .interfaceSize = sizeof(InstrumentPanelViewInterface),
      .initialize = InstrumentPanelView_initialize,
    });
  });

  return clazz;
}

#undef _Class

#define _Class _AcesScoreboardView

/**
 * @brief The scoreboard for aces: a table for each side, side by side, its heading the side's name and
 * its points, and a line for each of its pilots, of their points, their kills, their assists, their
 * deaths and their time aloft; the spectators listed beneath. It is of no side's color, and its sizes
 * and its look are its stylesheet's, by the classes of its rows and cells.
 * @extends ScoreboardView
 */
typedef struct AcesScoreboardViewInterface AcesScoreboardViewInterface;

typedef struct {
  ScoreboardView scoreboardView;
  AcesScoreboardViewInterface *interface[0];
} AcesScoreboardView;

struct AcesScoreboardViewInterface {
  ScoreboardViewInterface scoreboardViewInterface;
};

Class *_AcesScoreboardView(void);

/**
 * @brief A table's columns: each one's caption, and the class its cells take, by which the stylesheet
 * sizes and aligns them.
 */
static const struct {
  const char *caption, *name;
} scoreColumns[] = {
  { "Name", "name" },
  { "Points", "points" },
  { "Kills", "kills" },
  { "Assists", "assists" },
  { "Deaths", "deaths" },
  { "Time", "time" },
};

/**
 * @brief Adds a line of the table to the column, of the values, one to each of the columns, with the
 * class names given: `captions` for the line of captions, `odd` for every other pilot's line, and
 * `self` for the player's own.
 */
static void AcesScoreboardView_addLine(StackView *column, const char *values[lengthof(scoreColumns)], const char *classes[], size_t numClasses) {

  StackView *line = $(alloc(StackView), initWithFrame, NULL);
  assert(line);

  $((View *) line, addClassName, "line");
  for (size_t i = 0; i < numClasses; i++) {
    $((View *) line, addClassName, classes[i]);
  }

  for (size_t i = 0; i < lengthof(scoreColumns); i++) {

    View *cell = $(alloc(View), initWithFrame, NULL);
    assert(cell);

    $(cell, addClassName, "cell");
    $(cell, addClassName, scoreColumns[i].name);

    Text *text = $(alloc(Text), initWithText, values[i], NULL);
    assert(text);

    $(cell, addSubview, (View *) text);
    release(text);

    $((View *) line, addSubview, cell);
    release(cell);
  }

  $((View *) column, addSubview, (View *) line);
  release(line);
}

/**
 * @brief Adds the line of a pilot's score to the column.
 */
static void AcesScoreboardView_addScore(StackView *column, const GameScore *score) {

  char *name = MVC_StripColorEscapes(cgameState.clients[score->client].name);

  char points[16], kills[16], assists[16], deaths[16], time[16];
  snprintf(points, sizeof(points), "%d", score->score);
  snprintf(kills, sizeof(kills), "%d", score->frags);
  snprintf(assists, sizeof(assists), "%d", score->assists);
  snprintf(deaths, sizeof(deaths), "%d", score->deaths);
  snprintf(time, sizeof(time), "%d h %02d m", score->flightTime / 60, score->flightTime % 60);

  const char *values[] = { name, points, kills, assists, deaths, time };

  const char *classes[2];
  size_t numClasses = 0;

  if (((const Array *) column->view.subviews)->count & 1) {
    classes[numClasses++] = "odd";
  }

  if (score->client == cgi.client->frame.ps.client) {
    classes[numClasses++] = "self";
  }

  AcesScoreboardView_addLine(column, values, classes, numClasses);

  free(name);
}

/**
 * @brief Adds a side's table to the board: its heading, of its name and its points, the line of
 * captions, and a line for each of its pilots, in the order of their points. Without teams, the table
 * is of everyone, and has no heading.
 */
static void AcesScoreboardView_addTable(ScoreboardView *self, const GameScore *scores, size_t count, int32_t team) {

  StackView *column = $(self, addColumn);

  if (team) {
    StackView *heading = $(alloc(StackView), initWithFrame, NULL);
    assert(heading);

    $((View *) heading, addClassName, "heading");

    const GameScore *totals = scores + count;

    Text *side = $(alloc(Text), initWithText, cgameState.teams[team - 1].name, NULL);
    Text *total = $(alloc(Text), initWithText, va("%d", totals[team - 1].score), NULL);
    assert(side && total);

    $((View *) side, addClassName, "side");
    $((View *) total, addClassName, "total");

    $((View *) heading, addSubview, (View *) side);
    $((View *) heading, addSubview, (View *) total);
    release(side);
    release(total);

    $((View *) column, addSubview, (View *) heading);
    release(heading);
  }

  const char *captions[lengthof(scoreColumns)];
  for (size_t i = 0; i < lengthof(scoreColumns); i++) {
    captions[i] = scoreColumns[i].caption;
  }

  AcesScoreboardView_addLine(column, captions, (const char *[]) { "captions" }, 1);

  for (size_t i = 0; i < count; i++) {
    if ((scores[i].flags & SCORE_SPECTATOR) || (team && scores[i].team != team)) {
      continue;
    }
    AcesScoreboardView_addScore(column, &scores[i]);
  }
}

/**
 * @see ScoreboardView::rebuild(ScoreboardView *)
 */
static void AcesScoreboardView_rebuild(ScoreboardView *self) {

  // no title: the map's name would stand over the clock, and the score cards head the board
  $(self->title, setText, NULL);

  $((View *) self->columns, removeAllSubviews);
  $((View *) self->spectators, removeAllSubviews);

  // layout treats an existing frame as authoritative, so the containers are cleared to measure again
  $((View *) self->board, resize, &MakeSize(0, 0));
  $((View *) self->columns, resize, &MakeSize(0, 0));
  $((View *) self->spectators, resize, &MakeSize(0, 0));

  size_t count;
  const GameScore *scores = Cg_Scores(&count);

  if (count == 0) {
    return;
  }

  if (cgameState.numTeams) {
    for (int32_t t = 1; t <= cgameState.numTeams; t++) {
      AcesScoreboardView_addTable(self, scores, count, t);
    }
  } else {
    AcesScoreboardView_addTable(self, scores, count, 0);
  }

  // the spectators, by name, on a line beneath
  char names[MAX_STRING_CHARS] = "";
  for (size_t i = 0; i < count; i++) {
    if (scores[i].flags & SCORE_SPECTATOR) {
      char *name = MVC_StripColorEscapes(cgameState.clients[scores[i].client].name);
      Str_Append(names, *names ? ", " : "Spectating: ", sizeof(names));
      Str_Append(names, name, sizeof(names));
      free(name);
    }
  }

  if (*names) {
    Text *spectators = $(alloc(Text), initWithText, names, NULL);
    assert(spectators);

    $((View *) self->spectators, addSubview, (View *) spectators);
    release(spectators);
  }
}

static void AcesScoreboardView_initialize(Class *clazz) {
  ((ScoreboardViewInterface *) clazz->interface)->rebuild = AcesScoreboardView_rebuild;
}

Class *_AcesScoreboardView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesScoreboardView",
      .superclass = _ScoreboardView(),
      .instanceSize = sizeof(AcesScoreboardView),
      .interfaceSize = sizeof(AcesScoreboardViewInterface),
      .initialize = AcesScoreboardView_initialize,
    });
  });

  return clazz;
}

#undef _Class

/**
 * @brief The cvars whose defaults suit Quetoo's scale, an inch to the unit, and not aces', a metre:
 * a tree 256 m away is far enough to light by its vertices, and the chase camera sits 14 m behind
 * the aircraft and 3.5 m above it. Each default is kept, to be restored as the client game shuts
 * down.
 */
static struct {
  const char *name;
  const char *value;
  char engine[MAX_STRING_CHARS];
} defaults[] = {
  { .name = "r_lightingDistance", .value = "256" },
  { .name = "cg_thirdPersonX", .value = "-14" },
  { .name = "cg_thirdPersonY", .value = "0" },
  { .name = "cg_thirdPersonZ", .value = "3.5" },
};

/**
 * @brief Engages or releases the auto-level.
 */
static void Cg_AutoLevel_f(void) {

  if (!Cg_Allows(REALISM_AUTO_LEVEL)) {
    cgi.Print("The server does not allow the auto-level\n");
    return;
  }

  module.autoLevel = !module.autoLevel;

  cgi.Print("Auto-level %s\n", module.autoLevel ? "engaged" : "released");
}

/**
 * @brief The most places that the markers mark, and the most markers: the places, the balloons and the
 * aircraft.
 */
#define CG_MAX_PLACES 16
#define CG_MAX_MARKERS (CG_MAX_PLACES + MAX_CLIENTS + 32)

/**
 * @brief How far away, in metres, aircraft and balloons are grouped under one marker, and how near, in
 * points across and up the screen, two of their markers stand to be grouped: as near as their labels would
 * overlap.
 */
#define CG_MARKER_GROUP_DISTANCE 1000.f
#define CG_MARKER_GROUP_ACROSS 140.f
#define CG_MARKER_GROUP_UP 26.f

/**
 * @brief Shows or hides the markers, which the server may forbid.
 */
static void Cg_Markers_f(void) {

  cgi.SetCvarInteger(cg_markers->name, !cg_markers->integer);

  cgi.Print("Markers %s\n", cg_markers->integer ? "shown" : "hidden");
}

/**
 * @return The team, 1 or 2, that a class name gives by its `_team1` or `_team2` suffix, as the game reads
 * it, or 0 for none.
 */
static int32_t Cg_ClassTeam(const char *classname) {

  const size_t length = strlen(classname);
  if (length > 6 && !strncmp(classname + length - 6, "_team", 5)) {
    const int32_t team = classname[length - 1] - '0';
    if (team == 1 || team == 2) {
      return team;
    }
  }

  return 0;
}

/**
 * @brief The kinds of thing that markers mark: a place, which is never grouped, and aircraft and
 * balloons, which are, far off.
 */
typedef enum {
  CG_MARKER_PLACE,
  CG_MARKER_AIRCRAFT,
  CG_MARKER_BALLOON,
} CGameMarkerKind;

/**
 * @brief A thing that a marker marks: its kind and its name; its middle, and the radius, in metres, of a
 * sphere about it that holds it, which the marker stands clear of; its team, if it belongs to one;
 * whether it is an enemy for being of no team, as every other aircraft is in a game without teams; and,
 * for an aircraft, its heading, in degrees, and whether it is the player's own, which the chart shows.
 */
typedef struct {
  CGameMarkerKind kind;
  char name[MAX_QPATH];
  Vec3 center;
  float radius;
  const CGameTeamInfo *team;
  bool hostile;
  float yaw;
  bool self;
} CGameMarker;

Class *_MarkersView(void);

#define _Class _MarkersView

/**
 * @brief The markers: a label, with a name and a distance, for each place that the level names, which are
 * its aerodromes and its other `func_` entities, for each balloon aloft, and for each aircraft but our own.
 * A marker is drawn in the color of friend or foe, as Cg_SideColor resolves the thing's team, or the
 * enemy's for an aircraft in a game without teams, or the stylesheet's for a thing of no team. Where the thing is on the screen,
 * the marker stands just above it, up the screen, however the view is rolled: clear of its size as it
 * is seen, by the stylesheet's `x-aces-marker-gap`, in points, so that it hugs a distant speck and
 * stands over a near aircraft's wingtips. Where it is not, the marker stands at the screen's edge,
 * toward it. Far off, aircraft, and balloons, of a side whose markers would stand on one another are one
 * marker, of how many there are: "3 Enemy Aircraft".
 * @extends View
 */
typedef struct MarkersViewInterface MarkersViewInterface;

typedef struct {
  View view;
  MarkersViewInterface *interface[0];

  /**
   * @brief The level whose places the view holds, by its BSP's name.
   */
  char level[MAX_QPATH];

  /**
   * @brief The places, which the level holds for as long as it lasts.
   */
  CGameMarker places[CG_MAX_PLACES];
  int32_t numPlaces;

  /**
   * @brief The space, in points, between a thing on the screen and its marker, and the colors of friend
   * and foe, from the stylesheet.
   */
  int32_t gap;
  CGameSideColors sides;

  /**
   * @brief The Label of each marker, with the text it shows, whether it is tinted, and in what color,
   * and where it is to be, in points.
   */
  Label *labels[CG_MAX_MARKERS];
  char texts[CG_MAX_MARKERS][MAX_QPATH + 16];
  bool tinted[CG_MAX_MARKERS];
  SDL_Color tints[CG_MAX_MARKERS];
  SDL_Point points[CG_MAX_MARKERS];
} MarkersView;

struct MarkersViewInterface {
  ViewInterface viewInterface;
};

/**
 * @brief Finds the places of the level: the brush entities that are named aerodromes, and any other
 * `func_` entity that has a name, each at its middle, and of the team its class names, if any; and the
 * landmarks, `info_landmark`, each at its origin, and of no side. A level with none has none.
 * @return The number of places, up to `max`.
 */
static int32_t Cg_FindPlaces(CGameMarker *places, int32_t max) {

  const CollisionBsp *bsp = cgi.Bsp();
  int32_t count = 0;

  if (!bsp) {
    return 0;
  }

  for (int32_t i = 1; i < bsp->numModels && count < max; i++) {
    const CollisionModel *model = &bsp->models[i];
    if (!model->entity) {
      continue;
    }

    const char *classname = cgi.EntityValue(model->entity, "classname")->string;
    const char *name = cgi.EntityValue(model->entity, "name")->string;
    if (strncmp(classname, "func_", 5) || !*name) {
      continue;
    }

    CGameMarker *place = &places[count++];
    *place = (CGameMarker) { .kind = CG_MARKER_PLACE };
    Str_Copy(place->name, name, sizeof(place->name));
    place->center = Box3_Center(model->bounds);

    const int32_t team = Cg_ClassTeam(classname);
    place->team = team ? &cgameState.teams[team - 1] : NULL;
  }

  // and the landmarks, which are points, and of no side
  for (int32_t i = 0; i < bsp->numEntities && count < max; i++) {
    const Entity *def = bsp->entities[i];

    if (Str_Compare(cgi.EntityValue(def, "classname")->string, "info_landmark")) {
      continue;
    }

    const char *name = cgi.EntityValue(def, "name")->string;
    if (!*name) {
      continue;
    }

    CGameMarker *place = &places[count++];
    *place = (CGameMarker) { .kind = CG_MARKER_PLACE };
    Str_Copy(place->name, name, sizeof(place->name));
    place->center = cgi.EntityValue(def, "origin")->vec3;
  }

  return count;
}

/**
 * @brief Finds the places of the level, for the markers, once it is loaded, as the chart's view does.
 */
static void MarkersView_findPlaces(MarkersView *self) {

  const CollisionBsp *bsp = cgi.Bsp();
  const char *level = cgi.ConfigString(CS_BSP);

  if (!bsp || !bsp->numEntities || !*level || !Str_Compare(level, self->level)) {
    return;
  }

  Str_Copy(self->level, level, sizeof(self->level));
  self->numPlaces = Cg_FindPlaces(self->places, CG_MAX_PLACES);
}

/**
 * @return The things to mark in the frame, after the places: the balloons aloft, by the side their
 * livery is, and every aircraft by its pilot's team, with its heading; but our own, or the one we watch,
 * only for `withSelf`, as the chart shows it. Wrecks and burning balloons are not marked.
 */
static int32_t Cg_FindThings(const ClientFrame *frame, CGameMarker *markers, int32_t count, bool withSelf) {

  const ClientEntity *self = Cg_Self();

  for (int32_t i = 0; i < frame->numEntities && count < CG_MAX_MARKERS; i++) {

    const EntityState *s = &cgi.client->entityStates[(frame->entityState + i) & ENTITY_STATE_MASK];
    const ClientEntity *ent = &cgi.client->entities[s->number];

    if ((ent == self && !withSelf) || (s->effects & EF_CORPSE)) {
      continue;
    }

    if (s->effects & EF_CLIENT) {
      if (s->model1 != MODEL_CLIENT) {
        continue;
      }

      const CGameClientInfo *client = Cg_ClientInfo(ent);

      CGameMarker *marker = &markers[count++];
      *marker = (CGameMarker) { .kind = CG_MARKER_AIRCRAFT, .yaw = ent->angles.y, .self = ent == self };
      char *name = MVC_StripColorEscapes(client->name);
      Str_Copy(marker->name, name, sizeof(marker->name));
      free(name);
      marker->center = ent->origin;
      const int32_t index = Cg_AircraftIndex(ent);
      marker->radius = index >= 0 ? .5f * Pm_Wingspan(Pm_Aircraft(index)) : 5.f;
      marker->team = client->team;
      marker->hostile = cgameState.numTeams == 0;
      marker->kind = CG_MARKER_AIRCRAFT;
      continue;
    }

    const RenderModel *model = s->model1 ? cgi.client->models[s->model1] : NULL;
    if (model && model == balloonModel && !(s->effects & EF_ENGINE_FIRE)) {

      // the middle of its model, which is not its origin, turned as it is
      Vec3 forward, right, up;
      Vec3_Vectors(ent->angles, &forward, &right, &up);
      const Vec3 middle = Box3_Center(model->bounds);

      CGameMarker *marker = &markers[count++];
      *marker = (CGameMarker) { .kind = CG_MARKER_BALLOON };
      Str_Copy(marker->name, "Balloon", sizeof(marker->name));
      marker->center = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(ent->origin, middle.x, forward), -middle.y, right), middle.z, up);
      marker->radius = model->radius;
      marker->team = s->animation2 == 1 || s->animation2 == 2 ? &cgameState.teams[s->animation2 - 1] : NULL;
      marker->hostile = false;
      marker->kind = CG_MARKER_BALLOON;
    }
  }

  return count;
}

/**
 * @return The distance, in metres below a kilometre, and in kilometres above it.
 */
static const char *MarkersView_distance(float distance) {
  return distance < 1000.f ? va("%d m", (int32_t) lroundf(distance)) : va("%.1f km", distance / 1000.f);
}

/**
 * @return Where the marker of the thing stands on the screen, in points: the foot of its label, over the
 * thing where the thing is seen, up the screen, clear of its size as it is seen, by the gap; and where it
 * is not, at the region's edge, on the line from the screen's middle toward it.
 */
static SDL_FPoint MarkersView_project(const MarkersView *self, const Vec3 center, float radius, const SDL_Size size, const SDL_Rect region) {

  const RenderView *view = cgi.view;

  const float cx = size.w * .5f, cy = size.h * .5f;

  // a point's bearing on the screen, by the tangents of the field of view, whose angles the view holds
  // from the middle to the edge, as the renderer's frustum takes them
  const float tx = tanf(Radians(view->fov.x));
  const float ty = tanf(Radians(view->fov.y));

  // the thing's offset from the middle of the screen: ahead of us, where it is seen, and behind us, only
  // the way that it lies
  const Vec3 delta = Vec3_Subtract(center, view->origin);
  const float forward = Vec3_Dot(delta, view->forward);
  const float right = Vec3_Dot(delta, view->right);
  const float down = -Vec3_Dot(delta, view->up);

  float x, y;

  if (forward > 1.f) {
    x = right / (forward * tx) * cx;
    y = down / (forward * ty) * cy;

    const bool seen = cx + x >= region.x && cx + x <= region.x + region.w && cy + y >= region.y && cy + y <= region.y + region.h;
    if (seen) {
      return (SDL_FPoint) { cx + x, cy + y - (radius / (forward * ty) * cy + self->gap) };
    }
  } else {
    x = right / tx * cx;
    y = down / ty * cy;
    if (fabsf(x) < 1.f && fabsf(y) < 1.f) {
      y = 1.f;
    }
  }

  // off the screen, it stands at the edge, on the line from the middle toward the thing
  const float across = x < 0.f ? cx - region.x : region.x + region.w - cx;
  const float along = y < 0.f ? cy - region.y : region.y + region.h - cy;
  const float scale = Minf(fabsf(x) > .01f ? across / fabsf(x) : FLT_MAX, fabsf(y) > .01f ? along / fabsf(y) : FLT_MAX);

  return (SDL_FPoint) { cx + x * scale, cy + y * scale };
}

/**
 * @return The name of a group of the marker's kind and side, as the player in view sees it: friendly or
 * the enemy's to one who flies for a side, the side's own name to a spectator, and with no side, none.
 */
static const char *MarkersView_groupName(const CGameMarker *marker, int32_t count) {

  const int32_t index = cgi.client->frame.ps.stats[STAT_TEAM];

  const char *side = "";
  if (marker->team && index >= 0 && index < cgameState.numTeams) {
    side = marker->team == &cgameState.teams[index] ? "Friendly " : "Enemy ";
  } else if (marker->team) {
    side = va("%s ", marker->team->name);
  } else if (marker->hostile) {
    side = "Enemy ";
  }

  const char *things = marker->kind == CG_MARKER_AIRCRAFT ? "Aircraft" : "Balloons";

  return va("%d %s%s", count, side, things);
}

/**
 * @return A group's root, by its parents, which are set as the groups join.
 */
static int32_t MarkersView_groupRoot(int32_t *parents, int32_t i) {

  while (parents[i] != i) {
    parents[i] = parents[parents[i]];
    i = parents[i];
  }

  return i;
}

/**
 * @brief Groups the aircraft and the balloons far off, each with those of the same kind and the same side
 * whose markers it would stand on, and so with any they would: a group is one marker, of how many there
 * are, at their middle and the radius of the largest, as far off as the nearest. A place, or a thing that
 * is near, or alone, is a marker of its own.
 * @return The number of markers, written over the things'.
 */
static int32_t MarkersView_group(const MarkersView *self, CGameMarker *markers, float *distances, int32_t count, const SDL_Size size, const SDL_Rect region) {

  SDL_FPoint points[CG_MAX_MARKERS];
  int32_t parents[CG_MAX_MARKERS];

  for (int32_t i = 0; i < count; i++) {
    points[i] = MarkersView_project(self, markers[i].center, markers[i].radius, size, region);
    parents[i] = i;
  }

  for (int32_t i = 0; i < count; i++) {
    const CGameMarker *a = &markers[i];
    if (a->kind == CG_MARKER_PLACE || distances[i] < CG_MARKER_GROUP_DISTANCE) {
      continue;
    }

    for (int32_t j = i + 1; j < count; j++) {
      const CGameMarker *b = &markers[j];
      if (b->kind != a->kind || b->team != a->team || b->hostile != a->hostile || distances[j] < CG_MARKER_GROUP_DISTANCE) {
        continue;
      }

      if (fabsf(points[i].x - points[j].x) < CG_MARKER_GROUP_ACROSS && fabsf(points[i].y - points[j].y) < CG_MARKER_GROUP_UP) {
        parents[MarkersView_groupRoot(parents, j)] = MarkersView_groupRoot(parents, i);
      }
    }
  }

  // each group's members, gathered at its root, which is its first
  int32_t members[CG_MAX_MARKERS] = { 0 };
  Vec3 sums[CG_MAX_MARKERS];
  float radii[CG_MAX_MARKERS], nearest[CG_MAX_MARKERS];

  for (int32_t i = 0; i < count; i++) {
    const int32_t root = MarkersView_groupRoot(parents, i);
    if (members[root]++ == 0) {
      sums[root] = Vec3_Zero();
      radii[root] = 0.f;
      nearest[root] = FLT_MAX;
    }
    sums[root] = Vec3_Add(sums[root], markers[i].center);
    radii[root] = Maxf(radii[root], markers[i].radius);
    nearest[root] = Minf(nearest[root], distances[i]);
  }

  int32_t grouped = 0;

  for (int32_t i = 0; i < count; i++) {
    if (parents[i] != i) {
      continue;
    }

    CGameMarker marker = markers[i];
    float distance = distances[i];

    if (members[i] > 1) {
      Str_Copy(marker.name, MarkersView_groupName(&marker, members[i]), sizeof(marker.name));
      marker.center = Vec3_Scale(sums[i], 1.f / members[i]);
      marker.radius = radii[i];
      distance = nearest[i];
    }

    markers[grouped] = marker;
    distances[grouped] = distance;
    grouped++;
  }

  return grouped;
}

/**
 * @brief Draws the label in the color of friend or foe, or the enemy's for a hostile thing of no team,
 * or, for a thing of no team, in the stylesheet's.
 */
static void MarkersView_color(MarkersView *self, int32_t i, const CGameMarker *marker) {

  SDL_Color tint = self->sides.enemy;
  const bool tinted = Cg_SideColor(marker->team, &self->sides, &tint) || marker->hostile;

  if (tinted == self->tinted[i] && (!tinted || !memcmp(&tint, &self->tints[i], sizeof(tint)))) {
    return;
  }

  self->tinted[i] = tinted;
  self->tints[i] = tint;

  // the color is the text's, not the label's
  View *text = (View *) self->labels[i]->text;

  if (tinted) {
    $(text->style, addColorAttribute, "color", &tint);
  } else {
    $(text->style, removeAttribute, "color");
  }

  $(text, invalidateStyle);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void MarkersView_updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  MarkersView *this = (MarkersView *) self;

  const bool show = data && cg_markers->integer && (((const ClientFrame *) data)->ps.stats[STAT_REALISM] & REALISM_ICONS);

  CGameMarker markers[CG_MAX_MARKERS];
  int32_t count = 0;

  if (show) {
    MarkersView_findPlaces(this);

    memcpy(markers, this->places, this->numPlaces * sizeof(CGameMarker));
    count = Cg_FindThings((const ClientFrame *) data, markers, this->numPlaces, false);
  }

  // the screen, whose middle the bearings are from, and within its padding, where a marker stands
  const SDL_Size size = $(self, size);
  const SDL_Rect region = $(self, bounds);

  float distances[CG_MAX_MARKERS];
  for (int32_t i = 0; i < count; i++) {
    distances[i] = Vec3_Distance(markers[i].center, cgi.view->origin);
  }

  count = MarkersView_group(this, markers, distances, count, size, region);

  for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {

    if (i >= count) {
      if (this->labels[i]) {
        $((View *) this->labels[i], setVisibility, ViewVisibilityHidden);
      }
      continue;
    }

    if (!this->labels[i]) {
      this->labels[i] = $(alloc(Label), initWithText, "", NULL);
      $((View *) this->labels[i], addClassName, "marker");
      $(self, addSubview, (View *) this->labels[i]);
      release(this->labels[i]);
    }

    Label *label = this->labels[i];
    const CGameMarker *marker = &markers[i];

    const char *text = va("%s %s", marker->name, MarkersView_distance(distances[i]));
    if (Str_Compare(text, this->texts[i])) {
      Str_Copy(this->texts[i], text, sizeof(this->texts[i]));
      $(label->text, setText, text);
    }

    MarkersView_color(this, i, marker);

    $((View *) label, setVisibility, ViewVisibilityVisible);

    // the label stands with its foot on the point, centered on it, and wholly within the region, by its
    // frame, which is within the view's padding
    const SDL_FPoint point = MarkersView_project(this, marker->center, marker->radius, size, region);
    const SDL_Size labelSize = $((View *) label, size);

    this->points[i] = (SDL_Point) {
      .x = Clampf(point.x - labelSize.w * .5f - region.x, 0.f, Maxf(0.f, region.w - labelSize.w)),
      .y = Clampf(point.y - labelSize.h - region.y, 0.f, Maxf(0.f, region.h - labelSize.h)),
    };
  }

  self->needsLayout = true;
}

/**
 * @see View::applyStyle(View *, const Style *)
 */
static void MarkersView_applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  MarkersView *this = (MarkersView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("x-aces-marker-gap", InletTypeInteger, &this->gap, NULL)
  );

  $(self, bind, inlets, style->attributes);

  Cg_BindSideColors(self, style, &this->sides);
}

/**
 * @see View::layoutSubviews(View *)
 */
static void MarkersView_layoutSubviews(View *self) {

  super(View, self, layoutSubviews);

  const MarkersView *this = (MarkersView *) self;

  for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {
    if (this->labels[i]) {
      ((View *) this->labels[i])->frame.x = this->points[i].x;
      ((View *) this->labels[i])->frame.y = this->points[i].y;
    }
  }
}

/**
 * @see Class::initialize(Class *)
 */
static void MarkersView_initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->applyStyle = MarkersView_applyStyle;
  ((ViewInterface *) clazz->interface)->updateBindings = MarkersView_updateBindings;
  ((ViewInterface *) clazz->interface)->layoutSubviews = MarkersView_layoutSubviews;
}

/**
 * @fn Class *MarkersView::_MarkersView(void)
 * @memberof MarkersView
 */
Class *_MarkersView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "MarkersView",
      .superclass = _View(),
      .instanceSize = sizeof(MarkersView),
      .interfaceSize = sizeof(MarkersViewInterface),
      .initialize = MarkersView_initialize,
    });
  });

  return clazz;
}

#undef _Class

/**
 * @brief The ranges, in metres of its height, at which the chart in flight follows the aircraft, nearest
 * first, which cg_chartZoom picks among; the last, 0, is as far out as the chart fills its sheet, to which
 * the others are held too. And the nearest range that the pointer zooms the chart on the spawn menu to.
 */
static const float chartRanges[] = { 2500.f, 5000.f, 10000.f, 0.f };
#define CG_CHART_NEAREST 1000.f

/**
 * @brief How far, in points, a thing may be beyond the sheet's edge and still have its icon drawn, so
 * that an icon on the edge is cut by it rather than vanishing.
 */
#define CG_CHART_MARGIN 24

/**
 * @brief How far, in points, the pointer may move while it is pressed on the spawn menu's chart, and
 * still choose the place it is on, rather than drag the chart.
 */
#define CG_CHART_CLICK 6.f

/**
 * @brief The chart's icons, which are put in the HUD's icon atlas as a level loads. The HUD builds the
 * atlas anew with an icon as it first draws one, but the spawn menu draws its chart before the HUD
 * draws a frame, and while it is up the HUD does not draw.
 */
static const char *chartIcons[] = {
  "pics/chart/roundel", "pics/chart/cross", "pics/chart/balloon", "pics/chart/aircraft", "pics/chart/airstart"
};

/**
 * @brief Shows or hides the chart in flight, which the server may forbid.
 */
static void Cg_Chart_f(void) {
  cgi.SetCvarInteger(cg_chart->name, !cg_chart->integer);
}

/**
 * @brief Zooms the chart in flight in or out by a step.
 */
static void Cg_ChartZoom(int32_t step) {
  const int32_t zoom = Clampf(cg_chartZoom->integer + step, 0, lengthof(chartRanges) - 1);
  cgi.SetCvarInteger(cg_chartZoom->name, zoom);
}

static void Cg_ChartZoomIn_f(void) {
  Cg_ChartZoom(-1);
}

static void Cg_ChartZoomOut_f(void) {
  Cg_ChartZoom(1);
}

Class *_ChartView(void);

#define _Class _ChartView

/**
 * @brief The chart: the level's, `maps/<map>-chart.jpg`, which `terrainfu chart` draws, and on it
 * the level's places, named, its aerodromes with their sides' marks, and its balloons and its aircraft,
 * the player's own in white and the rest in the colors of friend or foe, each aircraft turned to its
 * heading. Its labels and its icons are drawn at their own size, which its stylesheet sets, so that they
 * read at any zoom. Other aircraft and the balloons are shown only where the server allows the markers.
 *
 * In flight, it stands at the foot of the left of the screen, above the instruments, in the chart's own
 * proportion and as tall as cg_chartSize's share of the screen, as translucent as cg_chartAlpha makes it,
 * and follows the aircraft at the range that cg_chartZoom picks. It is hidden in flight when the level
 * has no chart, or the server forbids it.
 *
 * On the spawn menu, configured in JSON as `fullscreen`, it fills its bounds, and the pointer drags it and
 * its wheel zooms it. In team play, it offers the places to spawn at, the sides' aerodromes and their
 * groups of air starts, which the pointer chooses, and which choose the pilot's side. Where the level has
 * no chart, or the server forbids it, it is a blank sheet, of the level's extent, on which the places to
 * spawn at stand alone.
 * @extends View
 */
typedef struct ChartViewInterface ChartViewInterface;

typedef struct {
  View view;
  ChartViewInterface *interface[0];

  /**
   * @brief True if it fills the screen and the pointer moves it, as on the spawn menu.
   */
  bool fullscreen;

  /**
   * @brief The sheet, the rectangle the chart is drawn in, which holds the chart, and the icons and
   * the labels over it; and the chart, which draws the region of the image that the sheet shows.
   */
  View *sheet;
  ImageView *chart;

  /**
   * @brief The level the chart was loaded for, by its BSP's name, whether there is a chart, and the world
   * rectangle it spans, from its least x and y to its most.
   */
  char level[MAX_QPATH];
  bool loaded;
  float bounds[4];

  /**
   * @brief The level's places.
   */
  CGameMarker places[CG_MAX_PLACES];
  int32_t numPlaces;

  /**
   * @brief The world point at the middle of the sheet, the range of its height, in metres, the widest
   * range at which the chart still fills the sheet, and its scale, in points to a metre, as it was last
   * drawn; and whether the pointer is pressed on it, and how far it has moved since, in points.
   */
  float x, y, range, fill, scale;
  bool pressed;
  float moved;

  /**
   * @brief The places to spawn at, on the spawn menu, as they were last drawn, by their icons and their
   * labels, which the pointer chooses among.
   */
  const CGameSpawnPlace *spawnPlaces[CG_MAX_SPAWN_PLACES];
  View *spawnIcons[CG_MAX_SPAWN_PLACES];
  View *spawnLabels[CG_MAX_SPAWN_PLACES];
  int32_t numSpawnPlaces;

  /**
   * @brief The icons and the labels, all made at once, which are taken in order, as many as are needed,
   * each frame.
   */
  ImageView *icons[CG_MAX_MARKERS];
  Label *labels[CG_MAX_MARKERS];
  int32_t numIcons, numLabels;

  /**
   * @brief The colors of friend and foe, from the stylesheet.
   */
  CGameSideColors sides;
} ChartView;

struct ChartViewInterface {
  ViewInterface viewInterface;
};

/**
 * @brief Loads the chart of the level, and finds its places, when the level changes.
 */
static void ChartView_load(ChartView *self) {

  // a level is loaded once its entities are, and its name is known: the view is first bound as it loads
  const CollisionBsp *bsp = cgi.Bsp();
  const char *level = cgi.ConfigString(CS_BSP);

  if (!bsp || !bsp->numEntities || !*level || !Str_Compare(level, self->level)) {
    return;
  }

  Str_Copy(self->level, level, sizeof(self->level));
  self->loaded = false;
  self->numPlaces = 0;

  $(self->chart, setImage, NULL);

  self->numPlaces = Cg_FindPlaces(self->places, CG_MAX_PLACES);

  // the world rectangle the chart spans, which the map's build writes into its worldspawn; or for a level
  // with none, its extent, for the blank sheet of the spawn menu
  const char *bounds = NULL;
  for (int32_t i = 0; i < bsp->numEntities && !bounds; i++) {
    if (!Str_Compare(cgi.EntityValue(bsp->entities[i], "classname")->string, "worldspawn")) {
      bounds = cgi.EntityValue(bsp->entities[i], "chart_bounds")->string;
    }
  }

  float *b = self->bounds;
  if (!bounds || sscanf(bounds, "%f %f %f %f", &b[0], &b[1], &b[2], &b[3]) != 4 || b[2] <= b[0] || b[3] <= b[1]) {
    const Box3 world = bsp->models[0].bounds;
    b[0] = world.mins.x;
    b[1] = world.mins.y;
    b[2] = world.maxs.x;
    b[3] = world.maxs.y;

    if (b[2] <= b[0] || b[3] <= b[1]) {
      return;
    }
  } else {
    char name[MAX_QPATH], path[MAX_QPATH];
    StripExtension(level, name, sizeof(name));
    Str_Format(path, sizeof(path), "%s-chart.jpg", name);

    if (cgi.StatFile(path, NULL)) {
      Image *image = $$(Image, imageWithResourceName, path, 1.f);
      if (image) {
        $(self->chart, setImage, image);
        release(image);
      } else {
        Cg_Warn("Failed to load %s\n", path);
      }
    }
  }

  self->loaded = true;

  for (size_t i = 0; i < lengthof(chartIcons); i++) {
    Cg_HudImage(chartIcons[i]);
  }

  if (cgameHudViewController && cgameHudViewController->atlasDirty) {
    $(cgameHudViewController, warm);
  }

  // the spawn menu's chart starts zoomed out as far as the chart fills it, which its first drawing finds
  self->x = (b[0] + b[2]) * .5f;
  self->y = (b[1] + b[3]) * .5f;
  self->range = 0.f;
}

/**
 * @return The next of the icons, showing the image, tinted and turned as given.
 */
static ImageView *ChartView_icon(ChartView *self, const char *name, const char *className, const SDL_Color *color, float rotation) {

  if (self->numIcons == CG_MAX_MARKERS) {
    return NULL;
  }

  ImageView *icon = self->icons[self->numIcons++];

  Image *image = (Image *) Cg_HudImage(name);
  if (icon->image != image) {
    $(icon, setImage, image);
  }

  // what kind of icon it is styles its size
  View *view = (View *) icon;
  if (!$(view, hasClassName, className)) {
    $(view, removeClassName, "mark");
    $(view, removeClassName, "thing");
    $(view, removeClassName, "formation");
    $(view, addClassName, className);
    $(view, invalidateStyle);
  }

  icon->color = *color;
  icon->rotation = rotation;

  $(view, setVisibility, ViewVisibilityVisible);
  return icon;
}

/**
 * @brief Gives the view the class, or takes it away, restyling it if that changes it.
 */
static void ChartView_setClassName(View *view, const char *className, bool on) {

  if (on != $(view, hasClassName, className)) {
    if (on) {
      $(view, addClassName, className);
    } else {
      $(view, removeClassName, className);
    }
    $(view, invalidateStyle);
  }
}

/**
 * @return The next of the labels, showing the text, of the class given; and of a place to spawn at, if
 * it is one, and chosen, if it is.
 * @remarks A label is a Label, a wash about its Text, and not a bare Text, because a Text discards its
 * padding: Text::sizeThatFits returns the glyph size alone.
 */
static Label *ChartView_label(ChartView *self, const char *text, const char *className, bool spawn, bool selected) {

  if (self->numLabels == CG_MAX_MARKERS) {
    return NULL;
  }

  Label *label = self->labels[self->numLabels++];

  // what kind of label it is styles it, and transforms its text, so a change of kind sets the text anew
  View *view = (View *) label;
  if (!$(view, hasClassName, className)) {
    $(view, removeClassName, "aerodrome");
    $(view, removeClassName, "landmark");
    $(view, removeClassName, "airStart");
    $(view, addClassName, className);
    $(view, invalidateStyle);
    $(label->text, setText, NULL);
  }

  ChartView_setClassName(view, "spawn", spawn);
  ChartView_setClassName(view, "selected", selected);

  if (!label->text->text || Str_Compare(label->text->text, text)) {
    $(label->text, setText, text);
  }

  // sized now, about its text and within its padding, as it is placed by its size this frame
  $(view, sizeToFit);

  $(view, setVisibility, ViewVisibilityVisible);
  return label;
}

/**
 * @return The place to spawn at of the name, an aerodrome's, or `NULL`.
 */
static const CGameSpawnPlace *ChartView_aerodrome(const char *name) {

  int32_t count;
  const CGameSpawnPlace *places = Cg_SpawnPlaces(&count);

  for (int32_t i = 0; i < count; i++) {
    if (!places[i].air && !Str_Compare(places[i].name, name)) {
      return &places[i];
    }
  }

  return NULL;
}

/**
 * @brief Offers the place to spawn at, by its icon and its label, to the pointer.
 */
static void ChartView_offer(ChartView *self, const CGameSpawnPlace *place, ImageView *icon, Label *label) {

  if (self->numSpawnPlaces < CG_MAX_SPAWN_PLACES) {
    self->spawnPlaces[self->numSpawnPlaces] = place;
    self->spawnIcons[self->numSpawnPlaces] = (View *) icon;
    self->spawnLabels[self->numSpawnPlaces] = (View *) label;
    self->numSpawnPlaces++;
  }
}

/**
 * @brief Centers the view on the point of the sheet, or with its top on it, for a label under an icon.
 */
static void ChartView_place(View *view, float x, float y, bool below) {
  const SDL_Size size = $(view, size);
  view->frame.x = x - size.w * .5f;
  view->frame.y = below ? y : y - size.h * .5f;
}

/**
 * @see View::awakeWithDictionary(View *, const Dictionary *)
 */
static void ChartView_awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  ChartView *this = (ChartView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("fullscreen", InletTypeBool, &this->fullscreen, NULL)
  );

  $(self, bind, inlets, dictionary);
}

/**
 * @see View::applyStyle(View *, const Style *)
 */
static void ChartView_applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  Cg_BindSideColors(self, style, &((ChartView *) self)->sides);
}

/**
 * @see View::init(View *)
 */
static View *ChartView_init(View *self) {

  self = super(View, self, initWithFrame, NULL);
  if (self) {
    ChartView *this = (ChartView *) self;

    this->sheet = $(alloc(View), initWithFrame, NULL);
    $(this->sheet, addClassName, "sheet");
    $(self, addSubview, this->sheet);
    release(this->sheet);

    this->chart = $(alloc(ImageView), initWithImage, NULL);
    this->chart->mipmaps = true;
    $((View *) this->chart, addClassName, "chart");
    $(this->sheet, addSubview, (View *) this->chart);
    release(this->chart);

    // the icons and the labels are all made at once, and hidden until they are needed: the hierarchy
    // is not changed as it is drawn
    for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {
      this->icons[i] = $(alloc(ImageView), initWithImage, NULL);
      $((View *) this->icons[i], addClassName, "icon");
      $((View *) this->icons[i], setVisibility, ViewVisibilityHidden);
      $(this->sheet, addSubview, (View *) this->icons[i]);
      release(this->icons[i]);
    }

    for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {
      this->labels[i] = $(alloc(Label), initWithText, NULL, NULL);
      $((View *) this->labels[i], addClassName, "label");
      $((View *) this->labels[i], setVisibility, ViewVisibilityHidden);
      $(this->sheet, addSubview, (View *) this->labels[i]);
      release(this->labels[i]);
    }

    self->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/hud/aces/chart.css");
  }

  return self;
}

/**
 * @brief Draws the chart: the region of it that the sheet shows, and the icons and the labels of
 * what is on it, where they are this frame.
 * @see View::render(View *, Renderer *)
 */
static void ChartView_render(View *self, Renderer *renderer) {

  ChartView *this = (ChartView *) self;

  if (!this->loaded) {
    super(View, self, render, renderer);
    return;
  }

  const SDL_Size size = $(self, size);
  const float *b = this->bounds;

  // the sheet: the screen, on the spawn menu; or in flight, at the foot of the left of the bounds, which
  // the stylesheet keeps above the instruments, as tall as cg_chartSize's share of the screen, and in the
  // chart's own proportion, so that the whole chart fills it, and the aircraft is as far from the edge
  // of the sheet ahead as it is abeam
  const SDL_Rect bounds = $(self, bounds);

  SDL_Rect sheet = MakeRect(0, 0, bounds.w, bounds.h);
  if (!this->fullscreen) {
    const float h = Minf(Clampf(cg_chartSize->value, .1f, 1.f) * size.h, bounds.h);
    const float w = Minf(h * (b[2] - b[0]) / (b[3] - b[1]), bounds.w);
    sheet = MakeRect(0, bounds.h - h, w, h);
  }

  this->sheet->frame = sheet;

  // the chart in flight is as translucent as the pilot likes, so that it hides little of the world
  this->sheet->alpha = this->fullscreen ? 1.f : Clampf(cg_chartAlpha->value, 0.f, 1.f);

  // the widest range, of the sheet's height, at which the chart still fills the sheet, both ways: as
  // wide as the chart, on a sheet wider than it is, which a screen is; and no wider than that, so that
  // the sheet is never barred with the paper beyond the chart's edges
  const float fill = Minf(b[3] - b[1], (b[2] - b[0]) * sheet.h / (float) Maxi(sheet.w, 1));
  this->fill = fill;

  // what it shows: on the spawn menu, where the pointer has moved it; in flight, around the aircraft, at
  // the range picked; and the chart kept under the sheet wherever it is larger than the sheet's view
  float x, y, range;
  if (this->fullscreen) {
    x = this->x;
    y = this->y;
    range = this->range > 0.f ? Minf(this->range, fill) : fill;
  } else {
    const int32_t zoom = Clampf(cg_chartZoom->integer, 0, lengthof(chartRanges) - 1);
    x = cgi.view->origin.x;
    y = cgi.view->origin.y;
    range = chartRanges[zoom] ? Minf(chartRanges[zoom], fill) : fill;
  }

  const float scale = sheet.h / range;
  const float halfWidth = sheet.w / scale * .5f, halfHeight = sheet.h / scale * .5f;

  x = b[2] - b[0] > 2.f * halfWidth ? Clampf(x, b[0] + halfWidth, b[2] - halfWidth) : (b[0] + b[2]) * .5f;
  y = b[3] - b[1] > 2.f * halfHeight ? Clampf(y, b[1] + halfHeight, b[3] - halfHeight) : (b[1] + b[3]) * .5f;

  this->x = x;
  this->y = y;
  this->range = range;
  this->scale = scale;

  // the chart's rectangle on the sheet, cut to it, and the region of the image beneath that, where the
  // server allows the chart; else the sheet is blank
  const bool charted = cgi.client->frame.ps.stats[STAT_REALISM] & REALISM_CHART;

  const float left = (b[0] - x) * scale + sheet.w * .5f, top = (y - b[3]) * scale + sheet.h * .5f;
  const float width = (b[2] - b[0]) * scale, height = (b[3] - b[1]) * scale;

  const float x0 = Maxf(left, 0.f), y0 = Maxf(top, 0.f);
  const float x1 = Minf(left + width, sheet.w), y1 = Minf(top + height, sheet.h);

  if (charted && this->chart->image && x1 > x0 && y1 > y0) {
    const SDL_Surface *surface = this->chart->image->surface;

    ((View *) this->chart)->frame = MakeRect(x0, y0, x1 - x0, y1 - y0);
    this->chart->region = MakeRect((x0 - left) / width * surface->w, (y0 - top) / height * surface->h,
                                   (x1 - x0) / width * surface->w, (y1 - y0) / height * surface->h);
  } else {
    ((View *) this->chart)->frame = MakeRect(0, 0, 0, 0);
  }

  // what is on it: the places, and the balloons and the aircraft, the player's own always; and on the
  // spawn menu, in team play, the places to spawn at, which the pointer chooses among
  CGameMarker markers[CG_MAX_MARKERS];
  memcpy(markers, this->places, this->numPlaces * sizeof(CGameMarker));
  const int32_t count = Cg_FindThings(&cgi.client->frame, markers, this->numPlaces, true);

  const bool things = charted && (cgi.client->frame.ps.stats[STAT_REALISM] & REALISM_ICONS);
  const SDL_Color white = Colors.White;

  const bool offers = this->fullscreen && cgameState.numTeams;
  const CGameSpawnPlace *chosen = offers ? Cg_ChosenSpawnPlace() : NULL;

  this->numIcons = this->numLabels = this->numSpawnPlaces = 0;

  for (int32_t i = 0; i < count; i++) {
    const CGameMarker *marker = &markers[i];

    const float px = (marker->center.x - x) * scale + sheet.w * .5f;
    const float py = (y - marker->center.y) * scale + sheet.h * .5f;

    if (px < -CG_CHART_MARGIN || px > sheet.w + CG_CHART_MARGIN || py < -CG_CHART_MARGIN || py > sheet.h + CG_CHART_MARGIN) {
      continue;
    }

    SDL_Color color = white;
    if (!marker->self && !Cg_SideColor(marker->team, &this->sides, &color) && marker->hostile) {
      color = this->sides.enemy;
    }

    switch (marker->kind) {
      case CG_MARKER_PLACE: {
        const CGameSpawnPlace *spawn = offers ? ChartView_aerodrome(marker->name) : NULL;
        if (marker->team || spawn) {
          // an aerodrome, with its side's mark, and its name beneath
          const bool entente = spawn ? spawn->team == TEAM_RED : marker->team == &cgameState.teams[0];
          ImageView *icon = ChartView_icon(this, entente ? "pics/chart/roundel" : "pics/chart/cross", "mark", &white, 0.f);
          if (icon) {
            ChartView_place((View *) icon, px, py, false);
            Label *label = ChartView_label(this, marker->name, "aerodrome", spawn != NULL, spawn && spawn == chosen);
            if (label) {
              ChartView_place((View *) label, px, py + $((View *) icon, size).h * .5f, true);
              if (spawn) {
                ChartView_offer(this, spawn, icon, label);
              }
            }
          }
        } else if (charted) {
          Label *label = ChartView_label(this, marker->name, "landmark", false, false);
          if (label) {
            ChartView_place((View *) label, px, py, false);
          }
        }
      }
        break;

      case CG_MARKER_BALLOON:
        if (things) {
          ImageView *icon = ChartView_icon(this, "pics/chart/balloon", "thing", &color, 0.f);
          if (icon) {
            ChartView_place((View *) icon, px, py, false);
          }
        }
        break;

      case CG_MARKER_AIRCRAFT:
        if (things || marker->self) {
          // its icon points north, and a yaw of 90 degrees is north
          ImageView *icon = ChartView_icon(this, "pics/chart/aircraft", "thing", &color, 90.f - marker->yaw);
          if (icon) {
            ChartView_place((View *) icon, px, py, false);
          }
        }
        break;
    }
  }

  // the sides' groups of air starts, each a vic of aircraft in the color of friend or foe, and labelled
  if (offers) {
    int32_t numPlaces;
    const CGameSpawnPlace *places = Cg_SpawnPlaces(&numPlaces);

    for (int32_t i = 0; i < numPlaces; i++) {
      const CGameSpawnPlace *place = &places[i];
      if (!place->air) {
        continue;
      }

      const float px = (place->center.x - x) * scale + sheet.w * .5f;
      const float py = (y - place->center.y) * scale + sheet.h * .5f;

      if (px < -CG_CHART_MARGIN || px > sheet.w + CG_CHART_MARGIN || py < -CG_CHART_MARGIN || py > sheet.h + CG_CHART_MARGIN) {
        continue;
      }

      SDL_Color color = white;
      for (int32_t t = 0; t < cgameState.numTeams; t++) {
        if (cgameState.teams[t].id == place->team) {
          Cg_SideColor(&cgameState.teams[t], &this->sides, &color);
        }
      }

      ImageView *icon = ChartView_icon(this, "pics/chart/airstart", "formation", &color, 0.f);
      if (icon) {
        ChartView_place((View *) icon, px, py, false);
        Label *label = ChartView_label(this, place->name, "airStart", true, place == chosen);
        if (label) {
          ChartView_place((View *) label, px, py + $((View *) icon, size).h * .5f, true);
          ChartView_offer(this, place, icon, label);
        }
      }
    }
  }

  for (int32_t i = this->numIcons; i < CG_MAX_MARKERS; i++) {
    $((View *) this->icons[i], setVisibility, ViewVisibilityHidden);
  }

  for (int32_t i = this->numLabels; i < CG_MAX_MARKERS; i++) {
    $((View *) this->labels[i], setVisibility, ViewVisibilityHidden);
  }

  super(View, self, render, renderer);
}

/**
 * @brief Chooses the place to spawn at whose icon or label is at the point, if any is.
 */
static void ChartView_choose(ChartView *self, const SDL_Point *point) {

  for (int32_t i = 0; i < self->numSpawnPlaces; i++) {
    if ($(self->spawnIcons[i], containsPoint, point) || $(self->spawnLabels[i], containsPoint, point)) {
      Cg_ChooseSpawnPlace(self->spawnPlaces[i]);
      return;
    }
  }
}

/**
 * @brief On the spawn menu, the pointer drags the chart, and its wheel zooms it; and a press that does
 * not drag it chooses the place to spawn at that it is on.
 * @see View::respondToEvent(View *, const SDL_Event *)
 */
static bool ChartView_respondToEvent(View *self, const SDL_Event *event) {

  ChartView *this = (ChartView *) self;

  if (this->fullscreen && this->loaded && this->scale > 0.f) {
    switch (event->type) {
      case SDL_EVENT_MOUSE_BUTTON_DOWN:
        if (event->button.button == SDL_BUTTON_LEFT) {
          const SDL_Point point = MakePoint(event->button.x, event->button.y);
          this->pressed = $(this->sheet, containsPoint, &point);
          this->moved = 0.f;
        }
        break;
      case SDL_EVENT_MOUSE_BUTTON_UP:
        if (this->pressed && event->button.button == SDL_BUTTON_LEFT) {
          this->pressed = false;
          if (this->moved < CG_CHART_CLICK) {
            const SDL_Point point = MakePoint(event->button.x, event->button.y);
            ChartView_choose(this, &point);
            return true;
          }
        }
        break;
      case SDL_EVENT_MOUSE_MOTION:
        if (this->pressed) {
          this->moved += fabsf(event->motion.xrel) + fabsf(event->motion.yrel);
          this->x -= event->motion.xrel / this->scale;
          this->y += event->motion.yrel / this->scale;
          return true;
        }
        break;
      case SDL_EVENT_MOUSE_WHEEL:
        this->range = Clampf(this->range * powf(.85f, event->wheel.y), Minf(CG_CHART_NEAREST, this->fill), this->fill);
        return true;
      default:
        break;
    }
  }

  return super(View, self, respondToEvent, event);
}

/**
 * @brief Loads the level's chart, and shows it where it may be shown.
 * @see View::updateBindings(View *, ident)
 */
static void ChartView_updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  ChartView *this = (ChartView *) self;

  ChartView_load(this);

  // in flight, the chart, where there is one and it is allowed; on the spawn menu, the sheet, always
  const bool allowed = cgi.client->frame.ps.stats[STAT_REALISM] & REALISM_CHART;
  const bool charted = allowed && this->chart->image;
  const bool shown = this->loaded && (this->fullscreen || (charted && data && cg_chart->integer));

  $(self, setVisibility, shown ? ViewVisibilityVisible : ViewVisibilityHidden);
}

/**
 * @see Class::initialize(Class *)
 */
static void ChartView_initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->applyStyle = ChartView_applyStyle;
  ((ViewInterface *) clazz->interface)->awakeWithDictionary = ChartView_awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = ChartView_init;
  ((ViewInterface *) clazz->interface)->render = ChartView_render;
  ((ViewInterface *) clazz->interface)->respondToEvent = ChartView_respondToEvent;
  ((ViewInterface *) clazz->interface)->updateBindings = ChartView_updateBindings;
}

/**
 * @fn Class *ChartView::_ChartView(void)
 * @memberof ChartView
 */
Class *_ChartView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "ChartView",
      .superclass = _View(),
      .instanceSize = sizeof(ChartView),
      .interfaceSize = sizeof(ChartViewInterface),
      .initialize = ChartView_initialize,
    });
  });

  return clazz;
}

#undef _Class

/**
 * @brief Moves a lever by the delta, taking it from its automatic setting for the rest of the flight.
 */
static void Cg_MoveLever(float *lever, bool *manual, float delta, const char *name) {

  *manual = true;
  *lever = Clampf(*lever + delta, 0.f, 1.f);

  cgi.Print("%s %d%%\n", name, (int32_t) lroundf(*lever * 100.f));
}

/**
 * @return True if our aircraft's engine has a mixture lever to work. Where its carburettor sets its
 * own, the pilot is told so, and the lever does nothing.
 */
static bool Cg_HasMixtureLever(void) {

  const PMoveAircraft *a = Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT]);

  if (a->autoMixture) {
    cgi.Print("The %s's mixture is automatic\n", a->title);
    return false;
  }

  return true;
}

/**
 * @brief Richens the mixture, if the engine has a lever for it.
 */
static void Cg_MixtureUp_f(void) {
  if (Cg_HasMixtureLever()) {
    Cg_MoveLever(&module.controls.mixture, &module.manualMixture, CG_LEVER_STEP, "Mixture");
  }
}

/**
 * @brief Leans the mixture, if the engine has a lever for it.
 */
static void Cg_MixtureDown_f(void) {
  if (Cg_HasMixtureLever()) {
    Cg_MoveLever(&module.controls.mixture, &module.manualMixture, -CG_LEVER_STEP, "Mixture");
  }
}

/**
 * @return True if our aircraft's engine is water-cooled, and so has a radiator: a rotary's, and a
 * counter-rotary's, cylinders are cooled by the air they spin through, and have none to work.
 */
static bool Cg_HasRadiator(void) {
  return Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT])->engine == PM_ENGINE_INLINE;
}

/**
 * @brief Opens the radiator, if the engine has one.
 */
static void Cg_RadiatorUp_f(void) {
  if (Cg_HasRadiator()) {
    Cg_MoveLever(&module.controls.radiator, &module.manualRadiator, CG_LEVER_STEP, "Radiator");
  }
}

/**
 * @brief Closes the radiator, if the engine has one.
 */
static void Cg_RadiatorDown_f(void) {
  if (Cg_HasRadiator()) {
    Cg_MoveLever(&module.controls.radiator, &module.manualRadiator, -CG_LEVER_STEP, "Radiator");
  }
}

/**
 * @brief Gives the mixture back to its automatic setting, or takes it from it where it is, if the
 * engine has a lever for it.
 */
static void Cg_AutoMixture_f(void) {

  if (!Cg_HasMixtureLever()) {
    return;
  }

  if (!Cg_Allows(REALISM_AUTO_MIXTURE)) {
    cgi.Print("The server does not allow the automatic mixture\n");
    return;
  }

  module.manualMixture = !module.manualMixture;

  cgi.Print("Automatic mixture %s\n", module.manualMixture ? "released" : "engaged");
}

/**
 * @brief Gives the radiator back to its automatic setting, or takes it from it where it is, if the
 * engine has one.
 */
static void Cg_AutoRadiator_f(void) {

  if (!Cg_HasRadiator()) {
    return;
  }

  if (!Cg_Allows(REALISM_AUTO_RADIATOR)) {
    cgi.Print("The server does not allow the automatic radiator\n");
    return;
  }

  module.manualRadiator = !module.manualRadiator;

  cgi.Print("Automatic radiator %s\n", module.manualRadiator ? "released" : "engaged");
}

/**
 * @brief Moves the pilot's seat by the step along the aircraft's axes, as far as CG_SEAT_RANGE from
 * where the model seats them, and keeps it for the next flight in this aircraft.
 */
static void Cg_MoveSeat(const Vec3 step) {

  module.seat = Vec3_Clamp(Vec3_Add(module.seat, step), Vec3_Scale(Vec3_One(), -CG_SEAT_RANGE), Vec3_Scale(Vec3_One(), CG_SEAT_RANGE));

  const Cvar *var = Cg_SeatCvar();
  if (var) {
    cgi.SetCvarString(var->name, va("%.2f %.2f %.2f", module.seat.x, module.seat.y, module.seat.z));
  }

  cgi.Print("Seat %+.2f %+.2f %+.2f m\n", module.seat.x, module.seat.y, module.seat.z);
}

static void Cg_SeatUp_f(void) { Cg_MoveSeat(MakeVec3(0.f, 0.f, CG_SEAT_STEP)); }
static void Cg_SeatDown_f(void) { Cg_MoveSeat(MakeVec3(0.f, 0.f, -CG_SEAT_STEP)); }
static void Cg_SeatForward_f(void) { Cg_MoveSeat(MakeVec3(CG_SEAT_STEP, 0.f, 0.f)); }
static void Cg_SeatBack_f(void) { Cg_MoveSeat(MakeVec3(-CG_SEAT_STEP, 0.f, 0.f)); }
static void Cg_SeatLeft_f(void) { Cg_MoveSeat(MakeVec3(0.f, CG_SEAT_STEP, 0.f)); }
static void Cg_SeatRight_f(void) { Cg_MoveSeat(MakeVec3(0.f, -CG_SEAT_STEP, 0.f)); }

/**
 * @brief Switches the engine's magnetos on, so that the engine catches, standing or windmilling, if
 * it has fuel and is not wrecked; off, so that it stops; or over.
 */
static void Cg_EngineStart_f(void) { module.engineOff = false; }
static void Cg_EngineStop_f(void) { module.engineOff = true; }
static void Cg_EngineToggle_f(void) { module.engineOff = !module.engineOff; }

/**
 * @brief Presses and releases a rotary's blip switch, a circuit of its own, apart from the magnetos.
 */
static void Cg_BlipEngine_down_f(void) { cgi.KeyDown(&module.blip); }
static void Cg_BlipEngine_up_f(void) { cgi.KeyUp(&module.blip); }

/**
 * @brief Presses and releases the bomb release, and the flare pistol's trigger.
 */
static void Cg_Attack2_down_f(void) { cgi.KeyDown(&module.attack2); }
static void Cg_Attack2_up_f(void) { cgi.KeyUp(&module.attack2); }
static void Cg_Attack3_down_f(void) { cgi.KeyDown(&module.attack3); }
static void Cg_Attack3_up_f(void) { cgi.KeyUp(&module.attack3); }

/**
 * @brief Sets the bomb release and the flare pistol's trigger, in place of Quetoo's walk and hook,
 * whose bits they take. A press shorter than a command still fires once.
 */
static void Cg_EncodeButtons_Aces(PMoveCmd *cmd) {

  if (module.attack2.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_ATTACK2;
  }
  module.attack2.state &= ~BUTTON_STATE_DOWN;

  if (module.attack3.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_ATTACK3;

    // the flare pistol is aimed where the pilot looks, which only we know: the muzzle carries a point
    // CG_FLARE_AIM metres along the line of sight, a byte an axis, which is a third of a degree
    const Vec3 aim = Vec3_Scale(cgi.view->forward, CG_FLARE_AIM);
    cmd->muzzle = MakeVec3(roundf(aim.x), roundf(aim.y), roundf(aim.z));
  }
  module.attack3.state &= ~BUTTON_STATE_DOWN;
}

/**
 * @brief Binds the auto-level, the time scale, the mixture and radiator levers, the seat, the
 * ignition, the blip switch, the bombs and the flare pistol, to keys no Quetoo game binds: every
 * game shares one table of binds, and a default fills only a key still unbound, so a key both
 * wanted would be whichever's ran first.
 */
static void Cg_BindKeys_Aces(void) {

  cgi.BindDefault("shift+e", "engineToggle");
  cgi.BindDefault("b", "+blipEngine");
  cgi.BindDefault("x", "+attack2");
  cgi.BindDefault("f", "+attack3");
  cgi.BindDefault("l", "autoLevel");
  cgi.BindDefault("i", "markers");
  cgi.BindDefault("m", "chart");
  cgi.BindDefault("mouse wheel up", "chartZoomIn");
  cgi.BindDefault("mouse wheel down", "chartZoomOut");
  cgi.BindDefault("[", "timeScaleDown");
  cgi.BindDefault("]", "timeScaleUp");
  cgi.BindDefault("=", "mixtureUp");
  cgi.BindDefault("-", "mixtureDown");
  cgi.BindDefault("shift+=", "radiatorUp");
  cgi.BindDefault("shift+-", "radiatorDown");
  cgi.BindDefault("shift+m", "autoMixture");
  cgi.BindDefault("shift+r", "autoRadiator");
  cgi.BindDefault("PageUp", "seatUp");
  cgi.BindDefault("PageDown", "seatDown");
  cgi.BindDefault("Insert", "seatForward");
  cgi.BindDefault("Delete", "seatBack");

  previous.BindKeys();
}

/**
 * @brief ButtonDelegate for Finish Flight: asks the game to end the flight, and returns to it, where
 * the game's answer shows if it refuses. A practice match the menu paused resumes first, or the
 * paused server would drop the command.
 */
static void Cg_FinishFlight_didClick(Button *button) {

  Cg_Practice_Resume();

  cgi.Cbuf("finishFlight\n");

  cgi.SetKeyDest(KEY_GAME);
}

/**
 * @brief Offers Finish Flight in the main menu, which a pilot lands and stops to use.
 */
static void Cg_MainMenuDidLoad_Aces(MainViewController *mainMenu) {

  previous.MainMenuDidLoad(mainMenu);

  $(mainMenu, secondaryButton, "Finish Flight", &(const ButtonDelegate) {
    .didClick = Cg_FinishFlight_didClick,
    .self = mainMenu
  });
}

/**
 * @brief A pilot's controls are not a marine's: the Controls menu is the aces one.
 */
static Class *Cg_ControlsViewController_Aces(void) {
  return _FlightControlsViewController();
}

/**
 * @brief Installs the flight controls, the aircraft, and the cockpit and chase cameras.
 */
void Cg_Module_Init(void) {

  cgameUnitsPerMetre = 1.f;

  // an aircraft's engine carries far beyond a footstep's 52 m: full within 15 m, half at about
  // 400 m and silent at 800 m, so an enemy closing is heard and a distant furball is not a roar
  cgameSoundReference = 15.f;
  cgameSoundMax = 800.f;

  for (size_t i = 0; i < lengthof(defaults); i++) {
    const Cvar *var = cgi.GetCvar(defaults[i].name);
    if (var) {
      Str_Copy(defaults[i].engine, var->defaultString, sizeof(defaults[i].engine));
      cgi.SetCvarDefault(defaults[i].name, defaults[i].value);
    }
  }

  cg_stickCentering = cgi.AddCvar("cg_stickCentering", "0.4", CVAR_ARCHIVE, "The time, in seconds, in which the mouse stick eases most of the way back to the middle, or 0 to hold it where it is left.");
  cg_stickRange = cgi.AddCvar("cg_stickRange", "15", CVAR_ARCHIVE, "The mouse movement, in degrees of looking around, that deflects the stick fully.");

  // each aircraft's seat is named for its make and model, camel-cased: sopwith-camel, cg_seatSopwithCamel
  for (int32_t i = 0; i < Pm_NumAircraft() && i < CG_MAX_AIRCRAFT; i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    char name[MAX_QPATH] = "cg_seat";
    size_t len = strlen(name);
    bool upper = true;
    for (const char *c = a->name; *c && len < sizeof(name) - 1; c++) {
      if (*c == '-' || *c == ' ') {
        upper = true;
      } else {
        name[len++] = upper ? toupper(*c) : *c;
        upper = false;
      }
    }
    name[len] = '\0';

    cg_seats[i] = cgi.AddCvar(name, "0 0 0", CVAR_ARCHIVE, va("The pilot's seat in the %s, in metres forward, left and up from where its model seats them, as they last left it.", a->name));
  }

  // a user info value must not be empty: its info string would end in a backslash, which escapes the
  // quote that closes it on the connect command, and the server would read no user info at all
  cg_spawn = cgi.AddCvar("spawn", "any", CVAR_USER_INFO | CVAR_ARCHIVE, "Where to spawn in team play, which the spawn menu's chart chooses: the name of one of your side's aerodromes, to start on its field; air x y, to start in the group of air starts about that point; air, to start in any; or any, anywhere your side spawns.");
  cg_fuel = cgi.AddCvar("fuel", "100", CVAR_USER_INFO | CVAR_ARCHIVE, "The share of the aircraft's tank to spawn with, in percent. The server clamps it to what the tank holds.");
  cg_bombs = cgi.AddCvar("bombs", "-1", CVAR_USER_INFO | CVAR_ARCHIVE, "The bombs to spawn with, or -1 for as many as the aircraft carries. The server clamps it to what the aircraft carries.");

  cg_markers = cgi.AddCvar("cg_markers", "0", CVAR_ARCHIVE, "Whether to mark the aerodromes and other places on the screen, with their distances, if the server allows it.");

  cgi.AddCmd("markers", Cg_Markers_f, CMD_CGAME, "Show or hide the markers of the aerodromes and other places, with their distances.");

  cg_chart = cgi.AddCvar("cg_chart", "0", CVAR_ARCHIVE, "Whether to show the chart in flight, if the server allows it.");
  cg_chartAlpha = cgi.AddCvar("cg_chartAlpha", "0.66", CVAR_ARCHIVE, "The opacity of the chart in flight.");
  cg_chartSize = cgi.AddCvar("cg_chartSize", "0.4", CVAR_ARCHIVE,
                             "The height of the chart in flight, as a share of the screen's. Its width is in the chart's own proportion.");
  cg_chartZoom = cgi.AddCvar("cg_chartZoom", "1", CVAR_ARCHIVE,
                             "The range at which the chart in flight follows the aircraft: 0, 2.5 km, to 3, the whole chart.");

  cgi.AddCmd("chart", Cg_Chart_f, CMD_CGAME, "Show or hide the chart in flight.");
  cgi.AddCmd("chartZoomIn", Cg_ChartZoomIn_f, CMD_CGAME, "Zoom the chart in flight in, toward 2.5 km.");
  cgi.AddCmd("chartZoomOut", Cg_ChartZoomOut_f, CMD_CGAME, "Zoom the chart in flight out, toward the whole chart.");
  cgi.AddCmd("autoLevel", Cg_AutoLevel_f, CMD_CGAME, "Engage or release the auto-level, which rolls the wings level and holds the flight path level.");
  cgi.AddCmd("mixtureUp", Cg_MixtureUp_f, CMD_CGAME, "Richen the mixture, taking it from the automatic for this flight.");
  cgi.AddCmd("mixtureDown", Cg_MixtureDown_f, CMD_CGAME, "Lean the mixture, taking it from the automatic for this flight.");
  cgi.AddCmd("radiatorUp", Cg_RadiatorUp_f, CMD_CGAME, "Open the radiator, taking it from the automatic for this flight.");
  cgi.AddCmd("radiatorDown", Cg_RadiatorDown_f, CMD_CGAME, "Close the radiator, taking it from the automatic for this flight.");
  cgi.AddCmd("autoMixture", Cg_AutoMixture_f, CMD_CGAME, "Give the mixture back to its automatic setting, or take it from it where it is.");
  cgi.AddCmd("autoRadiator", Cg_AutoRadiator_f, CMD_CGAME, "Give the radiator back to its automatic setting, or take it from it where it is.");
  cgi.AddCmd("engineStart", Cg_EngineStart_f, CMD_CGAME, "Switch the engine's magnetos on.");
  cgi.AddCmd("engineStop", Cg_EngineStop_f, CMD_CGAME, "Switch the engine's magnetos off.");
  cgi.AddCmd("engineToggle", Cg_EngineToggle_f, CMD_CGAME, "Switch the engine's magnetos on or off.");
  cgi.AddCmd("+blipEngine", Cg_BlipEngine_down_f, CMD_CGAME, "Hold a rotary engine's blip switch, which interrupts its ignition while it is held.");
  cgi.AddCmd("-blipEngine", Cg_BlipEngine_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+attack2", Cg_Attack2_down_f, CMD_CGAME, "Release a bomb, one each press.");
  cgi.AddCmd("-attack2", Cg_Attack2_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+attack3", Cg_Attack3_down_f, CMD_CGAME, "Fire a signal flare, one each press.");
  cgi.AddCmd("-attack3", Cg_Attack3_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("seatUp", Cg_SeatUp_f, CMD_CGAME, "Raise the pilot's seat, and keep it there in this aircraft.");
  cgi.AddCmd("seatDown", Cg_SeatDown_f, CMD_CGAME, "Lower the pilot's seat, and keep it there in this aircraft.");
  cgi.AddCmd("seatForward", Cg_SeatForward_f, CMD_CGAME, "Move the pilot's seat forward, and keep it there in this aircraft.");
  cgi.AddCmd("seatBack", Cg_SeatBack_f, CMD_CGAME, "Move the pilot's seat back, and keep it there in this aircraft.");
  cgi.AddCmd("seatLeft", Cg_SeatLeft_f, CMD_CGAME, "Move the pilot's seat left, and keep it there in this aircraft.");
  cgi.AddCmd("seatRight", Cg_SeatRight_f, CMD_CGAME, "Move the pilot's seat right, and keep it there in this aircraft.");

  // Cg_Init runs each time the client game loads, and the module is not always
  // unloaded in between, so installing twice would point previous at ourselves.
  if (!installed) {
    installed = true;

    previous.Look = Cg_Look;
    Cg_Look = Cg_Look_Aces;

    previous.Move = Cg_Move;
    Cg_Move = Cg_Move_Aces;

    Cg_EncodeButtons = Cg_EncodeButtons_Aces;

    previous.AddEntity = Cg_AddEntity;
    Cg_AddEntity = Cg_AddEntity_Aces;

    previous.MediaDidLoad = Cg_MediaDidLoad;
    Cg_MediaDidLoad = Cg_MediaDidLoad_Aces;

    previous.UpdateThirdPerson = Cg_UpdateThirdPerson;
    Cg_UpdateThirdPerson = Cg_UpdateThirdPerson_Aces;

    previous.ParseServerCommand = Cg_ParseServerCommand;
    Cg_ParseServerCommand = Cg_ParseServerCommand_Aces;

    previous.ParseConfigString = Cg_ParseConfigString;
    Cg_ParseConfigString = Cg_ParseConfigString_Aces;

    previous.MoveCommandWillRun = Cg_MoveCommandWillRun;
    Cg_MoveCommandWillRun = Cg_MoveCommandWillRun_Aces;

    previous.SceneWillPopulate = Cg_SceneWillPopulate;
    Cg_SceneWillPopulate = Cg_SceneWillPopulate_Aces;

    previous.SceneDidPopulate = Cg_SceneDidPopulate;
    Cg_SceneDidPopulate = Cg_SceneDidPopulate_Aces;

    previous.UsePrediction = Cg_UsePrediction;
    Cg_UsePrediction = Cg_UsePrediction_Aces;

    previous.UpdateBob = Cg_UpdateBob;
    Cg_UpdateBob = Cg_UpdateBob_Aces;

    previous.PredictionDidComplete = Cg_PredictionDidComplete;
    Cg_PredictionDidComplete = Cg_PredictionDidComplete_Aces;

    previous.UpdateHeadPose = Cg_UpdateHeadPose;
    Cg_UpdateHeadPose = Cg_UpdateHeadPose_Aces;

    previous.ClipEntity = Cg_ClipEntity;
    Cg_ClipEntity = Cg_ClipEntity_Aces;

    previous.BindKeys = Cg_BindKeys;
    Cg_BindKeys = Cg_BindKeys_Aces;

    previous.MainMenuDidLoad = Cg_MainMenuDidLoad;
    Cg_MainMenuDidLoad = Cg_MainMenuDidLoad_Aces;

    Cg_ControlsViewController = Cg_ControlsViewController_Aces;
  }
}

/**
 * @brief Releases the respawn menu, and restores the engine's defaults that aces replaced.
 */
void Cg_Module_Shutdown(void) {

  module.respawn = release(module.respawn);
  module.respawnOpened = module.respawnShown = false;
  module.died = 0;

  for (size_t i = 0; i < lengthof(defaults); i++) {
    if (*defaults[i].engine) {
      cgi.RestoreCvarDefault(defaults[i].name, defaults[i].engine);
      *defaults[i].engine = '\0';
    }
  }
}
