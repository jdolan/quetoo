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

#if !defined(__CGAME_H__)
#define __CGAME_H__

#if !defined(CGAME_EXPORT)
 #if defined(_WIN32)
  #define CGAME_EXPORT __declspec(dllexport)
 #else
  #define CGAME_EXPORT extern
 #endif
#endif

#include "client/cl_types.h"
#include "common/asset.h"
#include "common/console.h"
#include "common/installer.h"
#include <Objectively/PointerArray.h>
#include <Objectively/RESTClient.h>
#include <Objectively/Vector.h>

#define CGAME_API_VERSION 84

/**
 * @brief The client game import struct imports engine functionailty to the client game.
 */
typedef struct {
  /**
   * @brief The client structure.
   */
  Client *client;

  /**
   * @brief The client state.
   */
  const ClientState *state;

  /**
   * @brief The server we're connecting/connected to.
   */
  const ClientServer *server;

  /**
   * @brief Demo recording and playback state, including `duration` for the demo currently being
   * played back (0 if none). Lives on the client-static struct rather than `client`, so it
   * survives a level load's Cl_ClearState.
   */
  const ClientDemo *demo;

  /**
   * @brief The renderer context.
   */
  const RenderContext *context;

  /**
   * @brief The renderer view definition.
   */
  RenderView *view;

  /**
   * @brief The sound stage.
   */
  SoundStage *stage;

  /**
   * @defgroup console Console
   * @{
   */

  /**
   * @brief Prints a formatted message to the configured consoles.
   */
  void (*Print)(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

  /**
   * @brief Prints a formatted message to the consoles at the given level.
   */
  void (*PrintLevel)(int32_t level, const char *fmt, ...) __attribute__((format(printf, 2, 3)));

  /**
   * @return The active debug mask.
   */
  DebugFlags (*DebugMask)(void);

  /**
   * @brief Prints a formatted debug message to the configured consoles.
   * @details If the proivided `debug` mask is inactive, the message will not be printed.
   */
  void (*Debug)(const DebugFlags debug, const char *func, const char *fmt, ...) __attribute__((format(printf, 3, 4)));

  /**
   * @brief Prints a formatted warning message to the configured consoles.
   */
  void (*Warn)(const char *func, const char *fmt, ...) __attribute__((format(printf, 2, 3)));

  /**
   * @brief Prints a formattet error message to the configured consoles.
   */
  void (*Error)(const char *func, const char *fmt, ...) __attribute__((noreturn, format(printf, 2, 3)));

  /**
   * @brief Captures a backtrace of the calling thread's stack, for diagnostic logging.
   * @param start How many innermost frames to skip (e.g. `1` to skip this call itself).
   * @param maxCount The maximum number of frames to include.
   * @return A heap-allocated string describing the stack; caller must `free()` it.
   */
  char *(*Backtrace)(uint32_t start, uint32_t maxCount);

  /**
   * @brief Collects the most recent console lines matching the given console's `level`,
   * `whence` and `scroll`, wrapped to its `width`.
   * @param console The console filter.
   * @param lines The array to receive the lines, which the caller MUST free with `Free`.
   * @param maxLines The capacity of `lines`.
   * @return The count of lines collected.
   */
  size_t (*Tail)(const Console *console, char **lines, size_t maxLines);

  /**
   * @}
   * @defgroup memory-management Memory management
   * @{
   */

  /**
   * @param tag The tag to associate the managed block with (e.g. `MEM_TAG_CGAME_LEVEL`).
   * @return A newly allocated block of managed memory under the given `tag`.
   */
  void *(*Malloc)(size_t size, MemTag tag);

  /**
   * @return A newly allocated block of managed memory, linked to `parent`.
   * @remarks The returned memory will be freed automatically when `parent` is freed.
   */
  void *(*LinkMalloc)(size_t size, void *parent);

  /**
   * @brief Reallocates the dynamic memory block `p` to the specified size.
   * @return The reallocated memory. If `p` is grown, the newly allocated region is not cleared.
   */
  void *(*Realloc)(void *p, size_t size);

  /**
   * @brief Frees the specified managed memory.
   */
  void (*Free)(void *p);

  /**
   * @brief Frees all managed memory allocated with the given `tag`.
   */
  void (*FreeTag)(MemTag tag);

  /**
   * @}
   * @defgroup threads Threads
   * @{
   */

  /**
   * @brief The client game's ThreadPool, owned by the client.
   * @remarks The client releases it when the client game is unloaded, after `Shutdown`. That
   * sets `isCancelled` on its Threads and waits for all queued and running work, so work MUST
   * NOT depend on anything that `Shutdown` frees. A long-running function SHOULD check
   * `Thread::isCancelled` and return early.
   */
  ThreadPool *threadPool;

  /**
   * @}
   * @defgroup http HTTP
   * @{
   */

  /**
   * @brief The client game's RESTClient, owned by the client.
   * @remarks Use this for all HTTP requests from cgame. Its URLSession is the client game's own,
   * but it shares its URLCache with the engine; call
   * `$(cgi.restClient->session->configuration->urlCache, removeAllCachedResponses)` to clear it.
   * When the client game is unloaded, the client cancels its requests after `Shutdown`: a
   * synchronous request then returns `0`, and an asynchronous completion runs with `0`, before
   * the module is closed.
   */
  RESTClient *restClient;

  /**
   * @}
   * @defgroup filesystem Filesystem
   * @{
   */

  /**
   * @brief Stat the given filename.
   * @param path The file path (e.g. `"maps/torn.bsp"`).
   * @param out The return value. Pass @c NULL to simply check if the file exists.
   * @return True if the @c stat was successful, false otherwise.
   */
  bool (*StatFile)(const char *path, FsStat *out);

  /**
   * @brief Opens the specified file for reading.
   * @param path The file path (e.g. `"maps/torn.bsp"`).
   */
  File *(*OpenFile)(const char *path);

  /**
   * @brief Seeks to the specified offset.
   * @param file The file.
   * @param offset The offset.
   * @return True on success, false on error.
   */
  bool (*SeekFile)(File *file, int64_t offset);

  /**
   * @brief Reads from the specified file.
   * @param file The file.
   * @param buffer The buffer into which to read.
   * @param size The size of the objects to read.
   * @param count The count of the objects to read.
   * @return The number of objects read, or -1 on failure.
   */
  int64_t (*ReadFile)(File *file, void *buffer, size_t size, size_t count);

  /**
   * @brief Opens the specified file for writing.
   * @param path The file path (e.g. `"maps.ui.list"`).
   */
  File *(*OpenFileWrite)(const char *path);

  /**
   * @brief Overwrites `size` bytes at `offset` within `path`, in the write directory, without
   * truncating or otherwise disturbing the rest of the file.
   * @param path The file path (e.g. `"demos/foo.demo"`).
   * @param data The bytes to write.
   * @param size The number of bytes to write.
   * @param offset The byte offset within the file to write at.
   * @return True on success, false on error.
   */
  bool (*WriteFileAt)(const char *path, const void *data, size_t size, int64_t offset);

  /**
   * @brief Writes `count` objects of size `size` from `buffer` to `file`.
   * @param file The file.
   * @param buffer The buffer to write from.
   * @param size The size of the objects to write.
   * @param count The count of the objecst to write.
   * @return The number of objects written, or `-1` on error.
   */
  int64_t (*WriteFile)(File *file, const void *buffer, size_t size, size_t count);

  /**
   * @brief Closes the specified file.
   * @param file The file.
   * @return True on success, false on error.
   */
  bool (*CloseFile)(File *file);

  /**
   * @brief Deletes the specified file from the write directory.
   * @param path The file path (e.g. `"demos/foo.demo"`).
   * @return True on success, false on error.
   */
  bool (*DeleteFile)(const char *path);

  /**
   * @brief Loads the file resource at `path` into the buffer pointed to by `buffer`.
   * @param path The file path (Quake path, e.g. `"pics/ch1"`).
   * @param buffer The destination buffer, which is allocated by this function.
   * @return The size of the file, in bytes, or `-1` on error.
   */
  int64_t (*LoadFile)(const char *path, void **buffer);

  /**
   * @brief Frees a buffer previously returned from `LoadFile`.
   * @param buffer The buffered file contents.
   */
  void (*FreeFile)(void *buffer);

  /**
   * @brief Enumerates files matching `pattern`, calling the given function.
   * @param pattern A Unix glob style pattern.
   * @param enumerator The enumerator function.
   * @param data User data.
   */
  void (*EnumerateFiles)(const char *pattern, FsEnumerator enumerator, void *data);

  /**
   * @return The game that is current, which MAY differ from the module that provides the client
   * game: a game with no client game of its own runs `default`'s.
   */
  const char *(*Game)(void);

  /**
   * @return The real directory or archive that the given file resolves in, or `NULL`. A file that
   * a game provides is in that game's directory; one that it inherits from `default` is in that.
   */
  const char *(*RealDir)(const char *filename);

  /**
   * @brief Calls `enumerator` once for each installed game, with its name and the absolute
   * directory that holds its `game.lst`. A directory with no `game.lst` is not a game.
   * @param enumerator The enumerator function.
   * @param data User data.
   */
  void (*EnumerateGames)(ComGameEnumerator enumerator, void *data);

  /**
   * @}
   * @defgroup console-variables Console variables & commands
   * @{
   */

  /**
   * @brief Resolves a console variable, creating it if not found.
   * @param name The variable name.
   * @param value The variable value string.
   * @param flags The variable flags (e.g. `CVAR_ARCHIVE`).
   * @param desc The variable description for builtin console help.
   * @return The console variable.
   */
  Cvar *(*AddCvar)(const char *name, const char *value, uint32_t flags, const char *desc);

  /**
   * @brief Resolves a console variable that is expected to be defined by the engine.
   * @return The predefined console variable.
   */
  Cvar *(*GetCvar)(const char *name);

  /**
   * @return The integer value of the console variable with the given name.
   */
  int32_t (*GetCvarInteger)(const char *name);

  /**
   * @return The string value of the console variable with the given name.
   */
  const char *(*GetCvarString)(const char *name);

  /**
   * @return The floating point value of the console variable with the given name.
   */
  float (*GetCvarValue)(const char *name);

  /**
   * @brief Sets the console variable by `name` to `value`.
   */
  Cvar *(*SetCvarInteger)(const char *name, int32_t value);

  /**
   * @brief Sets the console variable by `name` to `string`.
   */
  Cvar *(*SetCvarString)(const char *name, const char *string);

  /**
   * @brief Sets the console variable by `name` to `value`.
   */
  Cvar *(*SetCvarValue)(const char *name, float value);

  /**
   * @brief Forces the console variable to take the value of the string immediately.
   * @param name The variable name.
   * @param string The variable string.
   * @return The modified variable.
   */
  Cvar *(*ForceSetCvarString)(const char *name, const char *string);

  /**
   * @brief Forces the console variable to take the given value immediately.
   * @param name The variable name.
   * @param value The variable value.
   * @return The modified variable.
   */
  Cvar *(*ForceSetCvarValue)(const char *name, float value);

  /**
   * @brief Gives the console variable by `name` this client game's default, for its own scale or
   * style. Its value follows unless the player changed it, and the config does not save it at it.
   * @return The variable, or `NULL` if it has not been registered.
   */
  Cvar *(*SetCvarDefault)(const char *name, const char *value);

  /**
   * @brief Gives the console variable by `name` back the engine's default, `value`, which
   * `SetCvarDefault` replaced, as this client game shuts down.
   */
  Cvar *(*RestoreCvarDefault)(const char *name, const char *value);

  /**
   * @brief Toggles the console variable by `name`.
   */
  Cvar *(*ToggleCvar)(const char *name);

  /**
   * @brief Registers and returns a console command.
   * @param name The command name (e.g. `"wave"`).
   * @param function The command function.
   * @param flags The command flags (e.g. `CMD_CGAME`).
   * @param desc The command description for builtin console help.
   * @return The console command.
   */
  Cmd *(*AddCmd)(const char *name, CmdExecute function, uint32_t flags, const char *desc);

  /**
   * @brief Returns the tokenized argument at the given index, as set by the most recent
   * command invocation (see `Cmd_TokenizeString`). Used within `ConsoleAutocomplete` callbacks
   * to inspect the partial input being completed.
   * @param arg The argument index (0 is the command or cvar name itself).
   * @return The argument string, or the empty string if `arg` is out of range.
   */
  const char *(*Argv)(int32_t arg);

  /**
   * @brief Appends a match to `matches` for console tab completion (see `ConsoleAutocomplete`).
   * @param matches The list of matches to append to.
   * @param name The match itself, substituted into the input buffer.
   * @param description The value printed to the screen, or `NULL` to print `name`.
   */
  void (*AutocompleteMatch)(List *matches, const char *name, const char *description);

  /**
   * @brief Appends the specified string to the command buffer.
   */
  void (*Cbuf)(const char *s);

  /**
   * @}
   * @defgroup installer Installer
   * @{
   */

  /**
   * @brief Answers the question the installer is asking, as posed by
   * `CGameExport::UpdateInstaller`.
   * @details `INSTALLER_BIN_AVAILABLE` asks whether to install an available
   * update, and `INSTALLER_BIN_STAGED` then asks whether to restart at once to
   * apply it. The installer blocks on each until this is called. Declining
   * either applies to this run only, so nobody is quietly opted in or out.
   */
  void (*InstallerConsent)(bool accept);

  /**
   * @}
   * @defgroup ui User interface
   * @{
   */

  /**
   * @brief Resolves the current Theme.
   */
  Theme *(*Theme)(void);

  /**
   * @return The ViewController currently at the top of the stack.
   */
  ViewController *(*TopViewController)(void);

  /**
   * @brief Pushes the specified ViewController to the user interface.
   */
  void (*PushViewController)(ViewController *viewController);

  /**
   * @brief Pops all higher ViewControllers from the user interface to make the selected one visible.
   */
  void (*PopToViewController)(ViewController *viewController);

  /**
   * @brief Pops the top ViewController from the user interface.
   */
  void (*PopViewController)(void);

  /**
   * @brief Pops all ViewControllers from the user interface.
   */
  void (*PopAllViewControllers)(void);

  /**
   * @brief Installs the ViewController drawn beneath the menus while in play, or `NULL`
   * to remove it. Its View receives View::updateBindings with each frame from
   * Cg_UpdateScreen; the client draws it, and forwards it View::updateBindings with `NULL`
   * data on device resets, which its Views MUST tolerate.
   */
  void (*SetHudViewController)(ViewController *viewController);

  /**
   * @brief Update the loading progress during media loading.
   * @param percent The percent. Positive values for absolute, negaitve for relative increment.
   * @param status The status message.
   */
  void (*LoadingProgress)(int32_t percent, const char *status);

  /**
   * @}
   * @defgroup input Input
   * @{
   */

  /**
   * @brief Resolves the next key after `from` that references `bind`.
   * @param from The key to search from (`SDL_SCANCODE_UNKNOWN` to begin).
   * @param bind The key binding to search for.
   * @return The next key bound to `bind`.
   */
  SDL_Scancode (*KeyForBind)(SDL_Scancode from, const char *bind);

  /**
   * @return The human readable name of the given `key`, or of a chord such as `shift+m`.
   */
  const char *(*KeyName)(SDL_Scancode key);

  /**
   * @brief Binds or unbinds `key`.
   * @param key The key or chord to bind or unbind. See `KEY_CHORD`.
   * @param bind The binding, or `NULL` to unbind.
   */
  void (*BindKey)(SDL_Scancode key, const char *bind);

  /**
   * @brief Binds `key` to `bind`, unless the player has bound it already.
   * @param key The key or chord name, as the `bind` command takes it (e.g. `"left shift"`, `"shift+m"`).
   * @param bind The binding.
   */
  void (*BindDefault)(const char *key, const char *bind);

  /**
   * @return The count of connected joysticks and gamepads.
   */
  int32_t (*NumJoysticks)(void);

  /**
   * @brief Describes the connected joystick or gamepad at `index`, for a menu.
   * @return True if there is one.
   */
  bool (*JoystickInfo)(int32_t index, ClientJoystickInfo *info);

  /**
   * @return The position of the `device`'s `axis`, from -1 to 1, or from 0 to 1 for a trigger, as
   * it reads before any binding, or 0 if the device is not connected.
   */
  float (*JoystickAxis)(const char *device, const char *axis);

  /**
   * @brief Copies the binding of the `device`'s `axis`.
   * @return True if it is bound.
   */
  bool (*AxisBinding)(const char *device, const char *axis, ClientAxisBinding *binding);

  /**
   * @brief Binds the axis that `binding` names, replacing any binding it has.
   */
  void (*BindAxis)(const ClientAxisBinding *binding);

  /**
   * @brief Unbinds the `device`'s `axis`.
   */
  void (*UnbindAxis)(const char *device, const char *axis);

  /**
   * @brief Set the keyboard input destination.
   */
  void (*SetKeyDest)(ClientKeyDest dest);

  /**
   * @brief Returns the current keyboard input destination.
   */
  ClientKeyDest (*GetKeyDest)(void);

  /**
   * @brief Register a button as being held down.
   */
  void (*KeyDown)(InputButton *b);

  /**
   * @brief Register a button as being released.
   */
  void (*KeyUp)(InputButton *b);

  /**
   * @brief Returns the fraction of the command interval for which the key was down.
   */
  float (*KeyState)(InputButton *key, uint32_t cmdMsec);

  /**
   * @}
   * @defgroup servers Server browser
   * @{
   */

  /**
   * @return The list of known servers (`ClientServerInfo`).
   */
  PointerArray *(*Servers)(void);

  /**
   * @brief Refreshes the list of known servers from the master and LAN.
   */
  void (*GetServers)(void);

  /**
   * @brief Starts or stops polling the known servers for their status and ping, about once per
   * second. A server browser SHOULD poll only while it is visible.
   * @param poll True to start polling, false to stop.
   */
  void (*PollServers)(bool poll);

  /**
   * @return The known status of the server being connected to or played on, or `NULL` if there
   * is none. The client queries it with each connection attempt, so an entry may not have been
   * answered yet: `name` is set once it has. The entry belongs to the server list and MUST NOT be
   * held across frames.
   */
  const ClientServerInfo *(*ServerInfo)(void);

  /**
   * @brief Initiates the connection sequence to the specified server address.
   * @param addr The network server address.
   */
  void (*Connect)(const NetAddr *addr);

  /**
   * @param map The map.
   * @param scenario The scenario played on the map, or `NULL` or empty. The mapshots named for it, as
   * `mapshots/<map>/<scenario>*.jpg`, where there are any; else the map's.
   * @return The list of mapshots (char *) for the given map.
   */
  List *(*Mapshots)(const char *map, const char *scenario);

  /**
   * @}
   * @defgroup network Network messaging
   * @{
   */

  /**
   * @return The configuration string at `index`.
   */
  char *(*ConfigString)(int32_t index);

  /**
   * @brief Reads up to `len` bytes of data from the last received network message into `buf`.
   */
  void (*ReadData)(void *buf, size_t len);

  /**
   * @brief Reads a character from the last received network message.
   * @return The character.
   */
  int32_t (*ReadChar)(void);

  /**
   * @brief Reads a byte from the last received network message.
   * @return The byte.
   */
  int32_t (*ReadByte)(void);

  /**
   * @brief Reads a short integer from the last received network message.
   * @return The short integer.
   */
  int32_t (*ReadShort)(void);

  /**
   * @brief Reads a long integer from the last received network message.
   * @return The long integer.
   */
  int32_t (*ReadLong)(void);

  /**
   * @brief Reads a null-terminated string from the last received network message.
   * @return The string.
   * @remarks The returned value is statically allocated. Do not free it.
   */
  char *(*ReadString)(void);

  /**
   * @brief Reads a vector (float) from the last received network message.
   * @return The vector.
   */
  float (*ReadFloat)(void);

  /**
   * @brief Reads a positional vector from the last received network message.
   */
  Vec3 (*ReadPosition)(void);

  /**
   * @brief Reads a 32 bit precision directional vector from the last received network message.
   */
  Vec3 (*ReadDir)(void);

  /**
   * @brief Reads a 16 bit precision angle from the last received network message.
   */
  float (*ReadAngle)(void);

  /**
   * @brief Reads a 16 bit precision angle triplet from the last received network message.
   */
  Vec3 (*ReadAngles)(void);

  /**
   * @brief Sends an entity info string to the server, creating, updating, or deleting an entity.
   * @param number The entity number, or -1 to create a new entity.
   * @param entity The entity definition, or `NULL` to delete the entity.
   */
  void (*WriteEntityInfoCommand)(int16_t number, const Entity *entity);

  /**
   * @}
   * @defgroup collision Collision model
   * @{
   */

  /**
   * @return The BSP model for the currrently loaded map.
   */
  const CollisionBsp *(*Bsp)(void);

  /**
   * @brief Returns the worldspawn entity definition.
   * @return The worldspawn entity definition.
   */
  const Entity *(*Worldspawn)(void);

  /**
   * @brief Finds the entity pair for `key` within the specifed entity.
   * @param entity The entity.
   * @param key The entity key.
   * @return The entity pair for the specified key within entity.
   * @remarks This function will always return non-`NULL` for convenience. Check the
   * parsed types on the returned pair to differentiate "not present" from "0."
   */
  const Entity *(*EntityValue)(const Entity *entity, const char *key);

  /**
   * @brief Reads a scenario's title, the `message` of its worldspawn, from its file.
   * @param bsp The Quake path of the map's BSP, `maps/<map>.bsp`.
   * @param scenario The scenario's name.
   * @param title The title.
   * @param size The size of `title`.
   * @return True if the scenario has a file with a title.
   */
  bool (*ScenarioTitle)(const char *bsp, const char *scenario, char *title, size_t size);

  /**
   * @brief Returns a new entity list with keys from src assigned into a copy of dst.
   * @details Keys already present in dst take priority; keys only in src are appended.
   *   Analogous to JavaScript's `Object.assign(dst, src)`.
   * @return A newly allocated entity list; the caller must free with `Entity_Free`.
   */
  Entity *(*EntityAssign)(const Entity *dst, const Entity *src);

  /**
   * @brief Finds all brushes within the specified entity.
   * @param entity The entity.
   * @return A pointer array of brushes originally defined within `entity`.
   * @remarks This function returns the brushes within an entity as it was defined
   * in the source .map file. Even `func_group` and other entities which have their
   * brushes merged into `worldspawn` during the compilation step are fully supported.
   */
  Vector *(*EntityBrushes)(const Entity *entity);

  /**
   * @brief Allocates a new entity definition. Used primarily by the editor.
   * @return A new entity definition.
   */
  Entity *(*AllocEntity)(void);

  /**
   * @brief Frees an entity definition. Used primarily by the editor.
   * @param entity The entity definition to free.
   */
  void (*FreeEntity)(Entity *entity);

  /**
   * @brief Sets a key/value pair on the specified entity.
   * @param entity The entity, or `NULL` to allocate a new entity.
   * @param key The key.
   * @param field The parsed type.
   * @param value The value.
   * @return The entity.
   */
  Entity *(*SetEntityKeyValue)(Entity *entity, const char *key, EntityParsed field, const void *value);

  /**
   * @brief Sets the key and the value of a single entity pair, and parses the value.
   * @param pair The pair.
   * @param key The key.
   * @param string The value.
   * @return The pair.
   */
  Entity *(*SetEntityPair)(Entity *pair, const char *key, const char *string);

  /**
   * @brief Serializes the entity to an info string.
   * @param entity The entity.
   * @return The info string. The caller must free this.
   */
  char *(*EntityToInfoString)(const Entity *entity);

  /**
   * @brief Deserializes an entity from an info string.
   * @param str The info string.
   * @return A newly allocated entity. The caller must free this with FreeEntity.
   */
  Entity *(*EntityFromInfoString)(const char *str);

  /**
   * @brief Parses entity definitions, such as the map list format of `maps.lst` or `ai.lst`.
   * @param entityString The entity definitions.
   * @return A list of `Entity *`, each to be freed with `FreeEntity`.
   */
  List *(*LoadEntities)(const char *entityString);

  /**
   * @return The contents mask at the specified point.
   * @param point The point to test.
   * @remarks This checks the world model and all known solid entities.
   */
  int32_t (*PointContents)(const Vec3 point);

  /**
   * @return The contents mask of all leafs within the specified box.
   * @param bounds The bounding box to test.
   * @remarks This checks the world model and all known solid entities.
   */
  int32_t (*BoxContents)(const Box3 bounds);

  /**
   * @brief Populates the list of leafs the specified bounding box touches.
   * @param bounds The bounds in world space.
   * @param list The list of leaf numbers to populate.
   * @param length The maximum number of leafs to return.
   * @param topNode If not null, this will contain the top node for the box.
   * @param headNode The head node to recurse from.
   * @param matrix The matrix by which to transform planes.
   * @return The number of leafs accumulated to the list.
   */
  size_t (*BoxLeafnums)(const Box3 bounds, int32_t *list, size_t length, int32_t *topNode, int32_t headNode);

  /**
   * @return True if `point` resides inside `brush`, falses otherwise.
   * @param point The point to test.
   * @param brush The brush to test against.
   * @remarks This function is useful for testing points against non-solid brushes
   * from brush entities. For general purpose collision detection, use PointContents.
   */
  bool (*PointInsideBrush)(const Vec3 point, const CollisionBrush *brush);

  /**
   * @brief Traces from `start` to `end`, clipping to all known solids matching the given `contents` mask.
   * @param start The trace start point.
   * @param end The trace end point.
   * @param bounds The trace bounds, or `Box3_Zero()` for point/line trace.
   * @param skip The entity to skip.
   * @param contents Solids matching this mask will clip the returned trace.
   * @return A trace result.
   */
  CollisionTrace (*Trace)(const Vec3 start, const Vec3 end, const Box3 bounds, const ClientEntity *skip, int32_t contents);

  /**
   * @brief Traces a point ray from `start` to `end` against a single brush.
   * @param start The trace start point.
   * @param end The trace end point.
   * @param brush The brush to test.
   * @return A trace result. Check `startSolid` to detect the view origin being inside the brush.
   */
  CollisionTrace (*TraceToBrush)(const Vec3 start, const Vec3 end, const CollisionBrush *brush);

  /**
   * @brief Traces a box against a BSP head node alone, such as the world's, 0, or an inline model's
   * where it spawns. No entity clips the trace.
   * @param start The trace start point.
   * @param end The trace end point.
   * @param bounds The trace bounds, or `Box3_Zero()` for a point trace.
   * @param headNode The head node to trace against.
   * @param contents Solids matching this mask will clip the returned trace.
   * @return A trace result.
   */
  CollisionTrace (*BoxTrace)(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents);

  /**
   * @brief Returns the leaf number containing the specified point.
   * @param p The point.
   * @param headNode The head node to recurse from, or 0 for the world.
   * @return The leaf number, or -1 if outside.
   */
  int32_t (*PointLeafnum)(const Vec3 p, int32_t headNode);

  /**
   * @}
   * @defgroup sound Sound
   * @{
   */

  /**
   * @brief Loads a sound sample by the given name.
   * @param name The sample name or alias (e.g. `"weapons/bfg/fire"`, `"common/gurp"`).
   * @param context The asset context, e.g. `ASSET_CONTEXT_SOUNDS`, `ASSET_CONTEXT_PLAYERS`.
   * @return The loaded sample.
   */
  SoundSample *(*LoadSample)(const char *name, AssetContext context);

  /**
   * @brief Loads a sound sample for the given player model and name.
   * @param model The player model name (e.g. `"enforcer"`).
   * @param soundSet The player model's sound set (e.g. `"male"`, `"female"`, `"cyborg"`).
   * @param name The sample name (e.g. `"*gurp"`).
   * @return The loaded sample, which may be an aliased common sample.
   */
  SoundSample *(*LoadClientModelSample)(const char *model, const char *soundSet, const char *name);

  /**
   * @brief Precache all sound samples for a given player model.
   */
  void (*LoadClientModelSamples)(const char *model, const char *soundSet);

  /**
   * @brief Adds a sound sample to the playback queue.
   * @param stage The sound stage.
   * @param play The play sample.
   */
  void (*AddSample)(SoundStage *stage, const SoundPlaySample *play);

  /**
   * @brief Plays, of the level's music, only the tracks whose names begin with the prefix, such as a directory below
   * `music/` with its slash, from the next track on; or all of them, for the empty prefix, or while it has none of them.
   * @param now True to begin the next at once, if one is playing that the prefix leaves out.
   */
  void (*FilterMusic)(const char *prefix, bool now);

  /**
   * @brief Begins a voice transmission on `channel`, which the game defines.
   */
  void (*StartVoice)(uint8_t channel);

  /**
   * @brief Ends a voice transmission.
   */
  void (*StopVoice)(void);

  /**
   * @brief Returns raw RMS, gain-adjusted RMS and peak for the active capture device.
   */
  SoundCaptureLevel (*CaptureLevel)(void);

  /**
   * @}
   * @defgroup video Video
   * @{
   */

  /**
   * @brief Creates a Framebuffer from @p info, scaled to the current render
   * scale and, with a depth attachment, forced to the shared scene sample count.
   * @param info Framebuffer creation parameters. @p info->size is a logical
   *   (point) size; it's scaled internally by the display's pixel density and
   *   by r_framebufferScale. @p info->sampleCount is overridden: to match the
   *   main scene's for a framebuffer with a depth attachment, since the shared
   *   mesh/bsp pipelines are built with that exact sample count baked in; and to
   *   one sample for one without, which only a full-screen pass, such as a
   *   view's `postFramebuffer`, draws. All other fields (attachments, formats,
   *   clear values) are used as given.
   * @return The framebuffer.
   */
  Framebuffer *(*CreateFramebuffer)(const GPU_FramebufferCreateInfo *info);

  /**
   * @brief Returns @p framebuffer if it is what CreateFramebuffer would make from
   * @p info now, or else releases it and creates one.
   * @details A framebuffer's size is scaled, so it is not the size asked for, and its
   * sample count follows `r_antialias`. Compare a framebuffer with neither: keep the
   * one this returns, each frame.
   * @param framebuffer The framebuffer, or `NULL` for none yet.
   * @param info Framebuffer creation parameters, as for CreateFramebuffer.
   * @return @p framebuffer, or the framebuffer made in its place.
   */
  Framebuffer *(*ResizeFramebuffer)(Framebuffer *framebuffer, const GPU_FramebufferCreateInfo *info);

  /**
   * @brief Destroys the specified framebuffer, releasing its resources.
   * @param framebuffer The framebuffer to destroy.
   */
  void (*DestroyFramebuffer)(Framebuffer *framebuffer);

  /**
   * @}
   * @defgroup media Renderer media
   * @{
   */

  /**
   * @brief Loads a surface by `name` into the `SDL_Surface` `surface`.
   * @param name The image name (e.g. `"pics/ch1"`).
   * @return The surface, or `NULL` if it could not be loaded.
   */
  SDL_Surface *(*LoadSurface)(const char *name);

  /**
   * @brief Loads a surface from the given constant memory.
   * @param data The image data.
   * @param len The length of data.
   * @return The surface, or `NULL` if it could not be loaded.
   */
  SDL_Surface *(*LoadSurfaceFromData)(const void *data, size_t len);

  /**
   * @brief Applies a Gaussian blur to the specified surface, in-place.
   * @param surf The surface to blur.
   * @param radius The blur radius in pixels.
   */
  void (*BlurSurface)(SDL_Surface *surf, int32_t radius);

  /**
   * @brief Loads the image with the given name and type.
   * @param name The image name, e.g. `"pics/health"`.
   * @param type The image type, e.g. `IT_PIC`.
   * @return The image.
   * @remarks This function never returns `NULL`, but instead will return the null texture.
   */
  RenderImage *(*LoadImage)(const char *name, RenderImageType type);

  /**
   * @brief Loads or creates an image atlas.
   * @param name The name to give to the atlas, e.g. `"cg_particle_atlas"`
   * @return The atlas that has been created.
   */
  RenderAtlas *(*LoadAtlas)(const char *name);

  /**
   * @brief Load an image into an atlas. The atlas must be [re]compiled.
   * @param atlas The atlas to add an image to.
   * @param image The image to add to the atlas.
   * @return The atlas image, or a placeholder if the image could not be loaded.
   */
  RenderAtlasImage *(*LoadAtlasImage)(RenderAtlas *atlas, const char *name, RenderImageType type);

  /**
   * @brief Compiles the specified atlas, preparing all atlas images it contains for rendering.
   * @param atlas The atlas to stitch together and produce the image for.
   */
  void (*CompileAtlas)(RenderAtlas *atlas);

  /**
   * @brief Creates an animation.
   * @param name The name to give to the animation, e.g. `"cg_flame_1"`
   * @param numImages The number of images in the image pointer list.
   * @param images The image pointer list.
   * @return The animation that has been created.
   */
  RenderAnimation *(*CreateAnimation)(const char *name, int32_t numImages, const RenderImage **images);

  /**
   * @brief Loads the material with the given name.
   * @param name The material name, e.g. `"rocket/skin"`.
   * @param context The asset context, e.g. `ASSET_CONTEXT_PLAYERS`.
   * @return The material.
   */
  RenderMaterial *(*LoadMaterial)(const char *name, AssetContext context);

  /**
   * @brief Loads the material as `LoadMaterial` does, or, if it is loaded, reads its file and its textures again.
   * @param name The material name.
   * @param context The asset context.
   * @return The material, which is the one that was loaded, and that models hold, but whose `def` is replaced.
   */
  RenderMaterial *(*ReloadMaterial)(const char *name, AssetContext context);

  /**
   * @brief Returns the first `STAGE_LIGHT` stage of the material, or `NULL`.
   * @param material The material.
   * @return The light stage, or `NULL`.
   */
  MaterialStage *(*MaterialLightStage)(const Material *material);

  /**
   * @brief Places the lights of the brush sides whose material has a `STAGE_LIGHT` stage, as
   * quemap places them.
   * @param file The BSP file.
   * @param materials The materials to read the light stages from, indexed by BSP material.
   * @param material The BSP material index to place lights for, or `-1` for all materials.
   * @param lights The Vector of `MaterialLight` to append to.
   * @return The number of lights appended.
   */
  size_t (*MaterialLights)(const BspFile *file, Material *const *materials, int32_t material, Vector *lights);

  /**
   * @brief Resolves the default color of a stage light that does not specify `light.color`.
   * @param material The material.
   * @param stage The light stage.
   * @return The color, as quemap resolves it.
   */
  Vec3 (*MaterialLightColor)(const Material *material, const MaterialStage *stage);

  /**
   * @brief Appends a new stage to the material, which draws its diffusemap.
   * @param material The collision material.
   * @return The new stage.
   * @remarks The renderer stages MUST be reloaded with `ReloadMaterialStages` after this.
   */
  MaterialStage *(*AddMaterialStage)(Material *material);

  /**
   * @brief Removes and frees the stage of the material.
   * @param material The collision material.
   * @param stage The stage.
   * @remarks The renderer stages MUST be reloaded with `ReloadMaterialStages` after this.
   */
  void (*RemoveMaterialStage)(Material *material, MaterialStage *stage);

  /**
   * @brief Finalizes a stage after its flags or asset change, and resolves its assets.
   * @param material The collision material.
   * @param stage The stage.
   * @return True if the stage assets were resolved.
   */
  bool (*ResolveMaterialStage)(Material *material, MaterialStage *stage);

  /**
   * @brief Resolves the render stages of the material again from its collision material.
   * @param material The material.
   * @remarks Any `RenderStage` pointer to the material, such as a flare, is invalid after this.
   */
  void (*ReloadMaterialStages)(RenderMaterial *material);

  /**
   * @brief Loads the model with the given name.
   * @param name The model name (e.g. `"models/rocket/tris"`).
   * @return The model.
   */
  RenderModel *(*LoadModel)(const char *name);

  /**
   * @return The world model for the currently loaded level.
   */
  RenderModel *(*WorldModel)(void);

  /**
   * @brief Creates a buffer of the instances, for an entity to draw its mesh model at every one of
   * in a single call. The buffer is media, which the level's load pass frees unless it was created
   * in it, and the next one's does.
   * @param instances The instances, or `NULL` for a buffer of `count` room, for `UpdateInstanceBuffer`.
   * @param count The count of instances, or of room for them.
   */
  RenderInstanceBuffer *(*CreateInstanceBuffer)(const RenderInstance *instances, int32_t count);

  /**
   * @brief Replaces the instances of the buffer, which grows as they require.
   */
  void (*UpdateInstanceBuffer)(RenderInstanceBuffer *buffer, const RenderInstance *instances, int32_t count);

  /**
   * @brief Frees the buffer at once, which no entity may draw again.
   */
  void (*FreeInstanceBuffer)(RenderInstanceBuffer *buffer);

  /**
   * @}
   * @defgroup scene Scene management
   * @{
   */

  /**
   * @brief Initializes the view, preparing it for a new frae.
   */
  void (*InitView)(RenderView *view);

  /**
   * @brief Adds an entity to the scene for the current frame.
   * @return The added entity.
   */
  RenderEntity *(*AddEntity)(RenderView *view, const RenderEntity *e);

  /**
   * @brief Adds an instantaneous light to the scene for the current frame.
   */
  void (*AddLight)(RenderView *view, const RenderLight *l);

  /**
   * @brief Adds a sprite to the scene for the current frame.
   */
  RenderSprite *(*AddSprite)(RenderView *view, const RenderSprite *p);

  /**
   * @brief Adds a beam to the scene for the current frame.
   */
  RenderBeam *(*AddBeam)(RenderView *view, const RenderBeam *p);

  /**
   * @brief Adds a decal to the scene.
   */
  void (*AddDecal)(RenderView *view, const RenderDecal *decal);

  /**
   * @brief Adds a portal to the scene.
   * @details The renderer places the portal's own camera and repeats @p view's scene into it
   * once the scene is complete, so this may be called at any point while populating. Offer every
   * portal of the world: a view holds far fewer than a map may contain, and keeps the nearest,
   * evicting the farthest to make room.
   * @param matrix The model matrix of the entity drawing the portal's face, or the identity for
   * one on worldspawn or on anything else that does not move. A portal face's frame is baked in
   * the space of the model that draws it, so this is what carries it into the world.
   */
  void (*AddPortal)(RenderView *view, RenderSubview *portal, const Mat4 matrix);

  /**
   * @brief Draws the player model view.
   */
  void (*DrawPlayerModelView)(RenderView *view);

  /**
   * @brief Draws a material as the world is drawn, on a square of 256 units in the XZ plane about the origin, which faces -Y, and
   * exposes and tone maps it into the view's `postFramebuffer`.
   * @param view The view, whose lights MUST have `R_LIGHT_NO_SHADOW`.
   * @param scale The world units that a texel of the diffusemap covers, as a map's texture scale.
   * @param sky The name of the sky that lights the square and that metal mirrors, or empty for a grey one.
   */
  void (*DrawMaterialView)(RenderView *view, RenderMaterial *material, float scale, const char *sky);

  /**
   * @brief Writes the frame last rendered to the path, a `.png` in the write directory, before it returns.
   * @return True if it was written.
   */
  bool (*SaveScreenshot)(const char *path);

  /**
   * @brief Draw 3D lines between the given point pairs.
   * @param mode The mode, e.g. `SDL_GPU_PRIMITIVETYPE_LINESTRIP`, `SDL_GPU_PRIMITIVETYPE_LINELIST`, ..
   * @param points The points array, in pairs.
   * @param count The length of points.
   * @param color Color.
   * @param depthTest Depth test.
  */
  void (*Draw3DLines)(SDL_GPUPrimitiveType mode, const Vec3 *points, size_t count, const Color color, bool depthTest);

  /**
   * @brief Draw a 3D bbox at the given coordinates.
   * @param bounds Box.
   * @param color Color.
   * @param depthTest Depth test.
  */
  void (*Draw3DBox)(const Box3 bounds, const Color color, bool depthTest);

  /**
   * @}
   */
} CGameImport;

/**
 * @brief The client game export struct exports client game functionality to the engine.
 */
typedef struct CGameExport {

  /**
   * @brief The `CGAME_API_VERSION` this module was built against.
   * @details The client refuses a module whose version does not match its own,
   * because every field below moves when the import or export struct changes.
   */
  int32_t apiVersion;

  /**
   * @brief The `PROTOCOL_MINOR` this module speaks.
   * @details Minor protocol is game module behaviour rather than engine wire
   * format, so a server and a client running different modules are told apart
   * here rather than by the major protocol.
   */
  int32_t protocol;

  /**
   * @brief The name of the game module this image implements, e.g. `"ctf"`.
   * @details The client compares this against the game directory the server
   * advertises. It must come from the module itself, because the search path and
   * the `game` cvar say only which module was *asked* for: `Sys_OpenLibrary`
   * resolves `cgame.so` through the whole search path, so a client missing a mod
   * silently loads `default/cgame.so` instead and would otherwise read the
   * server's stats against the wrong layout.
   */
  const char *name;

  /**
   * @brief The channel for automatic voice activity, interpreted only by the game.
   */
  uint8_t defaultVoiceChannel;

  /**
   * @defgroup cg-lifecycle Lifecycle
   * @{
   */

  /**
   * @brief Initializes the client game.
   * @details Called once when the client game module is loaded.
   */
  void (*Init)(void);

  /**
   * @brief Deinitializes the client game.
   * @details Called once when the client game module is unloaded.
   */
  void (*Shutdown)(void);

  /**
   * @brief Clears client game state on disconnect or error events.
   */
  void (*ClearState)(void);

  /**
   * @}
   * @defgroup cg-media Media
   * @{
   */

  /**
   * @brief Loads client game media on level load or subsystem restarts.
   */
  void (*LoadMedia)(void);

  /**
   * @brief Frees client game media on shutdown or subsystem restarts.
   */
  void (*FreeMedia)(void);

  /**
   * @brief The variant of the materials' textures that the level loads in, such as a season's,
   * `"winter"`: each texture `<name>` loads as `<name>_<variant>`, and its normalmap and specularmap
   * as `<name>_<variant>_norm` and `<name>_<variant>_spec`, where those exist, and as itself where
   * they do not.
   * @details The client asks as each load pass begins, the level's or a subsystem restart's,
   * before any of its media load, and the textures keep it until the next.
   * @return The variant, or `NULL` for none.
   */
  const char *(*MaterialVariant)(void);

  /**
   * @}
   * @defgroup cg-messages Server messages
   * @{
   */

  /**
   * @brief Called when a server message known to the client is received.
   * @param cmd The message type (e.g. `SV_CMD_SOUND`).
   * @param data The parsed type-specific data or `NULL`: the index of an `SV_CMD_CONFIG_STRING`,
   * or the message of an `SV_CMD_PRINT`.
   */
  void (*ParsedMessage)(int32_t cmd, void *data);

  /**
   * @brief Called when a server message not known to the client is received.
   * @param cmd The message type.
   * @details This allows the game and client game to define their own custom message types.
   */
  bool (*ParseMessage)(int32_t cmd);

  /**
   * @brief Called when a configstring update is received for an editor entity slot.
   * @param number The entity slot index (`CS_ENTITIES`-relative).
   * @param info The raw info string from the configstring, or empty to clear the slot.
   */
  void (*ParseEditorEntity)(int16_t number, const char *info);

  /**
   * @brief Called on incoming chat messages, which the module may render.
   * @param client The sender's client number.
   * @param flags The message flags.
   * @remarks The message arrives unformatted, with its sender intact, so a module decides how it
   * displays and who it is shown to. Nothing is printed unless the module prints it.
   */
  void (*Chat)(int32_t client, uint8_t flags, const char *message);

  /**
   * @brief Called on an incoming voice frame, returning false to discard it.
   * @param client The sender's client number.
   * @param flags The message flags.
   * @remarks The message arrives parsed, ready to submit to the audio device. The module may
   * return false to drop it instead.
   */
  bool (*Voice)(int32_t client, uint8_t flags);

  /**
   * @}
   * @defgroup cg-input Input
   * @{
   */

  /**
   * @brief Called multiple times per frame for each system or user event.
   * @param event The event.
   * @details Most events such as mouse movement and key input are handled by the client, but this
   * function allows the client game to augment them, or handle custom event types.
   */
  void (*HandleEvent)(const SDL_Event *event);

  /**
   * @brief Called each frame to update the current movement command angles.
   * @param cmd The current movement command.
   */
  void (*Look)(PMoveCmd *cmd);

  /**
   * @brief Called each frame to updarte the current movement command movement.
   * @param cmd The current movement command.
   */
  void (*Move)(PMoveCmd *cmd);

  /**
   * @brief Binds the keys the module expects, leaving a key the player has bound alone.
   * @remarks The client calls this when a different client game loads, and not
   * again for the same one, so that a key the player cleared stays clear.
   */
  void (*BindKeys)(void);

  /**
   * @brief Names an analog function that an axis may be bound to: the client's own, below
   * `ANALOG_GAME`, and the module's, from it.
   * @return The function's name, by which `bindAxis` binds it, or `NULL` if there is none.
   */
  const char *(*AnalogAxisName)(int32_t analog);

  /**
   * @return True if the analog function is a lever, such as a throttle, which rests at one end of
   * its travel and reads from 0 to 1 across all of it, rather than from -1 to 1 about its middle.
   */
  bool (*AnalogAxisIsLever)(int32_t analog);

  /**
   * @}
   * @defgroup cg-prediction Prediction
   * @{
   */

  /**
   * @brief Called each client frame to interpolate the most recently received server frames.
   * @details This does not populate the view with frame entities. Rather, this advances the
   * simulation for each entity within the frame.
   */
  void (*Interpolate)(const ClientFrame *frame);

  /**
   * @brief Called to determine if client side prediction should be used for the current frame.
   * @details Third person, chasecam, or other conditions may prompt the client game to disable
   * client side prediction.
   */
  bool (*UsePrediction)(void);

  /**
   * @brief Called each frame to run all pending movement commands and update the client's
   * predicted state.
   */
  void (*PredictMovement)(const Vector *cmds);

  /**
   * @brief Called by `Cl_Trace` for each solid entity a trace could clip, after
   * the client's own skip rules. The reciprocal of the game's `ClipEntity`, so
   * that prediction clips exactly what the server does.
   * @param mover The entity the trace is on behalf of, or `NULL`.
   */
  bool (*ClipEntity)(const ClientEntity *mover, const ClientEntity *ent);

  /**
   * @}
   * @defgroup cg-frame Frame
   * @{
   */

  /**
   * @brief Called during the loading process to allow the client game to update the loading
   * screen.
   */
  void (*UpdateLoading)(const ClientLoading loading);

  /**
   * @brief Called each frame to update the view definition and sound stage.
   * @details This function should perform the minimal amount of work required to dispatch
   * the depth pre-pass render. The scene should not be populated with entities, samples, etc.
   */
  void (*PrepareScene)(const ClientFrame *frame);

  /**
   * @brief Called each frame to populate the view definition and sound stage.
   * @details This function should add entities, sprites, lights, samples, etc. to the view
   * definition and sound stage.
   */
  void (*PopulateScene)(const ClientFrame *frame);

  /**
   * @brief Called each frame to populate the view definition and sound stage for the in-game editor.
   * @details This function should add editor entities (lights, models, etc.) and think client-side
   * entities such as `misc_sound` and `misc_flame` so they are live in editor mode.
   */
  void (*PopulateEditorScene)(const ClientFrame *frame);

  /**
   * @brief Called each frame to draw any non-view visual elements, such as the HUD.
   */
  void (*UpdateScreen)(const ClientFrame *frame);

  /**
   * @brief Called each client frame when the in-game installer is active.
   */
  int32_t (*UpdateInstaller)(const InstallerStatus *in);

  /**
   * @brief Called when the client loses its connection or fails to connect, to tell the player.
   * @param message Why, in a sentence with no color escapes.
   * @param address The server to reconnect to, or `NULL` if reconnecting cannot help.
   */
  void (*Drop)(const char *message, const char *address);

  /**
   * @brief Called each frame to update Discord status.
   */
  void (*UpdateDiscord)(void);

  /**
   * @}
   */
} CGameExport;

#endif
