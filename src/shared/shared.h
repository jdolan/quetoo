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

#include "box.h"
#include "color.h"
#include "matrix.h"
#include "parse.h"
#include "qstring.h"
#include "swap.h"
#include "vector.h"

/**
 * @brief ConfigStrings are a general means of communication from the server to
 * all connected clients. Each ConfigString can be at most `MAX_STRING_CHARS` in
 * length. The game module is free to populate `CS_GAME - MAX_CONFIG_STRINGS`.
 */
#define CS_MESSAGE  0 // map message
#define CS_PK3      1 // pk3 name
#define CS_MANIFEST 2 // map manifest
#define CS_BSP      3 // bsp name
#define CS_BSP_HASH 4 // md5 of the bsp the server loaded, for catching incompatible bsps
#define CS_SCENARIO 5 // the scenario whose entities overlay the bsp's, by name, or empty
#define CS_SCENARIO_HASH 6 // md5 of the scenario the server loaded, for catching stale scenarios
#define CS_MODELS   7 // bsp inline models and mesh models
#define CS_SOUNDS   (CS_MODELS + MAX_MODELS)
#define CS_MUSICS   (CS_SOUNDS + MAX_SOUNDS)
#define CS_IMAGES   (CS_MUSICS + MAX_MUSICS)
#define CS_CLIENTS  (CS_IMAGES + MAX_IMAGES)
#define CS_ENTITIES (CS_CLIENTS + MAX_CLIENTS) // for the in-game editor
#define CS_GAME     (CS_ENTITIES + MAX_ENTITIES) // game-module specific config strings

#define MAX_GAME_CONFIG_STRINGS 256

#define MAX_CONFIG_STRINGS (CS_GAME + MAX_GAME_CONFIG_STRINGS)

static_assert(MAX_CONFIG_STRINGS <= INT16_MAX, "Config strings exceed their wire index");
static_assert(MAX_MODELS <= INT16_MAX && MAX_SOUNDS <= INT16_MAX && MAX_IMAGES <= INT16_MAX,
              "Media registries exceed their wire indices");

/**
 * @brief Entity animation sequences (player animations) are dictated by the
 * game module but are run (interpolated) by the client game.
 */
typedef enum {
  ANIM_BOTH_DEATH1,
  ANIM_BOTH_DEAD1,
  ANIM_BOTH_DEATH2,
  ANIM_BOTH_DEAD2,
  ANIM_BOTH_DEATH3,
  ANIM_BOTH_DEAD3,

  ANIM_TORSO_GESTURE,

  ANIM_TORSO_ATTACK1,
  ANIM_TORSO_ATTACK2,

  ANIM_TORSO_DROP,
  ANIM_TORSO_RAISE,

  ANIM_TORSO_STAND1,
  ANIM_TORSO_STAND2,

  ANIM_LEGS_WALKCR,
  ANIM_LEGS_WALK,
  ANIM_LEGS_RUN,
  ANIM_LEGS_BACK,
  ANIM_LEGS_SWIM,

  ANIM_LEGS_JUMP1,
  ANIM_LEGS_LAND1,
  ANIM_LEGS_JUMP2,
  ANIM_LEGS_LAND2,

  ANIM_LEGS_IDLE,
  ANIM_LEGS_IDLECR,

  ANIM_LEGS_TURN,

  /**
   * @brief Masks out the bits and only keeps the animation value
   */
  ANIM_MASK_VALUE = (1 << 6) - 1,

  /**
   * @brief Play the animation backwards.
   */
  ANIM_REVERSE_BIT = (1 << 6),

  /**
   * @brief Restarts the current animation sequence.
   */
  ANIM_TOGGLE_BIT = (1 << 7)
} EntityAnimation;

/**
 * @brief Entity events are instantaneous, transpiring at an entity's origin
 * for precisely one frame. The game module can define custom events as well
 * (8 bits).
 */
typedef enum {
  EV_NONE,
  EV_GAME, // the game may extend from here
} EntityEvent;

/**
 * @brief Entity state effects are a bit mask used to combine common effects
 * such as rotating, bobbing, etc. The game module may define up to 16 effect bits.
 */
#define EF_NONE   (0)
#define EF_WORLD  (1 << 0)
#define EF_CLIENT (1 << 1)
#define EF_GAME   (1 << 2) // the game may extend from here

/**
 * @brief Entity trails are used to apply unique trail effects to entities
 * (typically projectiles).
 */
typedef enum {
  TRAIL_NONE,
  TRAIL_GAME, // the game may extend from here
} EntityTrail;

/**
 * @brief Entity bounds are to be handled by the protocol based on
 * `EntityState`.solid`. Box entities encode their bounds into a 16 bit
 * integer. The rest simply send their respective constant.
 */
typedef enum {
  SOLID_NOT, // no interaction with other objects
  SOLID_TRIGGER, // triggers touch objects which occupy them
  SOLID_PROJECTILE, // projectiles are triggers which can themselves occupy triggers
  SOLID_DEAD, // dead solids clip to the world, but do not clip to boxes
  SOLID_BOX, // boxes collide with the world and other boxes
  SOLID_BSP, // inline models interact just like the static world
  SOLID_EDITOR, // entity is a placeholder for the in-game editor
} Solid;

/**
 * @brief Entity states are transmitted by the server to the client using delta
 * compression. The client parses these states and adds or removes entities
 * from the scene as needed.
 */
typedef struct {
  /**
   * @brief Entity slot number this state update belongs to.
   */
  int16_t number;
  
  /**
   * @brief Spawn identifier; changes when an entity slot is reused for a new entity.
   */
  uint8_t spawnId;

  /**
   * @brief World-space position of the entity.
   */
  Vec3 origin;

  /**
   * @brief Far end of a beam entity.
   */
  Vec3 termination;

  /**
   * @brief Euler orientation angles.
   */
  Vec3 angles;

  /**
   * @brief Primary and secondary animation sequence identifiers.
   */
  uint8_t animation1, animation2;

  /**
   * @brief Instantaneous entity event (`EntityEvent`) for this frame.
   */
  uint8_t event;

  /**
   * @brief Optional event payload byte (event-specific semantics).
   */
  uint8_t eventData;

  /**
   * @brief Bit mask of active visual effects (`EF_ROTATE`, `EF_BOB`, etc.).
   */
  uint32_t effects;

  /**
   * @brief Trail effect identifier (`EntityTrail`).
   */
  uint8_t trail;

  /**
   * @brief Precached model indexes (primary and up to three linked models).
   */
  uint16_t model1, model2, model3, model4;

  /**
   * @brief Entity tint color.
   */
  Color32 color;

  /**
   * @brief Client info index, used to look up player skins and names.
   */
  uint8_t client;

  /**
   * @brief Ambient looping sound index.
   */
  uint16_t sound;

  /**
   * @brief Solid type; determines which entities the client will predict collisions against.
   */
  uint8_t solid;

  /**
   * @brief Bounding box for mesh entities, enabling client-side collision prediction.
   */
  Box3 bounds;

  /**
   * @brief Vertical position offset from stair-step interpolation.
   */
  int8_t stepOffset;

  /**
   * @brief State that the game module defines, and that the engine carries without reading it,
   * such as an aircraft's control surfaces.
   */
  uint32_t data;
} EntityState;

/**
 * @brief Some constants for the hook movement
 */
#define PM_HOOK_MIN_DIST (32.0)
#define PM_HOOK_MAX_DIST (MAX_WORLD_DIST)
#define PM_HOOK_DEF_DIST (2048.0)

/**
 * @brief Water level
 */
typedef enum {
  WATER_UNKNOWN = -1,
  WATER_NONE,
  WATER_FEET,
  WATER_WAIST,
  WATER_UNDER
} PMoveWaterLevel;

/**
 * @brief General player movement and capabilities classification.
 */
typedef enum {
  PM_NORMAL, // walking, jumping, falling, swimming, etc.
  PM_HOOK_PULL, // pull hook
  PM_HOOK_SWING_MANUAL, // swing (manual)
  PM_HOOK_SWING_AUTO, // swing (auto pull)
  PM_SPECTATOR, // free-flying movement with acceleration and friction
  PM_DEAD, // no movement, but the ability to rotate in place
  PM_FREEZE // no movement at all
} PMoveType;

/**
 * @brief Player movement flags. The game is free to define up to 16 bits.
 */
#define PMF_GAME (1 << 0)

/**
 * @brief Server-tunable player-movement parameters, networked per-player
 * inside `PMoveState` so that client-side prediction matches the server.
 * Each field defaults to the `PM_*` constant it replaces (see bg_pmove.h).
 * @details Being per-player is the point: a class-based mod gives each class
 * its own movement, and a mod with several rulesets gives each player the one
 * their map or vote selected, by writing these fields in `G_PrepareMove`.
 */
typedef struct {
  int16_t gravity;     // world gravity; default from g_gravity / map (int16)
  uint8_t movement;    // which movement Pm_Move runs; a PMovement, see bg_pmove.h

  float accelGround, accelGroundSlick, accelAir, accelWater,
        accelSpectator, accelLadder;

  float frictionGround, frictionGroundSlick, frictionAir, frictionWater,
        frictionSpectator, frictionLadder;

  float speedGround, speedAir, speedWater, speedLadder, speedSpectator,
        speedStop, speedJump, speedDucked, speedDuckStand, speedWaterJump;

  Box3 bounds, boundsDucked, boundsDead;
} PMoveParams;

/**
 * @brief This layout is the wire format. `Net_WriteDeltaPlayerState` sends
 * `gravity` and `movement` on their own bits, and everything from `accelGround`
 * on as one block of `PM_PARAMS_FLOATS` floats, compared with one `memcmp` and
 * written in a loop. So `movement` must keep sitting in the padding `gravity`
 * leaves, or the block moves; and the block must hold nothing but floats, or
 * the loop sends padding as a parameter. Add a float at the end and the count
 * follows; the boxes qualify only because a `Box3` is six plain floats.
 */
#define PM_PARAMS_FLOATS ((sizeof(PMoveParams) - offsetof(PMoveParams, accelGround)) / sizeof(float))

_Static_assert(offsetof(PMoveParams, accelGround) == sizeof(float),
               "PMoveParams.movement must fit in the padding after gravity");
_Static_assert(offsetof(PMoveParams, boundsDead) + sizeof(Box3) == sizeof(PMoveParams),
               "PMoveParams must not end in padding, which the block would carry");
_Static_assert(sizeof(Box3) == 6 * sizeof(float),
               "Box3 must be six floats for PMoveParams to travel");

/**
 * @brief The player movement state contains quantized snapshots of player
 * position, orientation, velocity and world interaction state. This should
 * be modified only through invoking `Pm_Move`.
 */
typedef struct {
  PMoveType type;
  Vec3 origin;
  Vec3 velocity;
  Vec3 angularVelocity; // turn rates about the view's right, up and forward axes, for a game whose
                        // movement carries its rotation from one move to the next; zero otherwise
  uint16_t flags; // game-specific state flags
  uint16_t time; // duration for temporal state flags
  PMoveParams params; // server-tunable movement parameters (incl. gravity)
  Vec3 viewOffset; // add to origin to resolve eyes
  float stepOffset; // add to final origin to resolve step interpolation
  Vec3 viewAngles; // base view angles
  Vec3 deltaAngles; // offset for spawns, pushers, etc.
  Vec3 hookPosition; // position we're hooking to
  uint16_t hookLength; // length of the hook, for swing hook
} PMoveState;

/**
 * @brief The world units in a metre by default, a unit being about an inch.
 */
#define UNITS_PER_METRE 39.37f

/**
 * @brief The distance, in default units (about 6.5 m), within which a sound is at full volume, and
 * the distance (about 52 m) beyond which it is silent.
 */
#define SOUND_REFERENCE_DISTANCE 256.f
#define SOUND_MAX_DISTANCE 2048.f

/**
 * @param unitsPerMetre The world units in a metre, or 0 for `UNITS_PER_METRE`.
 * @return The factor by which the sound distances, which are in default units, scale to a world
 * built to `unitsPerMetre`. It is exactly 1 for the default, so that the default sounds as it always did.
 */
static inline float Sound_DistanceScale(float unitsPerMetre) {
  return unitsPerMetre > 0.f ? unitsPerMetre / UNITS_PER_METRE : 1.f;
}

/**
 * @return The gain, in [0, 1], that OpenAL's clamped linear distance model gives a source at
 * `distance`, with a rolloff factor of 1: full within `reference`, none beyond `max`, and a straight
 * line between.
 */
static inline float Sound_Attenuation(float distance, float reference, float max) {
  const float d = distance < reference ? reference : (distance > max ? max : distance);
  return 1.f - (d - reference) / (max - reference);
}

/**
 * @brief What an ambient sound, a `misc_sound` that plays continuously, asks of the world to be heard: the
 * keys of the entity that say so. Heights and distances are in world units.
 */
typedef struct {

  /**
   * @brief Its `volume`, from 0 to 1.
   */
  float volume;

  /**
   * @brief Its `ceiling`: the height above the ground at which it has faded out to nothing, heard in full
   * on the ground. 0 for no limit.
   */
  float ceiling;

  /**
   * @brief Its `radius`: the distance at which it is silent, heard in full within a quarter of it. 0 for
   * no limit.
   */
  float radius;

  /**
   * @brief Its `sun` window: the lowest and the highest elevation of the sun, in degrees, in which it plays,
   * and across how many degrees, its `fade`, it fades in and out at their edges; if it has one.
   */
  bool timed;
  float sunMin, sunMax, fade;

  /**
   * @brief The share of its volume it keeps in full rain, its `rain`, and in full snow, its `snow`.
   */
  float rain, snow;
} SoundAmbient;

/**
 * @brief Where the listener is, and the weather, as an ambient sound meets them.
 */
typedef struct {

  /**
   * @brief The sun's elevation, in degrees.
   */
  float elevation;

  /**
   * @brief How hard it rains and snows, from 0 to 1.
   */
  float rain, snow;

  /**
   * @brief The listener's height above the ground, and their distance from the sound.
   */
  float height, distance;
} SoundAmbientListener;

/**
 * @return The smooth step of `f`, from 0 at `min` to 1 at `max`.
 */
static inline float Sound_AmbientStep(float f, float min, float max) {
  const float s = f <= min ? 0.f : (f >= max ? 1.f : (f - min) / (max - min));
  return s * s * (3.f - 2.f * s);
}

/**
 * @return The share, from 0 to 1, of its own loudness that the ambient sound has for the listener: its
 * volume, in the window of the sun's elevations it plays in, less the rain and the snow, and fading out
 * with the listener's height above the ground and their distance from it.
 */
static inline float Sound_AmbientGain(const SoundAmbient *sound, const SoundAmbientListener *listener) {

  float gain = sound->volume;

  if (sound->timed) {
    const float half = sound->fade * .5f;
    gain *= Sound_AmbientStep(listener->elevation, sound->sunMin - half, sound->sunMin + half);
    gain *= 1.f - Sound_AmbientStep(listener->elevation, sound->sunMax - half, sound->sunMax + half);
  }

  const float rain = listener->rain < 0.f ? 0.f : (listener->rain > 1.f ? 1.f : listener->rain);
  const float snow = listener->snow < 0.f ? 0.f : (listener->snow > 1.f ? 1.f : listener->snow);
  gain *= 1.f + (sound->rain - 1.f) * rain;
  gain *= 1.f + (sound->snow - 1.f) * snow;

  if (sound->ceiling > 0.f) {
    gain *= 1.f - Sound_AmbientStep(listener->height, 0.f, sound->ceiling);
  }

  if (sound->radius > 0.f) {
    gain *= 1.f - Sound_AmbientStep(listener->distance, sound->radius * .25f, sound->radius);
  }

  return gain;
}

/**
 * @brief The max number of generic stats the server can communicate to a client.
 */
#define MAX_STATS 32

/**
 * @brief The number of bits a stat can hold.
 */
#define MAX_STAT_BITS 32

/**
 * @brief The number of inventory slots in `PlayerState`. Must match `ITEM_TOTAL` in `bg_item`.h`.
 */
#define MAX_INVENTORY 256

static_assert(MAX_INVENTORY % 64 == 0 && MAX_INVENTORY <= 256,
              "Inventory must fit its delta mask blocks and byte-sized item tags");

/**
 * @brief Player state structures contain authoritative snapshots of the
 * player's movement, as well as the player's statistics (inventory, health,
 * etc.). The game module is free to define what the stats array actually
 * contains.
 */
typedef struct {
  /**
   * @brief Client index for this player.
   */
  uint8_t client;

  /**
   * @brief Entity index associated with this player.
   */
  int16_t entity;

  /**
   * @brief Quantized player movement state snapshot.
   */
  PMoveState pmState;

  /**
   * @brief Game-defined statistics array (health, ammo, scores, etc.).
   */
  int16_t stats[MAX_STATS];

  /**
   * @brief Tag-indexed inventory counts. Index by `GameItemTag`; 0 = not carried.
   * Health items are not stored here (they modify entity health directly).
   */
  int16_t inventory[MAX_INVENTORY];
} PlayerState;

/*
 * KEY BUTTONS
 *
 * Continuous button event tracking is complicated by the fact that two different
 * input sources (say, mouse button 1 and the control key) can both press the
 * same button, but the button should only be released when both of the
 * pressing key have been released.
 *
 * When a key event issues a button command (+forward, +attack, etc), it appends
 * its key number as a parameter to the command so it can be matched up with
 * the release.
 */

typedef enum {
  BUTTON_STATE_HELD = (1 << 0),
  BUTTON_STATE_DOWN = (1 << 1),
  BUTTON_STATE_UP   = (1 << 2)
} InputButtonState;

typedef struct {
  uint32_t keys[2]; // keys holding it down
  uint32_t downTime; // msec timestamp
  uint32_t msec; // msec down this frame
  InputButtonState state;
} InputButton;

/**
 * @brief Player movement commands, sent to the server at each client frame.
 */
typedef struct {
  uint8_t msec; // duration of the command, in milliseconds
  Vec3 angles; // the final view angles for this command
  int16_t forward, right, up; // directional intentions
  uint8_t buttons; // bit mask of buttons down
  Vec3 muzzle; // player-relative muzzle offset, sent with +attack commands
} PMoveCmd;

/**
 * @brief Autocomplete function definition. You must fill "matches"
 * with any results that match the state of the current input buffer.
 * You can fetch the current state of the typed command with the `Cmd_Arg`*
 * functions.
 *
 * @param argi The index of the argument being autocompleted.
 * @param matches The list of matches you need to write to.
 */
typedef struct List List;
typedef void (*ConsoleAutocomplete)(const uint32_t argi, List *matches);

/**
 * @brief Console variables hold mutable scalars and strings.
 */
typedef struct {
  const char *name;
  const char *defaultString;
  char *string;
  char *latchedString; // for CVAR_LATCH vars
  float value;
  int32_t integer;
  uint32_t flags;
  const char *description;
  bool modified; // set each time the cvar is changed
  ConsoleAutocomplete Autocomplete;
} Cvar;

typedef void (*CmdExecute)(void);

/**
 * @brief Console commands provide a scripting environment for users.
 */
typedef struct {
  const char *name;
  const char *description;
  CmdExecute Execute;
  ConsoleAutocomplete Autocomplete;
  const char *commands; // for alias commands
  uint32_t flags;
} Cmd;

/**
 * @brief Server multicast scope for entities and events.
 */
typedef enum {
  MULTICAST_ALL,
  MULTICAST_PHS,
  MULTICAST_PVS,
  MULTICAST_ALL_R,
  MULTICAST_PHS_R,
  MULTICAST_PVS_R
} Multicast;

/**
 * @brief Server protocol commands. The game and client game module are free
 * to implement custom commands as well (8 bits).
 */
typedef enum {
  SV_CMD_BAD,
  SV_CMD_BASELINE,
  SV_CMD_CBUF_TEXT, // [string] stuffed into client's console buffer, should be \n terminated
  SV_CMD_CONFIG_STRING, // [short] [string]
  SV_CMD_DISCONNECT,
  SV_CMD_DROP,
  SV_CMD_FRAME,
  SV_CMD_PRINT, // [byte] id [string] null terminated string
  SV_CMD_RECONNECT,
  SV_CMD_SERVER_DATA, // [long] protocol ...
  SV_CMD_DEMO_INFO, // [long] duration in ms, [byte] paused; from a demo relay, on every change
  SV_CMD_CHAT, // [byte] speaker [byte] flags [string] message; flags are the game's
  SV_CMD_VOICE, // [byte] speaker [byte] seq [byte] flags [pos] origin [byte] len [data]
  SV_CMD_PAUSE, // [byte] paused; from a practice server, on every change
  SV_CMD_CGAME, // the game may extend from here
} ServerPacketCmd;

/**
 * @brief The largest Opus payload accepted for one voice frame. Generous for 20ms of speech at any
 * sane bitrate, and small enough that a malformed length is refused before a decoder sees it.
 */
#define VOICE_MAX_PAYLOAD 128

/**
 * @brief Voice transmission flags.
 */
#define VOICE_END 0x01 // the last frame of a transmission, sent when the key is released

/**
 * @brief Client protocol commands. The game and client game module are free
 * to implement custom commands as well (8 bits).
 */
typedef enum {
  CL_CMD_BAD,
  CL_CMD_MOVE, // [user_cmd_t]
  CL_CMD_STRING, // [string] message
  CL_CMD_USER_INFO, // [user_info_string]
  CL_CMD_ENTITY_INFO, // [short] number [entity_info_string]
  CL_CMD_VOICE, // [byte] channel [byte] seq [byte] flags [byte] len [data]; the channel is the game's
  CL_CMD_CGAME, // the game may extend from here
} ClientPacketCmd;

/**
 * @brief A table of approximate normal vectors is used to save bandwidth when
 * transmitting entity angles, which would otherwise require 12 bytes.
 */
#define NUM_APPROXIMATE_NORMALS 162
extern const Vec3 approximateNormals[NUM_APPROXIMATE_NORMALS];

/**
 * @brief String manipulation functions.
 */
typedef enum {
  GLOB_FLAGS_NONE = 0,
  GLOB_CASE_INSENSITIVE = (1 << 0)
} GlobFlags;

bool GlobMatch(const char *pattern, const char *text, const GlobFlags flags);
const char *Basename(const char *path);
void Dirname(const char *in, char *out);

/**
 * @brief Copies the path `in` to `out`, of `size` bytes, without its extension: all after its last
 * '.'. A path too long for `out` is cut short to fit, rather than written past its end.
 */
void StripExtension(const char *in, char *out, size_t size);

/**
 * @brief Emoji escape sequence character.
 */
#define ESC_EMOJI           ':'

bool StrIsEmoji(const char *s);
Color ColorEsc(int32_t esc);
const char *EmojiEsc(const char *in, char *out, size_t outSize);

char *va(const char *format, ...) __attribute__((format(printf, 1, 2)));
char *vtos(const Vec3 v);

/**
 * @brief A convenience macro for printing `GameEntity` pointers in debug messages.
 */
#define etos(e) ((e) ? va("%u: %s @ %s", (e)->s.number, (e)->classname, vtos((e)->s.origin)) : "null")

// key / value info strings: a value holds a short list, such as the names of the aircraft that an
// aces aerodrome keeps, which its configstring carries
#define MAX_INFO_STRING_KEY    32
#define MAX_INFO_STRING_VALUE  256
#define MAX_INFO_STRING_STRING MAX_STRING_CHARS

// max name of a team
#define MAX_TEAM_NAME 32

const char *InfoString_Next(const char *s, char *key, char *value);

/**
 * @brief Copies the value for `key` in the info string `s` into `out`.
 * @param out The buffer to copy the value into, always terminated.
 * @param outSize The size of `out`, which the value is truncated to.
 * @return The length copied, or `-1` if `key` is not in `s`. A key present
 * with an empty value returns `0`, which `-1` is distinct from.
 */
ssize_t InfoString_Get(const char *s, const char *key, char *out, size_t outSize);
bool InfoString_Delete(char *s, const char *key);
bool InfoString_Set(char *s, const char *key, const char *value);
bool InfoString_Validate(const char *s);

/**
 * @brief The type of an AI node.
 */
typedef uint16_t GameAiNodeId;

/**
 * @brief Default filesystem initialization flags.
 */
#define FS_NONE 0x0

/**
 * @brief If set, supported archives (.pk3, .pak) in search paths will be
 * automatically loaded. Set this to false for tools that require the write
 * directory, but not read access to the Quake file system (e.g. quetoo-master).
 */
#define FS_AUTO_LOAD_ARCHIVES 0x1

typedef struct {
  void *opaque;
} File;

typedef void (*FsEnumerator)(const char *path, void *data);

/**
 * @brief Debug cateogories.
 */
typedef enum {
  DEBUG_AI           = 1 << 0,
  DEBUG_CGAME        = 1 << 1,
  DEBUG_CLIENT       = 1 << 2,
  DEBUG_COLLISION    = 1 << 3,
  DEBUG_COMMON       = 1 << 4,
  DEBUG_CONSOLE      = 1 << 5,
  DEBUG_FILESYSTEM   = 1 << 6,
  DEBUG_GAME         = 1 << 7,
  DEBUG_NET          = 1 << 8,
  DEBUG_PMOVE_CLIENT = 1 << 9,
  DEBUG_PMOVE_SERVER = 1 << 10,
  DEBUG_RENDERER     = 1 << 11,
  DEBUG_SERVER       = 1 << 12,
  DEBUG_SOUND        = 1 << 13,
  DEBUG_UI           = 1 << 14,
  DEBUG_EDITOR       = 1 << 15,
  DEBUG_INSTALLER    = 1 << 16,
  DEBUG_TOTAL        = 17, // make sure this is valid if you add more

  DEBUG_BREAKPOINT = (int32_t) (1u << 31),
  DEBUG_ALL        = (int32_t) (0xFFFFFFFF & ~DEBUG_BREAKPOINT),
} DebugFlags;
