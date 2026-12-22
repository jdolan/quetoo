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
  #include <winsock2.h> // for htons
#endif

#include "sv_local.h"

/**
 * @brief Forces an immediate heartbeat to all registered master servers.
 */
static void Sv_Heartbeat_f(void) {
  svs.nextHeartbeat = 0;
}

/**
 * @brief Sets `serverClient` and `serverPlayer` to the player identified by `Cmd_Argv(1)`.
 */
static bool Sv_SetPlayer(void) {
  ServerClient *cl;
  int32_t i;

  if (Cmd_Argc() < 2) {
    return false;
  }

  const char *s = Cmd_Argv(1);

  // numeric values are just slot numbers
  if (s[0] >= '0' && s[0] <= '9') {
    const int32_t num = atoi(Cmd_Argv(1));
    if (num < 0 || num >= sv_maxClients->integer) {
      Com_Print("Bad client slot: %i\n", num);
      return false;
    }

    serverClient = &svs.clients[num];
    if (!serverClient->state) {
      Com_Print("Client %i is not active\n", num);
      return false;
    }
    return true;
  }

  char name[MAX_STRING_CHARS];
  Str_StripColors(Str_Length(s) < sizeof(name) ? s : "", name);

  // check for a name match, ignoring color codes on either side
  for (i = 0, cl = svs.clients; i < sv_maxClients->integer; i++, cl++) {

    if (!cl->state) {
      continue;
    }

    char clientName[sizeof(cl->name)];
    Str_StripColors(cl->name, clientName);

    if (!Str_Compare(clientName, name)) {
      serverClient = cl;
      return true;
    }
  }

  Com_Print("Player %s is not on the server\n", s);
  return false;
}

/**
 * @brief Demo command autocompletion.
 */
static void Sv_Demo_Autocomplete_f(const uint32_t argi, List *matches) {
  const char *pattern = va("demos/%s*.demo", Cmd_Argv(argi));
  Fs_CompleteFile(pattern, matches);
}

/**
 * @brief Starts playback of the specified demo file.
 */
static void Sv_Demo_f(void) {

  if (Cmd_Argc() != 2) {
    Com_Print("Usage: %s <demo>\n", Cmd_Argv(0));
    return;
  }

  const char *path = va("demos/%s.demo", Cmd_Argv(1));

  if (Fs_Exists(path)) {
    Sv_InitServer(Cmd_Argv(1), NULL, SV_ACTIVE_DEMO);
  } else {
    Com_Warn("%s does not exist\n", path);
  }
}

/**
 * @brief editorImport autocompletion: the parts of the level's map, each a scenario file with an underscore first.
 */
static void Sv_EditorImport_Autocomplete_f(const uint32_t argi, List *matches) {

  char map[MAX_QPATH];
  StripExtension(Basename(sv.configStrings[CS_BSP]), map, sizeof(map));

  const char *partial = Cmd_Argv(argi);
  Fs_CompleteFile(va("scenarios/%s/_%s*.ent", map, *partial == '_' ? partial + 1 : partial), matches);
}

/**
 * @brief Map command autocompletion: the map, and then that map's scenarios.
 */
static void Sv_Map_Autocomplete_f(const uint32_t argi, List *matches) {

  if (argi == 2) {
    Fs_CompleteFile(va("scenarios/%s/%s*.ent", Cmd_Argv(1), Cmd_Argv(2)), matches);
  } else {
    Fs_CompleteFile(va("maps/%s*.bsp", Cmd_Argv(argi)), matches);
  }
}

/**
 * @brief Creates a server for the specified map, and the scenario, if one is given, whose entities
 * overlay the map's.
 */
static void Sv_Map_f(void) {

  if (Cmd_Argc() != 2 && Cmd_Argc() != 3) {
    Com_Print("Usage: %s <map> [scenario]\n", Cmd_Argv(0));
    return;
  }

  const char *path = va("maps/%s.bsp", Cmd_Argv(1));

  if (!Fs_Exists(path)) {
    Com_Warn("%s does not exist\n", path);
    return;
  }

  if (Cmd_Argc() == 2) {
    Sv_InitServer(Cmd_Argv(1), NULL, SV_ACTIVE_GAME);
    return;
  }

  // a map list entry of its own, which names the scenario and sets nothing else; its level has no
  // place in the rotation, as a map played by name has none
  Entity *entry = Entity_SetPair(Entity_Alloc(), "name", Cmd_Argv(1));
  entry->next = Entity_SetPair(Entity_Alloc(), "scenario", Cmd_Argv(2));
  entry->next->prev = entry;

  char name[MAX_QPATH];
  Str_Copy(name, Cmd_Argv(1), sizeof(name));

  svs.maps.current = -1;

  Sv_InitServer(name, entry, SV_ACTIVE_GAME);

  Entity_Free(entry);
}

/**
 * @brief Advances the server to the next map in `sv_mapList`.
 */
void Sv_NextMap_f(void) {

  const Entity *mapListEntry = Sv_NextMap();
  if (mapListEntry) {
    const char *name = Entity_Value(mapListEntry, "name")->string;
    Sv_InitServer(name, mapListEntry, SV_ACTIVE_GAME);
  } else if (*sv.name && svs.state == SV_ACTIVE_GAME) {
    Sv_InitServer(sv.name, NULL, SV_ACTIVE_GAME);
  } else {
    Com_Warn("No map list configured\n");
  }
}

/**
 * @brief Kick a user off of the server
 */
static void Sv_Kick_f(void) {

  if (svs.state == SV_UNINITIALIZED) {
    Com_Print("No server running\n");
    return;
  }

  if (Cmd_Argc() != 2) {
    Com_Print("Usage: %s <userid>\n", Cmd_Argv(0));
    return;
  }

  if (!Sv_SetPlayer()) {
    return;
  }

  Sv_KickClient(serverClient, NULL);
}

/**
 * @brief Prints server status including the current map and all connected clients.
 */
static void Sv_Status_f(void) {

  if (svs.state == SV_UNINITIALIZED) {
    Com_Print("No server running\n");
    return;
  }

  Com_Print("map: %s\n", sv.name);
  Com_Print("num ping name             lastmsg address               qport\n");
  Com_Print("--- ---- ---------------- ------- --------------------- -----\n");

  ServerClient *cl = svs.clients;
  for (int32_t i = 0; i < sv_maxClients->integer; i++, cl++) {

    if (cl->state == SV_CLIENT_FREE) {
      continue;
    }

    const uint32_t ping = Mini(cl->ping, 9999);

    char status[MAX_STRING_CHARS];
    Str_Format(status, sizeof(status), "%3d %4d %16s %7d %22s %3d",
               i,
               ping,
               cl->name,
               quetoo.ticks - cl->lastMessage,
               Net_NetaddrToString(&(cl->netChan.remoteAddress)),
               cl->netChan.qport);

    Com_Print("%s\n", status);
  }
}

/**
 * @brief Lists all entities currently in use.
 */
static void Sv_ListEntities_f(void) {

  if (svs.state == SV_UNINITIALIZED) {
    Com_Print("No server running\n");
    return;
  }

  for (int32_t i = 0; i < sv_maxEntities->integer; i++) {
    const GameEntity *e = sv.entities[i].gent;

    if (Cmd_Argc() > 1) {
      if (!GlobMatch(Cmd_Argv(1), e->classname, GLOB_FLAGS_NONE)) {
        continue;
      }
    }

    Com_Print("%s\n", etos(e));
  }
}

/**
 * @brief Broadcasts a chat message from the server console to all active clients.
 */
static void Sv_Say_f(void) {
  char text[MAX_STRING_CHARS];

  if (Cmd_Argc() < 2) {
    return;
  }

  Str_StripColors(Cmd_Args(), text);
  if (!Str_Length(text)) {
    return;
  }

  Str_Copy(text, Cmd_Args(), sizeof(text));
  char *s = text;

  if (s[0] == '"' && s[Str_Length(s) - 1] == '"') {
    s[Str_Length(s) - 1] = '\0';
    s++;
  }

  const ServerClient *client = svs.clients;
  for (int32_t i = 0; i < sv_maxClients->integer; i++, client++) {

    if (client->state != SV_CLIENT_ACTIVE) {
      continue;
    }

    const GameClient *cl = svs.clients[i].gclient;
    Sv_ClientPrint(cl, PRINT_CHAT, "^1console^%d: %s\n", ESC_COLOR_CHAT, s);
  }

  Com_Print("^1console^%d: %s\n", ESC_COLOR_CHAT, s);
}

/**
 * @brief Sends a private chat message from the server console to a specific client.
 */
static void Sv_Tell_f(void) {
  char text[MAX_STRING_CHARS];

  if (Cmd_Argc() < 3) {
    return;
  }

  if (!Sv_SetPlayer()) {
    return;
  }

  const char *msg = Cmd_Args() + Str_Length(Cmd_Argv(1)) + 1;
  Str_StripColors(msg, text);
  if (!Str_Length(text)) {
    return;
  }

  Str_Copy(text, msg, sizeof(text));
  char *s = text;

  if (s[0] == '"' && s[Str_Length(s) - 1] == '"') {
    s[Str_Length(s) - 1] = '\0';
    s++;
  }

  if (serverClient->state != SV_CLIENT_ACTIVE) {
    return;
  }

  const GameClient *cl = serverClient->gclient;
  Sv_ClientPrint(cl, PRINT_CHAT, "^1console^%d: %s\n", ESC_COLOR_TEAM_CHAT, s);
  Com_Print("^1console^%d: %s\n", ESC_COLOR_TEAM_CHAT, s);
}

/**
 * @brief Prints all current server info settings.
 */
static void Sv_ServerInfo_f(void) {

  if (svs.state == SV_UNINITIALIZED) {
    Com_Print("No server running\n");
    return;
  }

  Com_Print("Server info settings:\n");
  Com_PrintInfo(Cvar_ServerInfo());
}

/**
 * @brief Prints user info for a specific connected client.
 */
static void Sv_UserInfo_f(void) {

  if (svs.state == SV_UNINITIALIZED) {
    Com_Print("No server running\n");
    return;
  }

  if (Cmd_Argc() != 2) {
    Com_Print("Usage: %s <userid>\n", Cmd_Argv(0));
    return;
  }

  if (!Sv_SetPlayer()) {
    return;
  }

  Com_PrintInfo(serverClient->userInfo);
}

/**
 * @brief Force a client-side command. Only available for dedicated servers.
 *  Ex: /stuff <clientid/name> command args
 */
static void Sv_Stuff_f(void) {
  char text[MAX_STRING_CHARS];
  int32_t i;

  if (Cmd_Argc() < 3) {
    return;
  }

  if (!Sv_SetPlayer()) {
    return;
  }

  if (serverClient->state != SV_CLIENT_ACTIVE) {
    return;
  }

  strcpy(text, Cmd_Argv(2));
  for (i = 3; i <= Cmd_Argc(); i++) {
    Str_Append(text, " ", sizeof(text));
    Str_Append(text, Cmd_Argv(i), sizeof(text));
  }

  Net_WriteByte(&serverClient->netChan.message, SV_CMD_CBUF_TEXT);
  Net_WriteString(&serverClient->netChan.message, va("%s\n", text));
}

/**
 * @brief Registers all administrative console commands.
 */
void Sv_InitAdmin(void) {

  Cmd_Add("kick", Sv_Kick_f, CMD_SERVER, "Kick a specific user.");
  Cmd_Add("status", Sv_Status_f, CMD_SERVER, "Print server status information.");
  Cmd_Add("listEntities", Sv_ListEntities_f, CMD_SERVER, "List all entities in use.");
  Cmd_Add("serverInfo", Sv_ServerInfo_f, CMD_SERVER, "Print server info settings.");
  Cmd_Add("userInfo", Sv_UserInfo_f, CMD_SERVER, "Print information for a given user.");

  Cmd *demoCmd = Cmd_Add("demo", Sv_Demo_f, CMD_SERVER, "Start playback of the specified demo file.");
  Cmd_SetAutocomplete(demoCmd, Sv_Demo_Autocomplete_f);

  Cmd *mapCmd = Cmd_Add("map", Sv_Map_f, CMD_SERVER, "Start a server for the specified map, and the scenario, if one is given.");
  Cmd_SetAutocomplete(mapCmd, Sv_Map_Autocomplete_f);

  Cmd_Add("nextMap", Sv_NextMap_f, CMD_SERVER, "Advance to the next map in sv_mapList.");

  Cmd_Add("heartbeat", Sv_Heartbeat_f, CMD_SERVER, "Send a heartbeat to the master server.");

  Cmd_Add("saveEditorMap", Sv_SaveEditorMap_f, CMD_SERVER, "Saves editor changes to the .map file.");

  Cmd *importCmd = Cmd_Add("editorImport", Sv_EditorImport_f, CMD_SERVER, "Imports a part of a scenario, a file beginning with an underscore, into the scenario that the editor edits.");
  Cmd_SetAutocomplete(importCmd, Sv_EditorImport_Autocomplete_f);

  if (dedicated->value) {
    Cmd_Add("say", Sv_Say_f, CMD_SERVER, "Send a global chat message.");
    Cmd_Add("tell", Sv_Tell_f, CMD_SERVER, "Send a private chat message.");
    Cmd_Add("stuff", Sv_Stuff_f, CMD_SERVER, "Force a client to execute a command.");
  }
}
