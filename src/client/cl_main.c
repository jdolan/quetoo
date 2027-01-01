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

#if defined(_WIN32)
 #include <winsock2.h>
#endif

#include <Objectively/JSONContext.h>
#include <Objectively/RESTClient.h>
#include <Objectively/URLCache.h>
#include <Objectively/Vector.h>
#include "cl_local.h"
#include "cl_binds.h"
#include "server/server.h"

#define QUETOO_GUID_URL "https://giblets.quetoo.org/api/guid"

Cvar *cl_maxFps;

Cvar *cl_drawNetMessages;
Cvar *cl_noLerp;
Cvar *cl_timeout;

Cvar *guid;
Cvar *name;
Cvar *active;
Cvar *messageLevel;
Cvar *password;
Cvar *qport;

ClientStatic cls;

/**
 * @brief The server that `Cl_Disconnect` last left, which `Cl_Drop` offers to reconnect to.
 */
static char droppedAddress[MAX_OS_PATH];

Client cl;

RenderView clientView;
SoundStage clientStage;

/**
 * @brief We have gotten a challenge from the server, so try and connect.
 */
static void Cl_SendConnect(void) {
  NetAddr addr;

  memset(&addr, 0, sizeof(addr));

  if (!Net_StringToNetaddr(cls.server.address, &addr)) {
    Com_Print("Bad server address\n");
    cls.server.connectTime = 0;
    return;
  }

  if (addr.port == 0) {
    addr.port = htons(PORT_SERVER);
  }

  NetChan_OutOfBandPrint(NS_UDP_CLIENT, &addr, "connect %i %i %u \"%s\"\n", PROTOCOL_MAJOR,
                         qport->integer, cls.server.challenge, Cvar_UserInfo());

  cvarUserInfoModified = false;
}

/**
 * @brief Re-send a connect message if the last one has timed out.
 */
static void Cl_AttemptConnect(void) {

  // if the local server is running and we aren't then connect
  if (Com_WasInit(QUETOO_SERVER) && Str_Compare(cls.server.address, "localhost")) {

    if (cls.state > CL_DISCONNECTED) {
      Cl_Disconnect();
    }

    Str_Copy(cls.server.address, "localhost", sizeof(cls.server.address));

    cls.state = CL_CONNECTING;
    cls.server.connectTime = 0;
  }

  // re-send if we haven't received a reply yet
  if (cls.state != CL_CONNECTING) {
    return;
  }

  // don't flood connection packets
  if (cls.server.connectTime && (quetoo.ticks - cls.server.connectTime < 1000)) {
    return;
  }

  NetAddr addr;

  if (!Net_StringToNetaddr(cls.server.address, &addr)) {
    Com_Warn("Bad server address: %s\n", cls.server.address);
    cls.state = CL_DISCONNECTED;
    return;
  }

  if (addr.port == 0) {
    addr.port = htons(PORT_SERVER);
  }

  cls.server.connectTime = quetoo.ticks;
  cls.server.addr = addr;

  Cl_QueryServer(&addr);

  const char *s = Net_NetaddrToString(&addr);
  if (Str_Compare(cls.server.address, s)) {
    Com_Print("Connecting to %s (%s)...\n", cls.server.address, s);
  } else {
    Com_Print("Connecting to %s...\n", cls.server.address);
  }

  NetChan_OutOfBandPrint(NS_UDP_CLIENT, &addr, "getChallenge\n");
}

/**
 * @brief Initiates the connection process to the specified server.
 */
void Cl_Connect(const NetAddr *addr) {

  if (Com_WasInit(QUETOO_SERVER)) { // if running a local server, kill it
    Sv_ShutdownServer("Server quit\n");
  }

  Cl_Disconnect();

  Str_Copy(cls.server.address, Net_NetaddrToString(addr), sizeof(cls.server.address));

  cls.state = CL_CONNECTING;
  cls.server.connectTime = 0;
}

/**
 * @brief Handles the `connect` console command, connecting to the specified server address.
 */
static void Cl_Connect_f(void) {
  NetAddr addr;

  if (Cmd_Argc() != 2) {
    Com_Print("Usage: %s <address>\n", Cmd_Argv(0));
    return;
  }

  if (Net_StringToNetaddr(Cmd_Argv(1), &addr)) {
    Cl_Connect(&addr);
  } else {
    Com_Print("Invalid server address: %s\n", Cmd_Argv(1));
  }
}

/**
 * @brief Send the rest of the command line over as an unconnected command.
 */
static void Cl_Rcon_f(void) {
  char message[1024];
  int32_t i;
  NetAddr to;

  if (!rconPassword->string) {
    Com_Print("No rconPassword set\n");
    return;
  }

  memset(&to, 0, sizeof(to));

  message[0] = (char) 255;
  message[1] = (char) 255;
  message[2] = (char) 255;
  message[3] = (char) 255;
  message[4] = 0;

  strcat(message, "rcon ");
  strcat(message, rconPassword->string);
  strcat(message, " ");

  for (i = 1; i < Cmd_Argc(); i++) {
    strcat(message, Cmd_Argv(i));
    strcat(message, " ");
  }

  if (cls.state >= CL_CONNECTED) {
    to = cls.netChan.remoteAddress;
  } else {
    if (*rconAddress->string == '\0') {
      Com_Print("Not connected and no rconAddress set\n");
      return;
    }

    if (!Net_StringToNetaddr(rconAddress->string, &to)) {
      Com_Warn("Invalid rconAddress: %s\n", rconAddress->string);
      return;
    }

    if (to.port == 0) {
      to.port = htons(PORT_SERVER);
    }
  }

  Net_SendDatagram(NS_UDP_CLIENT, &to, message, Str_Length(message) + 1);
}

/**
 * @brief Client implementation of `Cmd_ForwardToServer`. Any commands not recognized
 * locally by the client will be sent to the server. Some will undergo parameter
 * expansion so that players can use macros for locations, weapons, etc.
 */
void Cl_ForwardCmdToServer(void) {

  if (cls.state <= CL_DISCONNECTED) {
    Com_Print("%s: Not connected\n", Cmd_Argv(0));
    return;
  }

  const char *cmd = Cmd_Argv(0);
  const char *args = Cmd_Args();

  Net_WriteByte(&cls.netChan.message, CL_CMD_STRING);
  Net_WriteString(&cls.netChan.message, va("%s %s", cmd, args));

  //Com_Debug("Forwarding '%s %s'\n", cmd, args);
}

/**
 * @brief Resets all client state, clearing entities, sounds, and the network channel.
 */
void Cl_ClearState(void) {

  if (Com_WasInit(QUETOO_CGAME)) {
    cls.cgame->ClearState();
  }

  if (cls.demo.file) {
    Cl_DemoStopRecording_f();
  }

  if (cls.download.file) {
    Fs_Close(cls.download.file);
    memset(&cls.download, 0, sizeof(cls.download));
  }

  Cl_ClearInput();

  S_StopVoices();

  S_Stop();

  S_ClearPlaylist();

  S_NextTrack_f();

  memset(&cl, 0, sizeof(cl));

  cl.lookScale = 1.f;

  // playback always starts unpaused; leaving this set would keep routing pointer events to the
  // UI (see Ui_HandleEvent) long after the demo is gone. Note that cls.demo.duration must *not*
  // be cleared here: SV_CMD_DEMO_INFO arrives just ahead of the SV_CMD_SERVER_DATA that calls us
  cls.demo.paused = false;

  Mem_ClearBuffer(&cls.netChan.message);
}

/**
 * @brief Sends the disconnect command to the server.
 */
void Cl_SendDisconnect(void) {
  byte cmd[16];

  cmd[0] = CL_CMD_STRING;
  strcpy((char *) cmd + 1, "disconnect");

  NetChan_Transmit(&cls.netChan, cmd, Str_Length((char *) cmd));
}

/**
 * @brief Closes the music, which streams from its files, so that it holds none of the current
 * game's directories open while the game changes.
 */
void Cl_CloseMusic(void) {
  S_CloseMusic();
}

/**
 * @brief Sends a disconnect message to the current server, stops any pending
 * demo recording, and updates `cls.state` so that we drop to console.
 */
void Cl_Disconnect(void) {

  if (cls.state <= CL_DISCONNECTED) {
    *droppedAddress = '\0';
    return;
  }

  Str_Copy(droppedAddress, cls.server.address, sizeof(droppedAddress));

  Com_Print("Disconnecting from %s...\n", cls.server.address);

  Cl_SendDisconnect();

  // only a demo begun with timeDemo set was timed from its first frame, and has a result to report
  const bool timed = cl.timeDemo && timeDemo->value && cl.timeDemoFrames;

  if (timed) {
    const float s = (quetoo.ticks - cl.timeDemoStart) / 1000.f;

    Com_Print("%u frames, %3.2f seconds: %4.2f fps", cl.timeDemoFrames, s, cl.timeDemoFrames / s);

    // a shorter run has no hundredth to speak of
    if (cl.timeDemoFrames >= 100) {

      // the time that all but a hundredth of the frames took less than
      const int32_t longest = lengthof(cl.timeDemoFrameTimes) - 1;
      int32_t slowest = longest;
      for (uint32_t count = cl.timeDemoFrameTimes[slowest]; slowest > 1 && count < cl.timeDemoFrames / 100; ) {
        count += cl.timeDemoFrameTimes[--slowest];
      }

      Com_Print(", slowest 1%% %s%4.2f fps", slowest == longest ? "under " : "", 8000.f / slowest);
    }

    Com_Print("\n");
  }

  Cl_ClearState();

  RESTClient *client = $$(RESTClient, sharedInstance);

  if (client->session->configuration->urlCache) {
    $(client->session->configuration->urlCache, removeAllCachedResponses);
  }

  memset(cls.server.address, 0, sizeof(cls.server.address));
  memset(&cls.server.addr, 0, sizeof(cls.server.addr));

  cls.server.connectTime = 0;
  cls.server.challengeTime = 0;
  cls.state = CL_DISCONNECTED;

  Cl_SetKeyDest(timed ? KEY_CONSOLE : KEY_UI);

  cls.broadcastTime = 0;
}

/**
 * @brief Handles the `disconnect` console command, disconnecting and shutting down any local server.
 */
static void Cl_Disconnect_f(void) {

  if (Com_WasInit(QUETOO_SERVER)) { // if running a local server, kill it
    Sv_ShutdownServer("Disconnected\n");
  }

  Cl_Disconnect();
}

/**
 * @brief Handles the `reconnect` command, re-initiating a connection to the last known server.
 */
void Cl_Reconnect_f(void) {

  if (cls.download.file) { // don't disrupt downloads
    return;
  }

  if (cls.server.address[0] != '\0') { // already connected

    if (cls.state >= CL_CONNECTING) {
      char address[MAX_OS_PATH];
      Str_Copy(address, cls.server.address, sizeof(address));

      Cl_Disconnect();

      Str_Copy(cls.server.address, address, sizeof(cls.server.address));
    }

    cls.server.connectTime = 0; // fire immediately
    cls.state = CL_CONNECTING;
  } else {
    Com_Print("No server to reconnect to\n");
  }
}

/**
 * @return `text` without the `Prefix_Function: ` that `Com_Error` puts before it.
 * @remarks An engine function name has an underscore, and the text of a refusal does not.
 */
static const char *Cl_Drop_strip(const char *text) {

  const char *c = text;
  while (isalnum((unsigned char) *c) || *c == '_') {
    c++;
  }

  const bool prefixed = c > text && c[0] == ':' && c[1] == ' ' && memchr(text, '_', c - text);
  return prefixed ? c + 2 : text;
}

/**
 * @brief Tells the cgame why the connection was lost. `Cl_Disconnect` MUST precede this.
 */
void Cl_Drop(const char *text) {

  if (!cls.cgame) {
    return;
  }

  char message[MAX_STRING_CHARS];
  Str_Copy(message, Cl_Drop_strip(text), sizeof(message));

  if (!Str_Compare(message, CL_CONNECTION_ABORTED)) {
    return;
  }

  Str_StripColors(message, message);
  Str_Trim(message, message);

  const bool remote = *droppedAddress && Str_Compare(droppedAddress, "localhost");

  cls.cgame->Drop(message, remote ? droppedAddress : NULL);
}

/**
 * @return True if `text`, printed by the server, refuses a connect, as `Sv_Connect_f` words it.
 * @remarks The server prints an rcon reply the same way, and it also says "Bad challenge" or "No
 * challenge for address" to a connect that a map change interrupts, which the next one survives.
 */
static bool Cl_IsRefusal(const char *text) {
  return Str_HasPrefix(text, "Server is ") || Str_HasSuffix(text, "Connection refused\n");
}

/**
 * @brief Responses to broadcasts, etc
 */
static void Cl_ConnectionlessPacket(void) {

  Net_BeginReading(&netMessage);
  Net_ReadLong(&netMessage); // skip the -1

  const char *s = Net_ReadStringLine(&netMessage);

  Cmd_TokenizeStringEx(s, false); // text from the network never expands cvars

  const char *c = Cmd_Argv(0);

  Com_Debug(DEBUG_CLIENT, "%s: %s\n", Net_NetaddrToString(&netFrom), c);

  // server connection
  if (!Str_Compare(c, "clientConnect")) {

    if (cls.state == CL_CONNECTED) {
      Com_Warn("Ignoring duplicate connect from %s\n", Net_NetaddrToString(&netFrom));
      return;
    }

    NetChan_Setup(NS_UDP_CLIENT, &cls.netChan, &netFrom, qport->integer);

    Net_WriteByte(&cls.netChan.message, CL_CMD_STRING);
    Net_WriteString(&cls.netChan.message, "new");

    cls.state = CL_CONNECTED;

    return;
  }

  // server responding to a status query
  if (!Str_Compare(c, "status")) {
    Cl_ParseServerInfo();
    return;
  }

  // print command from somewhere
  if (!Str_Compare(c, "print")) {
    s = Net_ReadString(&netMessage);

    if (cls.state == CL_CONNECTING && Net_CompareNetaddr(&netFrom, &cls.server.addr) && Cl_IsRefusal(s)) {
      Com_Error(ERROR_DROP, "!%s", s);
    }

    Com_Print("%s", s);
    return;
  }

  // ping from somewhere
  if (!Str_Compare(c, "ping")) {
    NetChan_OutOfBandPrint(NS_UDP_CLIENT, &netFrom, "ack");
    return;
  }

  // servers list from master
  if (!Str_Compare(c, "servers")) {
    Cl_ParseServers();
    return;
  }

  // challenge from the server we are connecting to
  if (!Str_Compare(c, "challenge")) {
    if (cls.state != CL_CONNECTING) {
      Com_Warn("Ignoring challenge from %s\n", Net_NetaddrToString(&netFrom));
      return;
    }

    // a server that loads a map answers each queued getChallenge with the same challenge, and the
    // server refuses or duplicates a second connect with it
    const uint32_t challenge = (uint32_t) strtoul(Cmd_Argv(1), NULL, 10);
    if (challenge == cls.server.challenge && cls.server.challengeTime &&
        quetoo.ticks - cls.server.challengeTime < 1000) {
      Com_Debug(DEBUG_CLIENT, "Ignoring repeated challenge from %s\n",
                Net_NetaddrToString(&netFrom));
      return;
    }

    cls.server.challenge = challenge;
    cls.server.challengeTime = quetoo.ticks;
    Cl_SendConnect();
    return;
  }

  Com_Warn("Unknown command: %s from %s\n", c, Net_NetaddrToString(&netFrom));
}

/**
 * @brief Reads and dispatches all incoming network packets from the server.
 */
static void Cl_ReadPackets(void) {

  memset(&netFrom, 0, sizeof(netFrom));

  while (Net_ReceiveDatagram(NS_UDP_CLIENT, &netFrom, &netMessage)) {

    // remote command packet
    if (*(int32_t *) netMessage.data == -1) {
      Cl_ConnectionlessPacket();
      continue;
    }

    // dump it if not connected
    if (cls.state <= CL_CONNECTING) {
      Com_Debug(DEBUG_CLIENT, "%s: Unsolicited packet\n", Net_NetaddrToString(&netFrom));
      continue;
    }

    // check for runt packets
    if (netMessage.size < 8) {
      Com_Debug(DEBUG_CLIENT, "%s: Runt packet\n", Net_NetaddrToString(&netFrom));
      continue;
    }

    // packet from server
    if (!Net_CompareNetaddr(&netFrom, &cls.netChan.remoteAddress)) {
      Com_Debug(DEBUG_CLIENT, "%s: Sequenced packet without connection\n", Net_NetaddrToString(&netFrom));
      continue;
    }

    if (!NetChan_Process(&cls.netChan, &netMessage)) {
      continue; // wasn't accepted for some reason
    }

    Cl_ParseServerMessage();
  }

  // check timeout
  if (cls.state >= CL_CONNECTED) {

    const uint32_t delta = quetoo.ticks - cls.netChan.lastReceived;
    if (delta > cl_timeout->value * 1000) {
      Com_Warn("%s: Timed out.\n", Net_NetaddrToString(&cls.netChan.remoteAddress));
      Cl_Disconnect();
      Cl_Drop("Connection timed out\n");
    }
  }
}

/**
 * @brief Returns the system username, falling back to "newbie" if none is set.
 */
static const char *Cl_Username(void) {
  const char *username = Sys_Username();

  if (/*username[0] == '\0'*/true) {
    username = "newbie";
  }

  return username;
}

/**
 * @brief The product whose config is current, which names the file that it is read from and written
 * to: `quetoo.cfg`, `aces.cfg`.
 */
static char currentProduct[MAX_QPATH];

/**
 * @return The product that the client plays, `quetoo` or `aces`, which its game names.
 */
const char *Cl_Product(void) {
  return currentProduct;
}

/**
 * @brief Moves the config `filename`, just written to the write directory, to the directory that
 * the default game writes to, where every product's config lives whichever game is current.
 */
static void Cl_MoveConfiguration(const char *filename) {

  if (Str_Compare(Fs_WriteDir(), Fs_DefaultWriteDir())) {
    const char *source = va("%s/%s", Fs_WriteDir(), filename);
    const char *dest = va("%s/%s", Fs_DefaultWriteDir(), filename);

    if (!SDL_RenamePath(source, dest)) {
      Com_Warn("Couldn't move %s to %s: %s\n", source, dest, SDL_GetError());
    }
  }
}

/**
 * @brief Writes key bindings and archived cvars to the current product's config.
 */
static void Cl_WriteConfiguration(void) {

  if (cls.state == CL_UNINITIALIZED || !*currentProduct) {
    return;
  }

  char filename[MAX_QPATH];
  Str_Format(filename, sizeof(filename), "%s.cfg", currentProduct);

  File *f = Fs_OpenWrite(filename);
  if (!f) {
    Com_Warn("Couldn't write %s\n", filename);
    return;
  }

  Fs_Print(f, "// generated by " PRODUCT_SHORT_NAME ", do not modify\n");
  Cl_WriteBindings(f);
  Cl_WriteAxisBindings(f);
  Cvar_WriteAll(f);
  Fs_Close(f);

  Cl_MoveConfiguration(filename);
}

/**
 * @brief Seeds the config of `product`, if it has none, with a copy of `DEFAULT_PRODUCT`'s.
 * @details A product that once ran as part of Quetoo, on Quetoo's config, keeps the player's binds
 * and settings the first time it keeps a config of its own. From then on the two are apart. A build
 * of that product as itself has its own `DEFAULT_PRODUCT`, and its own save folder, so it seeds
 * nothing.
 */
static void Cl_SeedConfiguration(const char *product) {

  char filename[MAX_QPATH];
  Str_Format(filename, sizeof(filename), "%s.cfg", product);

  if (!Str_Compare(product, DEFAULT_PRODUCT) || Fs_Exists(filename)) {
    return;
  }

  void *buffer;
  const int64_t len = Fs_Load(DEFAULT_PRODUCT ".cfg", &buffer);
  if (len == -1) {
    return;
  }

  File *f = Fs_OpenWrite(filename);
  if (f) {
    Fs_Write(f, buffer, len, 1);
    Fs_Close(f);

    Cl_MoveConfiguration(filename);
    Com_Print("Seeded %s from %s\n", filename, DEFAULT_PRODUCT ".cfg");
  } else {
    Com_Warn("Couldn't write %s\n", filename);
  }

  Fs_Free(buffer);
}

/**
 * @brief Executes the engine's default binds, the config of `product`, and the binds that must always
 * work, at once, ahead of whatever the command buffer holds.
 */
static void Cl_ExecConfiguration(const char *product) {

  Cl_SeedConfiguration(product);

  Cbuf_ExecuteText(DEFAULT_BINDS);
  Cbuf_ExecuteText(va("exec %s.cfg\n", product));
  Cbuf_ExecuteText(CONSOLE_BINDS);
}

/**
 * @brief An archived cvar as it was before a change of product.
 */
typedef struct {
  Cvar *var;
  char *string;
  bool modified;
} ClientArchivedCvar;

/**
 * @brief `CvarEnumerator` for `Cl_SetProduct`, which collects the archived cvars as they are.
 */
static void Cl_SetProduct_collect(Cvar *var, void *data) {

  if (var->flags & CVAR_ARCHIVE) {
    ClientArchivedCvar archived = {
      .var = var,
      .string = Mem_CopyString(var->string),
      .modified = var->modified
    };

    $((Vector *) data, add, &archived);
  }
}

/**
 * @brief Makes the config of `product`, e.g. `quetoo.cfg` or `aces.cfg`, the current one.
 * @details At startup, this executes the engine's default binds and the config before the renderer,
 * the sound and any module initialize. When the game changes to one of another product,
 * `Cl_InitCgame` calls this between the outgoing client game and the incoming one: the outgoing
 * product's config is written, every bind and archived cvar goes back to its default, and the
 * incoming product's config runs from there, so that nothing of one product follows the player into
 * the other. A cvar that ends where it began is left as it was, and a changed renderer or sound cvar
 * restarts its subsystem, as the config would have configured it at startup. Between the games of
 * one product, this changes nothing.
 */
void Cl_SetProduct(const char *product) {

  if (!Str_Compare(product, currentProduct)) {
    return;
  }

  if (!*currentProduct) {
    Str_Copy(currentProduct, product, sizeof(currentProduct));
    Cl_ExecConfiguration(product);
    return;
  }

  Com_Print("Changing product from %s to %s..\n", currentProduct, product);

  Cl_WriteConfiguration();

  Str_Copy(currentProduct, product, sizeof(currentProduct));

  Vector *cvars = $(alloc(Vector), initWithSize, sizeof(ClientArchivedCvar));
  Cvar_Enumerate(Cl_SetProduct_collect, cvars);

  for (size_t i = 0; i < cvars->count; i++) {
    const Cvar *var = VectorElement(cvars, ClientArchivedCvar, i)->var;

    // the guid names the player to the stats server, whichever product they play
    if (var != guid) {
      Cvar_ForceSetString(var->name, var->defaultString);
    }
  }

  Cbuf_ExecuteText("unbindAll\nunbindAllAxes\n");

  Cl_ExecConfiguration(product);

  uint32_t changed = 0;

  for (size_t i = 0; i < cvars->count; i++) {
    ClientArchivedCvar *archived = VectorElement(cvars, ClientArchivedCvar, i);

    if (Str_Compare(archived->var->string, archived->string)) {
      changed |= archived->var->flags;
    } else {
      archived->var->modified = archived->modified;
    }

    Mem_Free(archived->string);
  }

  release(cvars);

  if (changed & CVAR_R_MASK) {
    Cbuf_AddText("r_restart\n");
  }

  if (changed & CVAR_S_MASK) {
    Cbuf_AddText("s_restart\n");
  }
}

/**
 * @brief Registers client-side cvars, user info vars, and console commands.
 */
static void Cl_InitLocal(void) {

  cl_maxFps = Cvar_Add("cl_maxFps", "-1", CVAR_ARCHIVE, "The max FPS that your client will attempt to run at. 0 for refresh rate, -1 for uncapped.");

  cl_drawNetMessages = Cvar_Add("cl_drawNetMessages", "0", CVAR_DEVELOPER, NULL);
  cl_noLerp = Cvar_Add("cl_noLerp", "0", CVAR_DEVELOPER, "Disable frame interpolation (developer tool).");
  cl_timeout = Cvar_Add("cl_timeout", "30", CVAR_DEVELOPER, "The client must receive a packet from the server within this interval, or the connection is dropped.");

  // user info

  guid = Cvar_Add("guid", "", CVAR_USER_INFO | CVAR_ARCHIVE, NULL);
  name = Cvar_Add("name", Cl_Username(), CVAR_USER_INFO | CVAR_ARCHIVE, "Your player name.");
  active = Cvar_Add("active", "0", CVAR_USER_INFO | CVAR_NO_SET, NULL);
  messageLevel = Cvar_Add("messageLevel", "0", CVAR_USER_INFO | CVAR_ARCHIVE, "The lowest message level you'll receive.");
  password = Cvar_Add("password", "", CVAR_USER_INFO, "The server password, for password protected servers.");
  qport = Cvar_Add("qport", va("%u", Randomu() & 0xff), 0, NULL);

  // register our commands
  Cmd_Add("ping", Cl_Ping_f, CMD_CLIENT, NULL);
  Cmd_Add("servers", Cl_Servers_f, CMD_CLIENT, NULL);
  Cmd_Add("serverList", Cl_ServerList_f, CMD_CLIENT, NULL);
  Cmd_Add("demoPlaybackFaster", Cl_DemoPlaybackFaster_f, CMD_CLIENT, NULL);
  Cmd_Add("demoPlaybackSlower", Cl_DemoPlaybackSlower_f, CMD_CLIENT, NULL);
  Cmd_Add("demoPlaybackSpeed", Cl_DemoPlaybackSpeed_f, CMD_CLIENT, NULL);
  Cmd_Add("demoPause", Cl_DemoPause_f, CMD_CLIENT, NULL);
  Cmd_Add("record", Cl_DemoStartRecording_f, CMD_CLIENT, NULL);
  Cmd_Add("stop", Cl_DemoStopRecording_f, CMD_CLIENT, NULL);
  Cmd_Add("connect", Cl_Connect_f, CMD_CLIENT, NULL);
  Cmd_Add("reconnect", Cl_Reconnect_f, CMD_CLIENT, NULL);
  Cmd_Add("disconnect", Cl_Disconnect_f, CMD_CLIENT, NULL);
  Cmd_Add("rcon", Cl_Rcon_f, CMD_CLIENT, NULL);
  Cmd_Add("precache", Cl_Precache_f, CMD_CLIENT, NULL);
  Cmd_Add("download", Cl_Download_f, CMD_CLIENT, NULL);
  Cmd_Add("saveConfig", Cl_WriteConfiguration, CMD_CLIENT, "Forces the configuration file to be written to disk.");

  Cmd_Add("r_restart", Cl_R_Restart_f, CMD_CLIENT, "Restart the rendering subsystem.");
  Cmd_Add("r_toggleFullscreen", Cl_R_ToggleFullscreen_f, CMD_SYSTEM | CMD_CLIENT, "Toggle fullscreen.");

  Cmd_Add("s_restart", Cl_S_Restart_f, CMD_CLIENT, "Restart the sound subsystem.");

  // forward anything we don't handle locally to the server
  Cmd_ForwardToServer = Cl_ForwardCmdToServer;
}

/**
 * @brief `ThreadFunction` populating the editor scene for the frame in `thread->data`.
 */
static ident Cl_UpdateScene_populateEditor(Thread *thread) {
  cls.cgame->PopulateEditorScene(thread->data);
  return NULL;
}

/**
 * @brief `ThreadFunction` populating the scene for the frame in `thread->data`.
 */
static ident Cl_UpdateScene_populate(Thread *thread) {
  cls.cgame->PopulateScene(thread->data);
  return NULL;
}

/**
 * @brief `ThreadFunction` rendering the sound stage in `thread->data`.
 */
static ident Cl_UpdateScene_renderStage(Thread *thread) {
  S_RenderStage(thread->data);
  return NULL;
}

/**
 * @brief Populates the renderer scene and issues main draw calls for the current frame.
 */
static void Cl_UpdateScene(void) {
  ThreadPoolWork *work;

  cls.cgame->PrepareScene(&cl.frame);

  if (editor->value) {
    work = $(threadPool, execute, Cl_UpdateScene_populateEditor, &cl.frame);
  } else {
    work = $(threadPool, execute, Cl_UpdateScene_populate, &cl.frame);
  }

  R_DrawViewDepth(&clientView);

  $(threadPool, wait, work);

  work = $(threadPool, execute, Cl_UpdateScene_renderStage, &clientStage);

  R_DrawSubviews(&clientView);

  R_DrawMainView(&clientView);

  R_DrawPost(&clientView);

  $(threadPool, wait, work);
}

/**
 * @brief InstallerFrame callback.
 */
int32_t Cl_InstallerFrame(const InstallerStatus *in) {

  R_InitView(&clientView);

  S_InitStage(&clientStage);

  Cl_HandleEvents();

  R_BeginFrame();

  const int32_t res = cls.cgame->UpdateInstaller(in);

  Cl_UpdateScreen();

  R_EndFrame();

  S_RenderStage(&clientStage);

  R_Screenshot();

  return res;
}

/**
 * @brief Updates microphone monitoring independently of render throttling and connection state.
 */
static void Cl_UpdateVoice(void) {

  const bool active = cls.state == CL_ACTIVE && !cl.demoServer && cls.cgame;
  S_UpdateVoice(active, cls.cgame ? cls.cgame->defaultVoiceChannel : 0);
}

/**
 * @brief Executes one client frame tick: networking, input, prediction, and rendering.
 */
void Cl_Frame(const uint32_t msec) {
  static uint32_t frameTimestamp;

  if (dedicated->value) {
    return;
  }

  Cl_PollConsoleInput();

  Cl_UpdateVoice();

  // paused demo playback is a stopped world, so the clocks the world is drawn from stop with
  // it, and animations, trails and every other effect keyed on them hold their pose. Input is
  // not part of the world: the viewer still holds keys and still flies the free camera, so
  // cl.inputTime runs on regardless
  const uint32_t simulated = (cls.demo.paused || cl.paused) ? 0 : msec;

  // update the simulation time
  cl.time += simulated;

  // and the unclamped simulation time
  cl.unclampedTime += simulated;

  // and the input time
  cl.inputTime += msec;

  // and the pending command duration
  cl.frameMsec += msec;

  // and the same span as the world sees it
  cl.worldMsec += simulated;

  // and the total ticks
  cl.ticks = quetoo.ticks;

  if (timeDemo->value) { // accumulate timed demo statistics, from the first frame of the demo
    if (cls.state == CL_ACTIVE && cl.timeDemo) {
      if (!cl.timeDemoStart) {
        cl.timeDemoStart = quetoo.ticks;
      } else {
        const uint64_t eighths = (SDL_GetTicksNS() - cl.timeDemoFrameStart) / (SDL_NS_PER_MS / 8);
        cl.timeDemoFrameTimes[Minui64(eighths, lengthof(cl.timeDemoFrameTimes) - 1)]++;
      }
      cl.timeDemoFrameStart = SDL_GetTicksNS();
      cl.timeDemoFrames++;
    }
  } else {
    float targetFps = cl_maxFps->value;
    if (targetFps == 0.f) {
      if (renderContext.displayMode) {
        targetFps = renderContext.displayMode->refresh_rate;
      }
    }
    if (targetFps > 0.f) { // cap render frame rate
      if (MILLIS_TO_SECONDS(quetoo.ticks - frameTimestamp) < 1.f / targetFps) {
        return;
      }
    }
  }

  R_InitView(&clientView);

  S_InitStage(&clientStage);

  Cl_AttemptConnect();

  Cl_ReadPackets();

  Cl_SendServerPings();

  Cl_HandleEvents();

  Cl_UpdateVoice();

  R_BeginFrame();

  if (cls.state == CL_ACTIVE) {

    Cl_UpdateMovementCommand(cl.frameMsec);

    Cl_SendCommands();

    Cl_Interpolate();

    Cl_PredictMovement();

    Cl_UpdateScene();
  } else {
    Cl_SendCommands();

    S_RenderStage(&clientStage);
  }

  Cl_UpdateScreen();

  R_EndFrame();

  R_Screenshot();

  cls.cgame->UpdateDiscord();

  frameTimestamp = quetoo.ticks;
  cl.frameMsec = 0;
  cl.worldMsec = 0;
}

/**
 * @brief Synchronously fetches the server-side GUID hash and stores it in `guidHash` cvar.
 */
static void Cl_InitGuid(void) {

  if (Str_Length(guid->string) == 0) {
    char uuid[37];
    Com_Uuid(uuid, sizeof(uuid));
    Cvar_ForceSetString("guid", uuid);
  }

  Cvar_Add("guidHash", "", CVAR_NO_SET, NULL);

  char url[256];
  Str_Format(url, sizeof(url), QUETOO_GUID_URL "?guid=%s", guid->string);

  Data *data;
  const int32_t status = $($$(RESTClient, sharedInstance), get, url, NULL, &data);
  if (status == 200) {

    JSONContext *ctx = $(alloc(JSONContext), init);
    Dictionary *dictionary = $(ctx, objectFromData, data, 0);
    if ($(dictionary, containsKeyPath, "guid")) {
      String *hash = $(dictionary, objectForKeyPathWithClass, "guid", _String());
      Cvar_ForceSetString("guidHash", hash->chars);
    } else {
      Com_Warn("Malformed GUID response from %s\n", url);
    }

    release(ctx);
    release(dictionary);
    release(data);
  } else {
    Com_Warn("Failed to fetch %s: HTTP %d\n", url, status);
  }
}

/**
 * @brief Initializes all client subsystems: console, renderer, sound, UI, and cgame.
 */
void Cl_Init(void) {

  Com_Print("Client initialization...\n");

  memset(&cls, 0, sizeof(cls));

  if (dedicated->value) {
    return; // nothing running on the client
  }

  cls.state = CL_DISCONNECTED;

  Cl_InitConsole();

  Cl_InitLocal();

  Cl_InitJoysticks();

  Cl_InitHeadTracking();

  Cl_InitKeys();

  Cl_SetProduct(Cl_CgameProduct());

  Net_Config(NS_UDP_CLIENT, true);

  S_SetMenuMusic(Cl_CgameMenuMusic());

  S_Init();

  R_Init();

  Cl_InitGuid();

  Cl_InitAnalytics(currentProduct);

  Ui_Init();

  Cl_InitInput();

  Cl_ClearState();

  Cl_InitCapture();

  Cl_InitCgame();

  Cl_SetKeyDest(KEY_UI);

  Com_Print("Client initialized\n");
  Com_InitSubsystem(QUETOO_CLIENT);
}

/**
 * @brief Shuts down all client subsystems in reverse initialization order.
 */
void Cl_Shutdown(void) {

  if (dedicated->value) {
    return;
  }

  Com_Print("Client shutdown...\n");

  Cl_Disconnect();

  Cl_ShutdownAnalytics();

  Cl_ShutdownCgame();

  Cl_ShutdownCapture();

  Ui_Shutdown();

  S_Shutdown();

  R_Shutdown();

  Cl_FreeServers();

  Cl_WriteConfiguration();

  *currentProduct = '\0';

  Cl_ShutdownJoysticks();

  Cl_ShutdownHeadTracking();

  Cl_ShutdownKeys();

  Cl_ShutdownConsole();

  Cmd_RemoveAll(CMD_CLIENT);

  Mem_FreeTag(MEM_TAG_CLIENT);

  Com_Print("Client down\n");
  Com_QuitSubsystem(QUETOO_CLIENT);
}
