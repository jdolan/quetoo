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

#include "config.h"

#include <assert.h>
#include <ctype.h>
#include <float.h>
#include <inttypes.h>
#include <math.h>
#include <stdbool.h>
#include <stdarg.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#if HAVE_UNISTD_H
  #include <unistd.h>
#endif

#if defined(_WIN32)
  #include <windows.h>
  #include <shlobj.h>
  #undef interface // COM headers define this, breaking Objectively struct members and macros
#endif

#if !defined(byte)
  typedef uint8_t byte;
#endif

/**
 * @return The number of elements, rather than the number of bytes.
 */
#if !defined(lengthof)
  #define lengthof(x) (sizeof(x) / sizeof(x[0]))
#endif

/**
 * @brief Indices for angle vectors.
 */
#define PITCH 0 // up / down
#define YAW   1 // left / right
#define ROLL  2 // tilt / lean

/**
 * @brief String length constants.
 */
#define MAX_STRING_CHARS  1024 // max length of a string passed to Cmd_TokenizeString
#define MAX_STRING_TOKENS 128 // max tokens resulting from Cmd_TokenizeString
#define MAX_TOKEN_CHARS   512 // max length of an individual token
#define MAX_GAME          32 // max length of a game directory name
#define MAX_QPATH         64 // max length of a Quake game path
#define MAX_OS_PATH       512 // max length of a system path

/**
 * @brief Protocol limits.
 */
#define MAX_CLIENTS  64 // this can be increased with minimal effort
#define MAX_ENTITIES 1024 // this can be increased with minimal effort
#define MAX_MODELS   1024 // model and sound indices are uint16_t on the wire
#define MAX_SOUNDS   1024
#define MAX_MUSICS   8 // per level
#define MAX_IMAGES   1024 // that the server knows about

/**
 * @brief The max length of any given output message (stdio).
 */
#define MAX_PRINT_MSG 2048

/**
 * @brief Print message levels, for filtering.
 */
#define PRINT_LOW       0x1
#define PRINT_MEDIUM    0x2
#define PRINT_HIGH      0x4
#define PRINT_CHAT      0x8
#define PRINT_ECHO      0x20

/**
 * @brief Console command flags.
 */
#define CMD_SYSTEM   0x1 // always execute, even if not connected
#define CMD_SERVER   0x2 // added by server
#define CMD_GAME     0x4 // added by game module
#define CMD_CLIENT   0x8 // added by client
#define CMD_RENDERER 0x10 // added by renderer
#define CMD_SOUND    0x20 // added by sound
#define CMD_UI       0x40 // added by user interface
#define CMD_CGAME    0x80 // added by client game module
#define CMD_AI       0x100 // added by AI module

/**
 * @brief Console variable flags.
 */
#define CVAR_CLI         0x1 // will retain value through initialization
#define CVAR_ARCHIVE     0x2 // saved to the product's config, e.g. quetoo.cfg
#define CVAR_USER_INFO   0x4 // added to userInfo when changed
#define CVAR_SERVER_INFO 0x8 // added to server_info when changed
#define CVAR_DEVELOPER   0x10 // don't allow change when connected
#define CVAR_NO_SET      0x20 // don't allow change from console at all
#define CVAR_LATCH       0x40 // save changes until server restart
#define CVAR_R_CONTEXT   0x80 // affects OpenGL context
#define CVAR_R_MEDIA     0x100 // affects renderer media filtering
#define CVAR_S_DEVICE    0x200 // affects sound device parameters
#define CVAR_S_MEDIA     0x400 // affects sound media
#define CVAR_MODULE_DEFAULT 0x800 // its default is a client game's, and the config does not save it at it
#define CVAR_R_MASK      (CVAR_R_CONTEXT | CVAR_R_MEDIA)
#define CVAR_S_MASK      (CVAR_S_DEVICE | CVAR_S_MEDIA)

/**
 * @brief Managed memory tags allow freeing of subsystem memory in batch.
 */
typedef enum {
  MEM_TAG_DEFAULT,
  MEM_TAG_SERVER,
  MEM_TAG_AI,
  MEM_TAG_GAME,
  MEM_TAG_GAME_LEVEL,
  MEM_TAG_CLIENT,
  MEM_TAG_RENDERER,
  MEM_TAG_SOUND,
  MEM_TAG_UI,
  MEM_TAG_CGAME,
  MEM_TAG_CGAME_LEVEL,
  MEM_TAG_MATERIAL,
  MEM_TAG_CMD,
  MEM_TAG_CVAR,
  MEM_TAG_COLLISION,
  MEM_TAG_POLYLIB,
  MEM_TAG_BSP,
  MEM_TAG_FS,

  MEM_TAG_TOTAL,
  MEM_TAG_ALL = -1
} MemTag;

/**
 * @brief The server, game and player movement frame rate.
 */
#define QUETOO_TICK_RATE 40
#define QUETOO_TICK_SECONDS (1.0f / QUETOO_TICK_RATE)
#define QUETOO_TICK_MILLIS  (1000 / QUETOO_TICK_RATE)

#define SECONDS_TO_MILLIS(t) ((t) * 1000.0f)
#define MILLIS_TO_SECONDS(t) ((t) / 1000.0f)

#define FRAMES_TO_SECONDS(t) (1000.0f / (t))

/**
 * @brief Brush contents bitmasks.
 * @details Lower bits are stronger, and will eat weaker brushes completely.
 */
#define CONTENTS_NONE       0x0 // brush sides may have no contents (skip, hint)
#define CONTENTS_SOLID      0x1 // opaque solids
#define CONTENTS_WINDOW     0x2 // translucent solids
#define CONTENTS_DECORATION 0x4 // does not collide, does cast shadow
#define CONTENTS_LAVA       0x8
#define CONTENTS_SLIME      0x10
#define CONTENTS_WATER      0x20
#define CONTENTS_MIST       0x40 // does not collide, does not cast shadow

#define LAST_VISIBLE_CONTENTS    CONTENTS_MIST

// remaining contents do not generate faces, and do not eat brushes
#define CONTENTS_ATMOSPHERIC  0x80
#define CONTENTS_EDITOR       0x100
#define CONTENTS_PLAYER_CLIP  0x10000 // not visible, but collides with player
#define CONTENTS_MONSTER_CLIP 0x20000 // not visible, but collides with monsters
#define CONTENTS_CURRENT_0    0x40000 // liquid current direction for physics
#define CONTENTS_CURRENT_90   0x80000
#define CONTENTS_CURRENT_180  0x100000
#define CONTENTS_CURRENT_270  0x200000
#define CONTENTS_CURRENT_UP   0x400000
#define CONTENTS_CURRENT_DOWN 0x800000
#define CONTENTS_ORIGIN       0x1000000 // removed during BSP compilation
#define CONTENTS_MONSTER      0x2000000 // should never be on a brush, only in game
#define CONTENTS_DEAD_MONSTER 0x4000000
#define CONTENTS_DETAIL       0x8000000 // details are never BSP decision nodes
#define CONTENTS_TRANSLUCENT  0x10000000 // set if any side has blend, alpha test, etc.
#define CONTENTS_LADDER       0x20000000

/**
 * @brief Leafs will have some combination of the above flags; nodes will always be negative.
 */
#define CONTENTS_NODE        -1
#define CONTENTS_BLOCK       -2

/**
 * @brief Contents masks: frequently combined contents flags.
 */
#define CONTENTS_MASK_SOLID           (CONTENTS_SOLID | CONTENTS_WINDOW)
#define CONTENTS_MASK_LIQUID          (CONTENTS_WATER | CONTENTS_LAVA | CONTENTS_SLIME)
#define CONTENTS_MASK_VISIBLE         (CONTENTS_MASK_SOLID | CONTENTS_DECORATION | CONTENTS_MASK_LIQUID | CONTENTS_MIST)
#define CONTENTS_MASK_SHADOW          (CONTENTS_SOLID | CONTENTS_DECORATION)
#define CONTENTS_MASK_CLIP            (CONTENTS_PLAYER_CLIP | CONTENTS_MONSTER_CLIP)
#define CONTENTS_MASK_MEAT            (CONTENTS_MONSTER | CONTENTS_DEAD_MONSTER)
#define CONTENTS_MASK_CURRENT_X       (CONTENTS_CURRENT_0 | CONTENTS_CURRENT_180)
#define CONTENTS_MASK_CURRENT_Y       (CONTENTS_CURRENT_90 | CONTENTS_CURRENT_270)
#define CONTENTS_MASK_CURRENT_Z       (CONTENTS_CURRENT_UP | CONTENTS_CURRENT_DOWN)
#define CONTENTS_MASK_CURRENT         (CONTENTS_MASK_CURRENT_X | CONTENTS_MASK_CURRENT_Y | CONTENTS_MASK_CURRENT_Z)
#define CONTENTS_MASK_FUNCTIONAL      (CONTENTS_MASK_CLIP | CONTENTS_ORIGIN)
#define CONTENTS_MASK_CLIP_CORPSE     (CONTENTS_MASK_SOLID | CONTENTS_PLAYER_CLIP)
#define CONTENTS_MASK_CLIP_PLAYER     (CONTENTS_MASK_CLIP_CORPSE | CONTENTS_MONSTER)
#define CONTENTS_MASK_CLIP_MONSTER    (CONTENTS_MASK_CLIP_PLAYER | CONTENTS_MONSTER_CLIP)
#define CONTENTS_MASK_CLIP_PROJECTILE (CONTENTS_MASK_SOLID | CONTENTS_MASK_MEAT)

/**
 * @brief Surface flags.
 */
#define SURF_SLICK      0x2 // affects game physics
#define SURF_SKY        0x4 // cubemap that occludes
#define SURF_LIQUID     0x8 // water, lava, slime, etc.
#define SURF_BLEND_33   0x10 // 0.33 alpha blending
#define SURF_BLEND_66   0x20 // 0.66 alpha blending
#define SURF_BLEND_100  0x40 // alpha channel blending
#define SURF_NO_DRAW    0x80 // caulk (backs of details, etc)
#define SURF_HINT       0x100 // make a primary bsp splitter
#define SURF_SKIP       0x200 // completely skip, allowing non-closed brushes
#define SURF_ALPHA_TEST 0x400 // alpha test (grates, fences, foliage, etc..)
#define SURF_PHONG      0x800 // phong interpolated lighting at compile time
#define SURF_MATERIAL   0x1000 // skip diffuse pass, draw material stages only
#define SURF_PORTAL     0x2000 // shows the view through the entity's paired portal
#define SURF_REFLECT    0x4000 // shows the world mirrored about the face's own plane
#define SURF_LOD        0x8000 // gets distant versions of fewer triangles at compile time, for land
#define SURF_METAL      0x10000 // mirrors the sky, as much as its specularmap is bright and glossy
#define SURF_BEVEL      0x20000000 // brush side is a bevel with approximate material
#define SURF_NODE       0x40000000 // brush side is a node splitter with no material

/**
 * @brief Faces with differing flags after applying this mask should not be considered
 * equal for draw elements merging.
 */
#define SURF_MASK_DRAW_ELEMENTS_CMP ~(SURF_PHONG)

/**
 * @brief Faces with these flags show a second view of the world, rendered into a layer of one
 * array texture and sampled in screen space by the face itself.
 */
#define SURF_MASK_SUBVIEW (SURF_PORTAL | SURF_REFLECT)

/**
 * @brief Faces with these flags require transparency.
 */
#define SURF_MASK_BLEND (SURF_BLEND_33 | SURF_BLEND_66 | SURF_BLEND_100)

/**
 * @brief Faces with these flags imply translucent contents.
 */
#define SURF_MASK_TRANSLUCENT (SURF_MASK_BLEND | SURF_ALPHA_TEST | SURF_MATERIAL)

/**
 * @brief Faces with these flags will not emit draw elements.
 */
#define SURF_MASK_NO_DRAW_ELEMENTS (SURF_NO_DRAW | SURF_HINT)

/**
 * @brief The absolute world bounds is +/- 32768. Positions are sent as floats, and no BSP holds the
 * bound, so it is the map compiler's alone, and a map built within a smaller one loads unchanged.
 * It is sized for large outdoor maps. The float step at the edge is 1/256, still far below
 * `TRACE_EPSILON` and the compiler's `DIST_EPSILON`.
 */
#define MIN_WORLD_COORD -32768.0
#define MAX_WORLD_COORD  32768.0
#define MAX_WORLD_AXIAL (MAX_WORLD_COORD - MIN_WORLD_COORD)

/**
 * @brief Therefore, the maximum distance across the world is the
 * sqrtf((2 * 32768.0)^2 + (2 * 32768.0)^2) = 92681.900
 */
#define MAX_WORLD_DIST 92682.0

/** @brief Near plane distance. */
#define NEAR_DIST 1.f
