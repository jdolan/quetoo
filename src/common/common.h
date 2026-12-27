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

#include <SDL3/SDL.h>

#include "shared/shared.h"

#include "atlas.h"
#include "cmd.h"
#include "console.h"
#include "cvar.h"
#include "filesystem.h"
#include "image.h"
#include "installer.h"
#include "mem.h"
#include "mem_buf.h"
#include "sys.h"
#include "thread.h"

/**
 * @brief The default game / cgame module name: the base directory that every game falls back to,
 * whose modules stand in for a game's missing ones, and whose write directory holds the configs.
 * @remarks This is not the game that the product starts in, which is `PRODUCT_GAME`.
 */
#define DEFAULT_GAME "default"

/**
 * @brief The product that this build is, `PRODUCT` (configure's `--with-product`), which is also the
 * product of a client game that names none. Each product keeps a config of its own, named for it, and
 * one that has none yet starts from this product's. So Aces, built as itself, never takes Quetoo's.
 */
#define DEFAULT_PRODUCT PRODUCT

/**
 * @brief The URL scheme that opens the product to join the server that follows it, e.g.
 * `quetoo://host:port`. Each product has its own, so that a link opens the product it is for.
 */
#define PRODUCT_URL_SCHEME PRODUCT "://"

/**
 * @brief The menu music of the default product, and of a client game that names none: a track below
 * `music/`, without its extension.
 */
#define DEFAULT_MENU_MUSIC "gtdstudio-explore"

/**
 * @brief Quake net protocol version; this must be changed when the structure
 * of core net messages or serialized data types change. The game and client
 * game maintain `PROTOCOL_MINOR` as well.
 */
#define PROTOCOL_MAJOR 2040

/**
 * @brief The IP address of the master server, where the authoritative list of
 * game servers is maintained.
 *
 * @see src/master/main.c
 */
#define HOST_MASTER "master.quetoo.org"

/**
 * @brief The product of a server that names none in its status, and of a query to the master that names
 * none. Every build from before products were named is one of Quetoo's, whichever product this build is.
 */
#define UNNAMED_PRODUCT "quetoo"

/**
 * @brief Default port for the master server.
 */
#define PORT_MASTER 1996

/**
 * @brief Default port for the client.
 */
#define PORT_CLIENT 1997

/**
 * @brief Default port for game server.
 */
#define PORT_SERVER 1998

/**
 * @brief Both the client and the server retain multiple snapshots of each
 * `GameEntity`'s state (`EntityState`) in order to calculate delta compression.
 */
#define PACKET_BACKUP 128
#define PACKET_MASK   (PACKET_BACKUP - 1)

/**
 * @brief The entity states retained for delta compression: `PACKET_BACKUP` frames of every entity.
 * The server's ring is shared by every client, so it sends a frame uncompressed rather than delta
 * it from states that may have been overwritten.
 */
#define ENTITY_STATE_BACKUP (PACKET_BACKUP * MAX_ENTITIES)
#define ENTITY_STATE_MASK   (ENTITY_STATE_BACKUP - 1)

/**
 * @brief Error categories.
 */
typedef enum {
  ERROR_DROP, // don't fully shit pants, but drop to console
  ERROR_FATAL, // program must exit
} Err;

int32_t Com_Argc(void);
char *Com_Argv(int32_t arg);

void Com_PrintInfo(const char *s);

extern const char *DEBUG_CATEGORIES[DEBUG_TOTAL];

bool Com_IsDebug(const DebugFlags debug);
const char *Com_GetDebug(void);
void Com_SetDebug(const char *debug);
const char *Com_Game(void);

/**
 * @return The game named on the command line: by `+game <name>`, or by `+set game <name>`, as it
 * was named while the game was a variable, which servers' scripts still do. Else the game that the
 * product starts in, `PRODUCT_GAME`.
 */
const char *Com_CommandLineGame(void);
const char *Com_Cgame(void);
void Com_Uuid(char *out, size_t len);
bool Com_IsValidGame(const char *game);

/**
 * @brief A callback for `Com_EnumerateGames`.
 * @param game The game's name, its directory.
 * @param dir The absolute directory that holds the game's `game.lst`.
 */
typedef void (*ComGameEnumerator)(const char *game, const char *dir, void *data);

void Com_EnumerateGames(ComGameEnumerator func, void *data);
bool Com_IsValidDownload(const char *filename);
bool Com_SetGame(const char *game, const char *cgame);

void Com_LogString(const char *str);

void Com_Debug_(const DebugFlags debug, const char *func, const char *fmt, ...) __attribute__((format(printf, 3, 4)));
void Com_Debugv_(const DebugFlags debug, const char *func, const char *fmt, va_list args) __attribute__((format(printf, 3, 0)));

void Com_Error_(Err error, const char *func, const char *fmt, ...) __attribute__((noreturn, format(printf, 3, 4)));
void Com_Errorv_(Err error, const char *func, const char *fmt, va_list args) __attribute__((noreturn, format(printf, 3, 0)));

void Com_Print(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void Com_Printv(const char *fmt, va_list args) __attribute__((format(printf, 1, 0)));

void Com_Verbose(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void Com_Verbosev(const char *fmt, va_list args) __attribute__((format(printf, 1, 0)));

void Com_Warn_(const char *func, const char *fmt, ...) __attribute__((format(printf, 2, 3)));
void Com_Warnv_(const char *func, const char *fmt, va_list args) __attribute__((format(printf, 2, 0)));

#define Com_Debug(debug, ...) Com_Debug_(debug, __func__, __VA_ARGS__)
#define Com_Debugv(debug, fmt, args) Com_Debugv_(debug, __func__, fmt, args)

#define Com_Error(error, ...) Com_Error_(error, __func__, __VA_ARGS__)
#define Com_Errorv(error, fmt, args) Com_Errorv_(error, __func__, fmt, args)

#define Com_Warn(...) Com_Warn_(__func__, __VA_ARGS__)
#define Com_Warnv(fmt, args) Com_Warnv_(__func__, fmt, args)

void Com_Init(int32_t argc, char *argv[]);
void Com_Shutdown(const char *fmt, ...) __attribute__((noreturn, format(printf, 1, 2)));
void Com_Error_f(void) __attribute__((noreturn));

// subsystems
#define QUETOO_SERVER 0x1
#define QUETOO_GAME   0x2
#define QUETOO_CLIENT 0x4
#define QUETOO_CGAME  0x8
#define QUEMAP        0x1000

/**
 * @brief Global engine structure.
 */
typedef struct {
  /**
   * @brief The command line argument count.
   */
  int32_t argc;

  /**
   * @brief The command line arguments.
   */
  char **argv;

  /**
   * @brief Milliseconds since the application was started.
   */
  uint32_t ticks;

  /**
   * @brief The initialized subsystems.
   */
  uint32_t subsystems;

  /**
   * @brief The game module that is current, e.g. `"ctf"`.
   * @details This is the state; `Com_SetGame` is the only thing that changes it.
   * Changing games tears down the game and client game modules, so it is an
   * operation rather than a value, which is why the `game` command owns it and
   * there is no cvar to assign.
   */
  char game[MAX_QPATH];

  /**
   * @brief The game module providing the client game, e.g. `"default"`.
   */
  char cgame[MAX_QPATH];

  /**
   * @brief The enabled debug categories.
   */
  DebugFlags debugMask;

  /**
   * @brief Used by `Com_Error` to detect a cyclical error condition.
   * @remarks If your Error function doesn't exit, make sure to set this to false.
   */
  bool recursiveError;

  /**
   * @brief Used by the common printing functions to spit out a file that we can
   * use to diagnose startup errors.
   */
  FILE *logFile;

  /**
   * @brief Optional log file name override within the selected game dir.
   */
  const char *logFileName;

  void (*Debug)(const DebugFlags debug, const char *msg);
  void (*Error)(Err error, const char *msg) __attribute__((noreturn));
  void (*Print)(const char *msg);
  void (*Verbose)(const char *msg);
  void (*Warn)(const char *msg);

  void (*Init)(void);
  void (*Shutdown)(const char *msg);
} Quetoo;

extern Quetoo quetoo;

uint32_t Com_WasInit(uint32_t s);
void Com_InitSubsystem(uint32_t s);
void Com_QuitSubsystem(uint32_t s);

extern Cvar *version;
extern Cvar *buildNumber;
extern Cvar *build;
extern Cvar *dedicated;
extern Cvar *developer;
extern Cvar *editor;
extern Cvar *rconAddress;
extern Cvar *rconPassword;
extern Cvar *threads;
extern Cvar *timeDemo;
extern Cvar *timeScale;
