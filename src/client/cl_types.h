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

#include <Objectively/PointerArray.h>

#include "net/net_types.h"
#include "renderer/r_types.h"
#include "sound/s_types.h"
#include "ui/ui_types.h"

typedef struct {
  /**
   * @brief The movement command.
   */
  PMoveCmd cmd;

  /**
   * @brief Simulation time when the command was sent.
   */
  uint32_t time;

  /**
   * @brief System time when the command was sent.
   */
  uint32_t timestamp;
  struct {

    /**
     * @brief The simulation time when prediction was run.
     */
    uint32_t time;

    /**
     * @brief The predicted origin for this command.
     */
    Vec3 origin;

    /**
     * @brief The prediction error for this command.
     */
    Vec3 error;
  } prediction;
} ClientCmd;

typedef struct {
  /**
   * @brief Sequential frame identifier, used for delta.
   */
  int32_t frameNum;

  /**
   * @brief The delta frame number; negative values indicate no delta.
   */
  int32_t deltaFrameNum;

  /**
   * @brief The player state.
   */
  PlayerState ps;

  /**
   * @brief The number of entities in the frame.
   */
  int32_t numEntities;

  /**
   * @brief Non-masked index into `cl.entityStates`.
   */
  uint32_t entityState;

  /**
   * @brief False if delta parsing failed.
   */
  bool valid;

  /**
   * @brief True if this frame has been interpolated one or more times.
   */
  bool interpolated;

  /**
   * @brief Simulation time for which the frame is valid.
   */
  uint32_t time;
} ClientFrame;

typedef struct {
  /**
   * @brief The animation definition.
   */
  EntityAnimation animation;

  /**
   * @brief The time when this animation started.
   */
  uint32_t time;

  /**
   * @brief The current frame index.
   */
  int32_t frame;

  /**
   * @brief The previous frame index.
   */
  int32_t oldFrame;

  /**
   * @brief The interpolation fraction between `oldFrame` and frame.
   */
  float lerp;

  /**
   * @brief The fraction of the animation that has elapsed.
   */
  float fraction;

  /**
   * @brief True if the animation is playing in reverse.
   */
  bool reverse;
} ClientEntityAnimation;

typedef enum {
  TRAIL_PRIMARY,
  TRAIL_SECONDARY,
  TRAIL_TERTIARY,
  TRAIL_BUBBLE,

  TRAIL_ID_COUNT
} ClientTrailId;

typedef struct {
  /**
   * @brief Delta base state; used when no previous frame is available.
   */
  EntityState baseline;

  /**
   * @brief The current entity state.
   */
  EntityState current;

  /**
   * @brief The previous entity state; always valid, may be a copy of current.
   */
  EntityState prev;

  /**
   * @brief The last frame in which this entity was seen.
   */
  int32_t frameNum;

  /**
   * @brief Timestamp for intermittent effects.
   */
  uint32_t timestamp;

  /**
   * @brief Trail emission origins, one per trail ID.
   */
  Vec3 trailOrigins[TRAIL_ID_COUNT];

  /**
   * @brief Torso animation state.
   */
  ClientEntityAnimation animation1;

  /**
   * @brief Legs animation state.
   */
  ClientEntityAnimation animation2;

  /**
   * @brief Interpolated origin.
   */
  Vec3 origin;

  /**
   * @brief The previous interpolated origin.
   */
  Vec3 previousOrigin;

  /**
   * @brief Interpolated termination (for beams).
   */
  Vec3 termination;

  /**
   * @brief Interpolated angles.
   */
  Vec3 angles;

  /**
   * @brief Bounding box in model space.
   */
  Box3 bounds;

  /**
   * @brief Absolute bounding box in world space.
   */
  Box3 absBounds;

  /**
   * @brief Ideal leg yaw (player models only).
   */
  float legsYaw;

  /**
   * @brief Current interpolated leg yaw (player models only).
   */
  float legsCurrentYaw;

  /**
   * @brief Interpolated vertical step offset for stair smoothing.
   */
  float stepOffset;

  /**
   * @brief Snapped transform matrix, used for traces.
   */
  Mat4 matrix;

  /**
   * @brief Inverse transform matrix, used for point contents tests.
   */
  Mat4 inverseMatrix;
} ClientEntity;

/**
 * @brief A circular buffer of recently sent `user_cmd_t` is maintained so that
 * we can always re-send the last 2 commands to counter packet loss, and so
 * that client-side prediction can verify its accuracy.
 * @remarks The buffer must span the round trip time, since a command is replayed until the
 * server acknowledges it. Commands are sent once per rendered frame, throttled to 4ms apart,
 * so 64 covered only 256ms at that ceiling, beyond which prediction froze the player in place.
 * 256 carries 1024ms at the same rate.
 */
#define CMD_BACKUP 256
#define CMD_MASK (CMD_BACKUP - 1)

/**
 * @brief Client side prediction output, produced by running sent but
 * unacknowledged `user_cmd_t`'s through the player movement code locally.
 */
typedef struct {

  struct {

    /**
     * @brief The predicted view origin.
     */
    Vec3 origin;

    /**
     * @brief The predicted view offset (ducking).
     */
    Vec3 offset;

    /**
     * @brief The predicted view angles (local movement + delta angles).
     */
    Vec3 angles;

    /**
     * @brief The predicted step offset.
     */
    float stepOffset;
  } view;

  /**
   * @brief The ground trace for the predicted position.
   */
  CollisionTrace ground;

  /**
   * @brief The prediction error, interpolated over the current server frame.
   */
  Vec3 error;
} ClientPredictedState;

/**
 * @brief The functions that a joystick or gamepad axis may be bound to, with `bindAxis`.
 * @details The client moves and looks by these, as it does by the keys, and the client game zooms
 * the view by `ANALOG_ZOOM`, a lever. From `ANALOG_GAME`, the
 * client game defines its own, such as a vehicle's controls, as it does its own commands and
 * configstrings, and names each with `AnalogAxisName`. It reads them, as the client does its own,
 * in `Client::analog`.
 */
typedef enum {
  ANALOG_NONE = -1,
  ANALOG_MOVE_FORWARD,
  ANALOG_MOVE_RIGHT,
  ANALOG_MOVE_UP,
  ANALOG_LOOK_PITCH,
  ANALOG_LOOK_YAW,
  ANALOG_ZOOM,
  ANALOG_GAME,
} ClientAnalog;

/**
 * @brief The analog functions that may be bound, the client's and the client game's together.
 */
#define MAX_ANALOGS 32

/**
 * @brief The axes of a joystick or gamepad that may be bound.
 */
#define MAX_JOYSTICK_AXES 16

/**
 * @brief An axis bound to an analog function.
 */
typedef struct {
  /**
   * @brief "gamepad", or a joystick's name.
   */
  char device[MAX_QPATH];

  /**
   * @brief A gamepad axis's name, such as `leftx`, or a joystick axis's number, from 0.
   */
  char axis[MAX_QPATH];

  /**
   * @brief The name of the function the axis is bound to, by which it is bound and saved, and the
   * function, as the client game names it, or `ANALOG_NONE` if it names none so: a binding to
   * another client game's function is kept, but reads nothing while this one is loaded.
   */
  char name[MAX_QPATH];
  ClientAnalog function;

  /**
   * @brief True if the function is a lever, such as a throttle, which rests at one end of its travel
   * and reads from 0 to 1 across all of it, rather than from -1 to 1 about its middle.
   */
  bool lever;

  /**
   * @brief The fraction of the axis's travel, about its rest, that is read as none.
   */
  float deadzone;

  /**
   * @brief The exponent of the response: 1 is linear, and more is finer about the middle.
   */
  float curve;

  /**
   * @brief The multiple of the response.
   */
  float scale;

  /**
   * @brief True if the axis reads the other way.
   */
  bool invert;

  /**
   * @brief The axis's raw readings at either end of its travel, as calibrated, which are read as
   * the ends of the function's; or both 0, uncalibrated, so that the ends of its range are.
   */
  float min, max;
} ClientAxisBinding;

/**
 * @brief A connected joystick or gamepad, as a menu shows it.
 */
typedef struct {
  /**
   * @brief Its SDL instance, which its events name, until it is disconnected.
   */
  SDL_JoystickID id;

  /**
   * @brief True if it is a gamepad, whose events are SDL's gamepad events.
   */
  bool gamepad;

  /**
   * @brief The name its axes are bound by: "gamepad", or its own.
   */
  char name[MAX_QPATH];

  /**
   * @brief Its own name, such as the manufacturer's.
   */
  char label[MAX_QPATH];

  /**
   * @brief The names its axes are bound by.
   */
  char axes[MAX_JOYSTICK_AXES][MAX_QPATH];

  /**
   * @brief The count of its axes.
   */
  int32_t numAxes;
} ClientJoystickInfo;

/**
 * @brief The positions of the analog functions, this frame.
 */
typedef struct {
  /**
   * @brief Each function's position: from -1 to 1, or 0 to 1 for the throttle, scaled.
   */
  float value[MAX_ANALOGS];

  /**
   * @brief True for each function that an axis of a connected device is bound to.
   */
  bool bound[MAX_ANALOGS];
} ClientAnalogState;

/**
 * @brief The pose of the player's head, from where it rests, as a head tracker reads it.
 */
typedef struct {
  /**
   * @brief True while a head tracker sends a pose.
   */
  bool active;

  /**
   * @brief The head's offset, in metres: x forward, y to the left and z up, as the view's forward,
   * negated right and up vectors are. A tracker's own x (right) and z (back) are turned around to
   * these by `Cl_UpdateHeadTracking`.
   */
  Vec3 position;

  /**
   * @brief The head's turn, in degrees, as a view's angles are: x is pitch, positive down; y is yaw,
   * positive to the left; and z is roll, positive to the right. A tracker's pitch (up) and yaw
   * (right) are positive the other way, and are negated into these by `Cl_UpdateHeadTracking`.
   */
  Vec3 angles;
} ClientHeadPose;

/**
 * @brief The client structure is cleared at each level load, and is exposed to
 * the client game module to provide access to media and other client state.
 */
typedef struct {
  /**
   * @brief True if this connection is a timedemo run: a demo begun with `timeDemo` set. Only its
   * frames are counted, and reported as it ends. Setting `timeDemo` during ordinary playback, or
   * a game, uncaps the frame rate, but times nothing.
   */
  bool timeDemo;

  /**
   * @brief Total frames rendered during a timedemo run.
   */
  uint32_t timeDemoFrames;

  /**
   * @brief System time at which the current timedemo run began.
   */
  uint32_t timeDemoStart;

  /**
   * @brief When the last frame of a timedemo run began, in nanoseconds, and how many of its frames took
   * each eighth of a millisecond, the last of them any longer time: for the slowest hundredth.
   */
  uint64_t timeDemoFrameStart;
  uint32_t timeDemoFrameTimes[512];

  /**
   * @brief Packets sent since the diagnostics last read and cleared it.
   */
  uint32_t packets;

  /**
   * @brief Packets dropped by the server, cumulative for this connection.
   */
  uint32_t dropped;

  /**
   * @brief Circular buffer of recently sent commands, enabling re-send for loss recovery and client-side prediction.
   */
  ClientCmd cmds[CMD_BACKUP];

  /**
   * @brief The predicted state (view origin, offset, angles, etc.) of the client.
   */
  ClientPredictedState predictedState;

  /**
   * @brief The most recently interpolated server frame.
   */
  ClientFrame frame;

  /**
   * @brief Circular buffer of received server frames, used for delta-compression.
   */
  ClientFrame frames[PACKET_BACKUP];

  /**
   * @brief The delta frame for the currently received frame, or `NULL`. Pointer into `frames`.
   */
  const ClientFrame *deltaFrame;

  /**
   * @brief The previously received sequential frame, or `NULL`. Pointer into `frames`.
   */
  const ClientFrame *previousFrame;

  /**
   * @brief All known server-side entities, parsed from received frames.
   */
  ClientEntity entities[MAX_ENTITIES];

  /**
   * @brief The server entity representing the local client (player). Pointer into `entities`; may point to a chasecam target.
   */
  ClientEntity *entity;

  /**
   * @brief Large shared buffer of entity states used for delta-compression across parsed frames.
   */
  EntityState entityStates[ENTITY_STATE_BACKUP];

  /**
   * @brief The entity state index for parsing server frames.
   */
  uint32_t entityState;

  /**
   * @brief Clamped simulation time, always between the previous and most recent server frame times.
   */
  uint32_t time;

  /**
   * @brief Unclamped time in milliseconds since launch. Affected by `timeScale`; useful for effect durations.
   */
  uint32_t unclampedTime;

  /**
   * @brief Time in milliseconds since launch, for input rather than for the world. Affected by
   * `timeScale`, exactly as `unclampedTime` is.
   * @details The same as `unclampedTime` except while demo playback is paused, where the world
   * stops but the viewer does not: a key is still held for as long as they hold it, and the free
   * camera still has to fly. Anything measuring how long the user did something MUST use this,
   * and anything drawing the world MUST NOT.
   */
  uint32_t inputTime;

  /**
   * @brief The time each client was last heard speaking, for the voice indicator.
   */
  uint32_t voiceTime[MAX_CLIENTS];

  /**
   * @brief Unclamped time in milliseconds since the player connected. Not affected by `timeScale`.
   */
  uint32_t ticks;

  /**
   * @brief The duration of the current frame, in milliseconds. Input, so it runs on while demo
   * playback is paused: it is the span the pending movement command covers.
   */
  uint32_t frameMsec;

  /**
   * @brief The duration of the current frame as the world sees it, in milliseconds.
   * @details The same as `frameMsec` except while demo playback is paused, where it is zero.
   * Anything integrating the world by a per-frame delta -- sprite physics, the lerp of a
   * client's legs, the rate an effect emits at -- MUST use this, or it keeps running over a
   * scene that has stopped.
   */
  uint32_t worldMsec;

  /**
   * @brief The interpolation fraction for the current frame.
   */
  float lerp;

  /**
   * @brief The client view angles derived from input, sent to the server. Cleared on level entry.
   */
  Vec3 angles;

  /**
   * @brief True if the client is viewing a demo.
   */
  bool demoServer;


  /**
   * @brief True if the client is in third-person view (disables client-side prediction).
   */
  bool thirdPerson;

  /**
   * @brief The parsed configuration strings.
   */
  char configStrings[MAX_CONFIG_STRINGS][MAX_STRING_CHARS];

  /**
   * @brief Collision BSP inline models loaded for client-side prediction.
   */
  CollisionModel *collisionModels[MAX_MODELS];

  /**
   * @brief Renderer models resolved from `configStrings`.
   */
  RenderModel *models[MAX_MODELS];

  /**
   * @brief Sound samples resolved from `configStrings`.
   */
  SoundSample *sounds[MAX_SOUNDS];

  /**
   * @brief Music tracks resolved from `configStrings`.
   */
  SoundMusic *musics[MAX_MUSICS];

  /**
   * @brief Index into `configStrings` used to verify file presence or initiate downloads.
   */
  int32_t precacheCheck;

  /**
   * @brief True while the server holds a practice game still. The world's clocks stop with it,
   * as they do for paused demo playback.
   */
  bool paused;

  /**
   * @brief The joysticks' and gamepads' axes, by the functions they are bound to. They rest at 0
   * while the console or a menu has the keys.
   */
  ClientAnalogState analog;

  /**
   * @brief The pose of the player's head, which the client game turns and moves the first
   * person view by.
   */
  ClientHeadPose headPose;

  /**
   * @brief The multiple of the turn that the mouse, the look keys and the look axes give the view,
   * which the client game sets by its zoom, so that the world crosses the screen as fast at any zoom.
   */
  float lookScale;
} Client;

typedef enum {
  CL_UNINITIALIZED,
  CL_DISCONNECTED,
  CL_CONNECTING,
  CL_CONNECTED,
  CL_LOADING,
  CL_ACTIVE
} ClientState;

typedef enum {
  KEY_UI = 1,
  KEY_CONSOLE,
  KEY_GAME,
  KEY_CHAT
} ClientKeyDest;

typedef enum {
  SDL_SCANCODE_MOUSE1 = (SDL_SCANCODE_RESERVED + 1),
  SDL_SCANCODE_MOUSE3,
  SDL_SCANCODE_MOUSE2,
  SDL_SCANCODE_MOUSE4,
  SDL_SCANCODE_MOUSE5,
  SDL_SCANCODE_MOUSE6,
  SDL_SCANCODE_MOUSE7,
  SDL_SCANCODE_MOUSE8,
  SDL_SCANCODE_MOUSE9,
  SDL_SCANCODE_MOUSE10,
  SDL_SCANCODE_MOUSE11,
  SDL_SCANCODE_MOUSE12,
  SDL_SCANCODE_MOUSE13,
  SDL_SCANCODE_MOUSE14,
  SDL_SCANCODE_MOUSE15,

  SDL_SCANCODE_MWHEELUP,
  SDL_SCANCODE_MWHEELDOWN,

  /**
   * @brief The buttons of a gamepad, in `SDL_GamepadButton` order, and then its triggers.
   */
  SDL_SCANCODE_PAD1,

  /**
   * @brief The buttons of the joysticks, and the four directions of each one's first hat.
   */
  SDL_SCANCODE_JOY1 = SDL_SCANCODE_PAD1 + SDL_GAMEPAD_BUTTON_COUNT + 2,
} SDL_Buttoncode;

/**
 * @brief The joysticks whose buttons may be bound, by their names in order.
 */
#define MAX_JOYSTICKS 4

/**
 * @brief The buttons of a joystick that may be bound. SDL sets no limit of its own: a joystick has
 * as many as it declares, up to 128 through DirectInput and 255 through Windows.Gaming.Input, and a
 * VKB stick declares 128. Each joystick's keys are a block of their own, so that a bind names the
 * same button from session to session.
 */
#define MAX_JOYSTICK_BUTTONS 256

/**
 * @brief The keys of a joystick: its buttons, and its first hat's four directions.
 */
#define JOYSTICK_KEYS (MAX_JOYSTICK_BUTTONS + 4)

/**
 * @brief The keys that may be bound: the keyboard's, the mouse's, a gamepad's and the joysticks'.
 */
#define MAX_KEYS (SDL_SCANCODE_JOY1 + MAX_JOYSTICKS * JOYSTICK_KEYS)

/**
 * @brief A key chord is a key and the `KEY_MOD_*` modifiers held with it, packed into one value
 * that is passed where a key is. With no modifiers, a chord is its key.
 */
#define KEY_CHORD(key, mods) ((SDL_Scancode) ((key) | ((mods) << 16)))
#define KEY_CHORD_KEY(chord) ((SDL_Scancode) ((chord) & 0xffff))
#define KEY_CHORD_MODS(chord) (((chord) >> 16) & KEY_MOD_MASK)

static_assert(MAX_KEYS <= 0x10000, "A key must fit the 16 bits that a chord gives it");

enum {
  SDLK_MOUSE1 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE1),
  SDLK_MOUSE2 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE2),
  SDLK_MOUSE3 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE3),
  SDLK_MOUSE4 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE4),
  SDLK_MOUSE5 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE5),
  SDLK_MOUSE6 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE6),
  SDLK_MOUSE7 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE7),
  SDLK_MOUSE8 = SDL_SCANCODE_TO_KEYCODE(SDL_SCANCODE_MOUSE8)
};

#if defined(__APPLE__)
  #define SDL_KMOD_CLIPBOARD SDL_KMOD_GUI
#else
  #define SDL_KMOD_CLIPBOARD SDL_KMOD_CTRL
#endif

typedef struct {
  /**
   * @brief The current key destination (UI, console, game, chat).
   */
  ClientKeyDest dest;

  /**
   * @brief Key binding strings, indexed by the `KEY_MOD_*` bits held and then by `SDL_Scancode`.
   * @remarks `binds[0]` holds the plain binds, which are the fallback for a chord that has none.
   */
  char *binds[KEY_MOD_MASK + 1][MAX_KEYS];

  /**
   * @brief True if the key is currently held down.
   */
  bool down[MAX_KEYS];

  /**
   * @brief True if the key was pressed this frame.
   */
  bool latched[MAX_KEYS];

  /**
   * @brief The modifiers of the bind that a latched key's press ran, so that its release runs the
   * same one, whatever has been released since.
   */
  uint8_t latchedMods[MAX_KEYS];
} ClientKeyState;

typedef struct {
  /**
   * @brief Current relative mouse delta, in sensitivity-scaled units.
   */
  float x, y;

  /**
   * @brief Previous relative mouse delta, for interpolation.
   */
  float oldX, oldY;
} ClientMouseState;

typedef struct {
  /**
   * @brief The download file handle.
   */
  File *file;

  /**
   * @brief Temporary file path used during download.
   */
  char tempname[MAX_OS_PATH];

  /**
   * @brief Final destination file path.
   */
  char name[MAX_OS_PATH];
} ClientDownload;

/**
 * @brief The network server sources.
 */
typedef enum {
  SERVER_SOURCE_INTERNET,
  SERVER_SOURCE_USER,
  SERVER_SOURCE_BCAST
} ClientServerSource;

/**
 * @brief The interval at which each server is polled while the server browser is open, in
 * milliseconds. A request that is not answered within it is counted as lost.
 */
#define SERVER_PING_INTERVAL 1000

/**
 * @brief The number of consecutive lost requests after which a server is shown as unanswered.
 */
#define SERVER_PING_LOST 3

/**
 * @brief The minimum interval between notifications of new ping values, in milliseconds, so that
 * the server browser rebuilds its table once for a group of replies, not once for each reply.
 */
#define SERVER_PING_NOTIFY_INTERVAL 250

/**
 * @brief The server information type, hydrated by querying server status via the browser.
 */
typedef struct {
  /**
   * @brief The server network address.
   */
  NetAddr addr;

  /**
   * @brief How this server was discovered.
   */
  ClientServerSource source;

  /**
   * @brief The server hostname.
   */
  char hostname[48];

  /**
   * @brief The server's identity for the lifetime of its process, or empty if it did not
   * report one. Distinct servers never share it, so one reached by two addresses is one entry.
   */
  char guid[37];

  /**
   * @brief The server name (map/game title).
   */
  char name[32];

  /**
   * @brief The scenario whose entities overlay the map's, by its name, or empty for none.
   */
  char scenario[32];

  /**
   * @brief The gameplay mode name.
   */
  char gameplay[32];

  /**
   * @brief The movement name.
   */
  char movement[32];

  /**
   * @brief The game module name, such as `default` or `ctf`.
   */
  char game[32];

  /**
   * @brief The product that its game belongs to, `quetoo` or `aces`, or empty until it answers.
   */
  char product[32];

  /**
   * @brief Error string if the server could not be queried.
   */
  char error[128];

  /**
   * @brief The current number of connected clients.
   */
  int32_t clients;

  /**
   * @brief The number of connected clients that are bots.
   */
  int32_t bots;

  /**
   * @brief The maximum number of clients.
   */
  int32_t maxClients;

  /**
   * @brief System time when the server was last pinged.
   */
  uint32_t pingTime;

  /**
   * @brief Measured round-trip latency to the server in milliseconds.
   */
  int32_t ping;

  /**
   * @brief Exponentially smoothed ping, to damp the variance of the one-shot status replies.
   * Zero until the server answers.
   */
  int32_t pingSmoothed;

  /**
   * @brief The number of consecutive status requests that were not answered.
   */
  int32_t pingsLost;

  /**
   * @brief True while a status request is in flight and its reply is not yet received.
   * @remarks One request at most is in flight at a time. A server that does not echo the
   * sequence number is timed by the first reply that arrives while a request is in flight.
   */
  bool pingPending;

  /**
   * @brief The sequence number of the request sent at `pingTime`. A server that echoes it is
   * timed only by the reply to that request.
   */
  uint32_t pingSequence;
} ClientServerInfo;

/**
 * @brief The client's view of the currently connected server.
 */
typedef struct {
  /**
   * @brief Name or address of the server to connect to.
   */
  char address[MAX_OS_PATH];

  /**
   * @brief The address `address` last resolved to, so that its status can be looked up without
   * resolving it again.
   */
  NetAddr addr;

  /**
   * @brief System time of last connection attempt, for retransmits.
   */
  uint32_t connectTime;

  /**
   * @brief Challenge value received from the server, used when connecting.
   */
  uint32_t challenge;

  /**
   * @brief System time at which the client last sent a connect with `challenge`.
   */
  uint32_t challengeTime;

  /**
   * @brief Server spawn count, used to detect map changes.
   */
  uint32_t spawnCount;
} ClientServer;

/**
 * @brief Demo recording and playback state.
 */
typedef struct {
  /**
   * @brief The demo filename being recorded or played back.
   */
  char filename[MAX_OS_PATH];

  /**
   * @brief The demo file handle.
   */
  File *file;

  /**
   * @brief A copy of the header written to `file`, kept in memory because `file` is opened
   * write-only: Cl_Stop_f patches this copy and rewrites it, rather than reading it back.
   */
  DemoHeader header;

  /**
   * @brief The frame number most recently written to `file`, or `-1`. Guards against writing a
   * duplicate record when a received packet carried no new `SV_CMD_FRAME`.
   */
  int32_t lastFrameNum;

  /**
   * @brief The (absolute, server-since-map-load) frame number of the first frame written this
   * recording, or `-1` before it's known. The per-message prefix and the keyframe index are
   * written relative to this, so the recording's own numbering always starts at 0 regardless of
   * when in the map's lifetime `record` was issued: duration and Sv_SeekDemo's millis-to-frameNum
   * conversion are measured from it. The synthesized SV_CMD_FRAME's own field keeps the absolute
   * number, so that playback runs on the level's clock, and the header's `startTime` is this.
   */
  int32_t startFrameNum;

  /**
   * @brief Raw bytes of any non-`SV_CMD_FRAME` commands (chat, centerprint, temp entities,
   * sounds, etc.) captured verbatim by `Cl_ParseServerMessage` so they ride along with the next
   * recorded frame, persisting across packets until a frame flushes them (see `eventSize`'s
   * comment in `Cl_ParseServerMessage`). Sized to `MAX_MSG_SIZE * 4`, matching the server's own
   * `MAX_DATAGRAM_SIZE`: a single busy tick's queued messages can be fragmented across that many
   * packets before any of them carries a new frame, and this must not lose data to its own
   * capacity before Cl_WriteDemoMessage gets a chance to decide what actually fits in one chunk.
   */
  byte eventBuffer[MAX_MSG_SIZE * 4];

  /**
   * @brief The number of valid bytes in `eventBuffer`.
   */
  size_t eventSize;

  /**
   * @brief Raw bytes of the `SV_CMD_CONFIG_STRING` commands captured since the last recorded
   * frame, which `Cl_WriteDemoMessage` writes ahead of the next, so that a seek in playback can
   * find each change without parsing the frame (see `Sv_SeekDemo`).
   */
  byte configBuffer[MAX_MSG_SIZE * 4];

  /**
   * @brief The number of valid bytes in `configBuffer`.
   */
  size_t configSize;

  /**
   * @brief The total duration of the demo currently being played back, in milliseconds, or `0`
   * if not viewing a demo. Received once via `SV_CMD_DEMO_INFO` when connecting to a demo relay.
   * Lives here (on `cls`, not `cl`) rather than alongside `cl.demoServer` because it arrives in
   * the same packet as, and just ahead of, the relayed `SV_CMD_SERVER_DATA` that triggers
   * Cl_ClearState's memset of `cl` - storing it there would have it wiped out immediately after
   * being set.
   */
  int32_t duration;

  /**
   * @brief True if demo playback is believed to be paused, toggled locally by the `demoPause`
   * command (see `Cl_DemoPause_f`). The server is the actual authority on pause state, but
   * tracking it client-side avoids a round trip just to gate the paused-playback controls UI,
   * the mouse grab, and UI event dispatch.
   */
  bool paused;

  /**
   * @brief Per-frame index accumulated in memory while recording, flushed at Cl_Stop_f.
   */
  DemoKeyframe *keyframes;

  /**
   * @brief The number of valid entries in `keyframes`.
   */
  size_t numKeyframes;

  /**
   * @brief The allocated capacity of `keyframes`.
   */
  size_t maxKeyframes;

  /**
   * @brief The level's time at the first frame of the demo currently being played back, in
   * milliseconds. Received with `duration`, and on `cls` for the same reason. A recorded frame
   * carries the level's time, so subtracting this gives the position within the demo, which is
   * what `duration` and `demoSeek` measure.
   * @remarks Last, so that the client game, which reads this struct, finds the rest where it was.
   */
  int32_t startTime;
} ClientDemo;

/**
 * @brief Loading state tracking.
 */
typedef struct {
  /**
   * @brief Load progress from 0 to 100.
   */
  int32_t percent;

  /**
   * @brief Human-readable status string describing what is loading.
   */
  const char *status;

  /**
   * @brief Path to the mapshot image for the current map.
   */
  char mapshot[MAX_QPATH];
} ClientLoading;

/**
 * Custom Notification names.
 */
typedef enum {
  NOTIFICATION_NONE,
  NOTIFICATION_SERVER_PARSED,
  NOTIFICATION_ENTITY_PARSED,
  NOTIFICATION_ENTITY_SELECTED,
  NOTIFICATION_LEADERBOARD_FETCHED,
  NOTIFICATION_STATS_FETCHED,
  NOTIFICATION_EDITOR_SELECTION_CYCLE,
  NOTIFICATION_SERVER_PINGED,
} ClientNotification;

/**
 * @brief The `ClientStatic` structure is persistent for the execution of the
 * game. It is only cleared when `Cl_Init` is called. It is not exposed to the
 * client game module.
 */
typedef struct {
  /**
   * @brief The current client connection state.
   */
  ClientState state;

  /**
   * @brief The key binding and press state.
   */
  ClientKeyState keyState;

  /**
   * @brief The mouse position state.
   */
  ClientMouseState mouseState;

  /**
   * @brief List of `ClientServerInfo` discovered from all sources.
   */
  PointerArray *servers;

  /**
   * @brief System time when the last LAN broadcast ping was sent.
   */
  uint32_t broadcastTime;

  /**
   * @brief The sequence number of the last LAN broadcast.
   */
  uint32_t broadcastSequence;

  /**
   * @brief The sequence number of the last status request, to the LAN or to any one server.
   */
  uint32_t pingSequence;

  /**
   * @brief True while the server browser is open, so that the known servers are polled.
   */
  bool pollServers;

  /**
   * @brief True if a server's values changed since the last `NOTIFICATION_SERVER_PINGED`.
   */
  bool serversPinged;

  /**
   * @brief System time of the last `NOTIFICATION_SERVER_PINGED`.
   */
  uint32_t serversPingedTime;

  /**
   * @brief The current server.
   */
  ClientServer server;

  /**
   * @brief The network channel to the current server.
   */
  NetChan netChan;

  /**
   * @brief Media loading progress state.
   */
  ClientLoading loading;

  /**
   * @brief Active download state.
   */
  ClientDownload download;

  /**
   * @brief The demo, for playback and recording.
   */
  ClientDemo demo;

  /**
   * @brief The loaded client game module exports.
   */
  struct CGameExport *cgame;
} ClientStatic;

#if defined(__CL_LOCAL_H__)
#endif
