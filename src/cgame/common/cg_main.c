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

CGameState cgameState;

float cgameUnitsPerMetre = CG_UNITS_PER_METRE;

float cgameSoundReference, cgameSoundMax;
float cgameFollowNear, cgameFollowFar;
GameInfo cgameInfo;

Cvar *cg_addAtmospheric;
Cvar *cg_addDecals;
Cvar *cg_addEntities;
Cvar *cg_addFlares;
Cvar *cg_addLights;
Cvar *cg_addSprites;
Cvar *cg_addWeather;
Cvar *cg_drawBlend;
Cvar *cg_drawBlendDamage;
Cvar *cg_drawBlendLiquid;
Cvar *cg_drawDiagnostics;
Cvar *cg_drawFps;
Cvar *cg_drawHud;
Cvar *cg_drawPing;
Cvar *cg_drawPingWarn;
Cvar *cg_drawTargetName;
Cvar *cg_drawTime;
Cvar *cg_forceSkin;
Cvar *cg_fov;
Cvar *cg_fovZoomMin;
Cvar *cg_fovZoomMax;
Cvar *cg_fovInterpolate;
Cvar *cg_zoomSpeed;
Cvar *cg_hitSound;
Cvar *cg_hud;
Cvar *cg_predict;
Cvar *cg_quickJoinMaxPing;
Cvar *cg_quickJoinMinClients;
Cvar *cg_spritePhysics;
Cvar *cg_cameraMode;
Cvar *cg_thirdPerson;
Cvar *cg_thirdPersonX;
Cvar *cg_thirdPersonY;
Cvar *cg_thirdPersonZ;
Cvar *cg_thirdPersonPitch;
Cvar *cg_thirdPersonYaw;
#if G_WEAPONS
Cvar *cg_drawCrosshair;
Cvar *cg_drawCrosshairAlpha;
Cvar *cg_drawCrosshairColor;
Cvar *cg_drawCrosshairHealth;
Cvar *cg_drawCrosshairPulse;
Cvar *cg_drawCrosshairScale;
#endif
#if G_PICKUPS
Cvar *cg_drawBlendPickup;
Cvar *cg_drawBlendPowerup;
Cvar *cg_drawItemPickupEffect;
Cvar *cg_drawItemTimers;
Cvar *cg_drawVitalsPulse;
Cvar *cg_entityBob;
Cvar *cg_entityRotate;
#endif
#if G_WALKING
Cvar *cg_bob;
#endif
#if G_NAV
Cvar *cg_drawNav;
#endif

#if G_WEAPONS
Cvar *cg_autoSwitch;
#endif
Cvar *cg_color;
Cvar *cg_helmet;
#if defined(G_HOOK)
Cvar *cg_hookStyle;
#endif
Cvar *cg_pants;
Cvar *cg_shirt;
Cvar *cg_skin;

Cvar *cg_viewMaterialAmbient;
Cvar *cg_viewMaterialLightIntensity;
Cvar *cg_viewMaterialLightPitch;
Cvar *cg_viewMaterialLightYaw;
Cvar *cg_viewMaterialScale;
Cvar *cg_viewMaterialSky;
Cvar *editor;

CGameImport cgi;
static CGameExport cge;

/**
 * @brief Fills `info` from the first entity of `buffer`, the contents of a `game.lst`, or from
 * the defaults if `buffer` is `NULL`.
 */
static void Cg_LoadGameInfo_buffer(GameInfo *info, const char *game, const char *buffer) {

  List *entities = buffer ? cgi.LoadEntities(buffer) : NULL;

  const Entity *entity = entities && entities->head ? entities->head->element : NULL;

  GameInfo_Load(info, game, entity, cgi.EntityValue);

  if (entities) {
    for (ListNode *node = entities->head; node; node = node->next) {
      cgi.FreeEntity(node->element);
    }
    release(entities);
  }
}

/**
 * @brief Fills `info` from `<dir>/game.lst` on the disk, for a game that need not be current.
 * @param info The info.
 * @param game The game's directory name.
 * @param dir The absolute directory that `cgi.EnumerateGames` gave for the game.
 */
void Cg_LoadGameInfo(GameInfo *info, const char *game, const char *dir) {

  char *buffer = SDL_LoadFile(va("%s/game.lst", dir), NULL);

  Cg_LoadGameInfo_buffer(info, game, buffer);

  SDL_free(buffer);
}

/**
 * @brief Loads `cgameGameInfo` from the current game's `game.lst`, which the search path resolves
 * to `default`'s if the game has none, so that a game with no `game.lst` plays by `default`'s.
 */
static void Cg_InitGameInfo(void) {

  void *buffer = NULL;
  const bool loaded = cgi.LoadFile("game.lst", &buffer) > 0;

  Cg_LoadGameInfo_buffer(&cgameInfo, cgi.Game(), loaded ? buffer : NULL);

  if (buffer) {
    cgi.FreeFile(buffer);
  }
}

/**
 * @brief Called when the client first comes up or switches game directories. Client
 * game modules should bootstrap any globals they require here.
 */
static void Cg_Init(void) {

  cgi.Print("Client game module initialization...\n");

  const char *s = va("%s %s", VERSION, BUILD);
  Cvar *cgameVersion = cgi.AddCvar("cgameVersion", s, CVAR_NO_SET, NULL);

  cgi.Print("  Version:    ^2%s^7\n", cgameVersion->string);

  Cg_InitInput();

  Cg_InitDemo();

#if G_NAV
  Cg_InitNav();
#endif

  cg_addAtmospheric = cgi.AddCvar("cg_addAtmospheric", "1", CVAR_ARCHIVE, "Controls the intensity of atmospheric effects.");
  cg_addDecals = cgi.AddCvar("cg_addDecals", "1", CVAR_ARCHIVE, "Controls decals (bullet holes, blood, etc.).");
  cg_addEntities = cgi.AddCvar("cg_addEntities", "1", 0, "Toggles adding entities to the scene.");
  cg_addFlares = cgi.AddCvar("cg_addFlares", "1", CVAR_ARCHIVE, "Toggles adding flare effects to light sources.");
  cg_addLights = cgi.AddCvar("cg_addLights", "1", 0, "Toggles adding dynamic lights to the scene.");
  cg_addSprites = cgi.AddCvar("cg_addSprites", "1", 0, "Toggles adding sprites to the scene.");
  cg_addWeather = cgi.AddCvar("cg_addWeather", "1", CVAR_ARCHIVE, "Whether to draw the rain, the snow and the ash, which the server decides, and to play their sounds. Their fog, which hides what everyone sees, is drawn regardless.");
  cg_drawBlend = cgi.AddCvar("cg_drawBlend", "1", CVAR_ARCHIVE, "Controls the intensity of screen alpha-blending.");
  cg_drawBlendDamage = cgi.AddCvar("cg_drawBlendDamage", "1", CVAR_ARCHIVE, "Controls the intensity of the blend flash effect when taking damage.");
  cg_drawBlendLiquid = cgi.AddCvar("cg_drawBlendLiquid", "1", CVAR_ARCHIVE, "Controls the intensity of the blend effect while in a liquid.");
  cg_drawDiagnostics = cgi.AddCvar("cg_drawDiagnostics", "0", CVAR_DEVELOPER, "Draw the client, renderer and sound counters on the HUD");
  cg_drawFps = cgi.AddCvar("cg_drawFps", "1", CVAR_ARCHIVE, "Draw the frame rate on the HUD");
  cg_drawHud = cgi.AddCvar("cg_drawHud", "1", CVAR_ARCHIVE, "Draw the HUD");
  cg_drawPing = cgi.AddCvar("cg_drawPing", "1", CVAR_ARCHIVE, "Draw the round trip time to the server on the HUD");
  cg_drawPingWarn = cgi.AddCvar("cg_drawPingWarn", "200", CVAR_ARCHIVE, "The round trip time, in milliseconds, above which the ping is drawn as lagging");
  cg_drawTargetName = cgi.AddCvar("cg_drawTargetName", "1", CVAR_ARCHIVE, "Draw the target's name");
  cg_drawTime = cgi.AddCvar("cg_drawTime", "1", CVAR_ARCHIVE, "Draw the level time on the HUD (0 off, 1 counting down to the time limit, 2 counting up)");
  cg_forceSkin = cgi.AddCvar("cg_forceSkin", "", CVAR_ARCHIVE | CVAR_R_MEDIA, "Force all other players to use this model/skin (e.g. \"enforcer/default\").");
  cg_fov = cgi.AddCvar("cg_fov", "110", CVAR_ARCHIVE, "Horizontal field of view, in degrees, at a 16:9 reference aspect ratio. Automatically scaled for your display's actual aspect ratio.");
  cg_fovZoomMin = cgi.AddCvar("cg_fovZoomMin", "55", CVAR_ARCHIVE, "The narrowest field of view, in degrees, that the zoom reaches, and the one that +zoom holds.");
  cg_fovZoomMax = cgi.AddCvar("cg_fovZoomMax", "140", CVAR_ARCHIVE, "The widest field of view, in degrees, that the zoom reaches: wider than cg_fov, to see more for a moment.");
  cg_fovInterpolate = cgi.AddCvar("cg_fovInterpolate", "1", CVAR_ARCHIVE, "The time, in tenths of a second, in which the view eases most of the way to a new field of view, or 0 to change at once.");
  cg_zoomSpeed = cgi.AddCvar("cg_zoomSpeed", "1.5", CVAR_ARCHIVE, "How fast holding +zoomIn or +zoomOut zooms, in doublings of the magnification a second.");
  cg_hitSound = cgi.AddCvar("cg_hitSound", "1", CVAR_ARCHIVE, "Play a hit sound when damaging an enemy.");
  cg_hud = cgi.AddCvar("cg_hud", "default", CVAR_ARCHIVE, "The HUD variant: the ui/hud/<name> directory its layout and style are read from (Default is default)");
  cg_predict = cgi.AddCvar("cg_predict", "1", 0, "Use client side movement prediction");
  cg_quickJoinMaxPing = cgi.AddCvar("cg_quickJoinMaxPing", "200", CVAR_ARCHIVE, "Maximum ping allowed for quick join");
  cg_quickJoinMinClients = cgi.AddCvar("cg_quickJoinMinClients", "1", CVAR_ARCHIVE, "Minimum clients allowed for quick join");
  cg_spritePhysics = cgi.AddCvar("cg_spritePhysics", "1", CVAR_ARCHIVE, "Whether to enable sprite physics or not.");
  // deliberately not archived: the server overrules this whenever it decides what, if anything,
  // is being watched, so a persisted value would be one the player never chose
  cg_cameraMode = cgi.AddCvar("cg_cameraMode", "0", 0,
                               "How the spectator and demo playback camera frames its subject: "
                               "0 first person, 1 third person, 2 follow, 3 cinema.");

  cg_thirdPerson = cgi.AddCvar("cg_thirdPerson", "0", CVAR_ARCHIVE | CVAR_DEVELOPER, "Activate third person perspective.");
  cg_thirdPersonX = cgi.AddCvar("cg_thirdPersonX", "-200", CVAR_ARCHIVE, "The x offset for third person perspective.");
  cg_thirdPersonY = cgi.AddCvar("cg_thirdPersonY", "0", CVAR_ARCHIVE, "The y offset for third person perspective.");
  cg_thirdPersonZ = cgi.AddCvar("cg_thirdPersonZ", "40", CVAR_ARCHIVE, "The z offset for third person perspective.");
  cg_thirdPersonPitch = cgi.AddCvar("cg_thirdPersonPitch", "0", CVAR_ARCHIVE, "The pitch offset for third person perspective.");
  cg_thirdPersonYaw = cgi.AddCvar("cg_thirdPersonYaw", "0", CVAR_ARCHIVE, "The yaw offset for third person perspective.");
#if G_WEAPONS
  cg_drawCrosshair = cgi.AddCvar("cg_drawCrosshair", "1", CVAR_ARCHIVE, "Which crosshair image to use, 0 disables (Default is 1)");
  cg_drawCrosshairAlpha = cgi.AddCvar("cg_drawCrosshairAlpha", "1.0", CVAR_ARCHIVE, "Opacity of the crosshair");
  cg_drawCrosshairColor = cgi.AddCvar("cg_drawCrosshairColor", "default", CVAR_ARCHIVE, "Specifies your crosshair color, in the hex format \"rrggbb\". \"default\" uses white.");
  cg_drawCrosshairHealth = cgi.AddCvar("cg_drawCrosshairHealth", "0", CVAR_ARCHIVE, "Method of coloring the crosshair by health. Range from 1-5, 0 disables.");
  cg_drawCrosshairPulse = cgi.AddCvar("cg_drawCrosshairPulse", "1", CVAR_ARCHIVE, "Pulse the crosshair when picking up items");
  cg_drawCrosshairScale = cgi.AddCvar("cg_drawCrosshairScale", "1", CVAR_ARCHIVE, "Controls the crosshair scale (size)");
#endif
#if G_PICKUPS
  cg_drawBlendPickup = cgi.AddCvar("cg_drawBlendPickup", "1", CVAR_ARCHIVE, "Controls the intensity of the blend flash effect when picking up items.");
  cg_drawBlendPowerup = cgi.AddCvar("cg_drawBlendPowerup", "1", CVAR_ARCHIVE, "Controls the intensity of the blend flash effect when holding a powerup.");
  cg_drawItemPickupEffect = cgi.AddCvar("cg_drawItemPickupEffect", "1", CVAR_ARCHIVE, "Toggles the ring, glow and light shown when an item is picked up.");
  cg_drawItemTimers = cgi.AddCvar("cg_drawItemTimers", "1", CVAR_ARCHIVE, "Draw the powerup respawn timers");
  cg_drawVitalsPulse = cgi.AddCvar("cg_drawVitalsPulse", "1", CVAR_ARCHIVE, "Pulse the vitals when low");
  cg_entityBob = cgi.AddCvar("cg_entityBob", "1", CVAR_ARCHIVE, "Controls the bobbing of items");
  cg_entityRotate = cgi.AddCvar("cg_entityRotate", "1", CVAR_ARCHIVE, "Controls the rotation of items");
#endif
#if G_WALKING
  cg_bob = cgi.AddCvar("cg_bob", "1", CVAR_ARCHIVE, "Scales the view and weapon bob while moving, and the weapon's drop, raise and kick (0 to 2).");
#endif
#if G_NAV
  cg_drawNav = cgi.AddCvar("cg_drawNav", "0", CVAR_DEVELOPER, "Draws the bots' navigation graph near the view, and the node nearest the view in the diagnostics table.");
#endif

#if G_WEAPONS
  cg_autoSwitch = cgi.AddCvar("autoSwitch", "1", CVAR_USER_INFO | CVAR_ARCHIVE, "The weapon auto-switch mode. 0 disables, 1 switches from Blaster only, 2 always switches, 3 switches to new weapons.");
#endif
  cg_color = cgi.AddCvar("color", "default", CVAR_USER_INFO | CVAR_ARCHIVE, "Specifies the effect color for your own weapon trails.");
  cg_helmet = cgi.AddCvar("helmet", "default", CVAR_USER_INFO | CVAR_ARCHIVE, "Specifies your helmet color, in the hex format \"rrggbb\". \"default\" uses the skin or team's defaults.");
#if defined(G_HOOK)
  cg_hookStyle = cgi.AddCvar("hookStyle", "pull", CVAR_USER_INFO | CVAR_ARCHIVE, "Your preferred hook style. Can be either \"pull\", \"swing_manual\", or \"swing_auto\".");
#endif
  cg_pants = cgi.AddCvar("pants", "default", CVAR_USER_INFO | CVAR_ARCHIVE, "Specifies your pants color, in the hex format \"rrggbb\". \"default\" uses the skin or team's defaults.");
  cg_shirt = cgi.AddCvar("shirt", "default", CVAR_USER_INFO | CVAR_ARCHIVE, "Specifies your shirt color, in the hex format \"rrggbb\". \"default\" uses the skin or team's defaults.");
  cg_skin = cgi.AddCvar("skin", DEFAULT_PLAYER_MODEL "/" DEFAULT_PLAYER_SKIN, CVAR_USER_INFO | CVAR_ARCHIVE, "Your player model and skin.");
  cg_skin->Autocomplete = Cg_SkinAutocomplete_f;

  cgi.AddCvar("team", "", CVAR_USER_INFO, "The team you play for, by its name, in team play, this session. Empty, the server assigns you one, or you spectate until you choose.");

  editor = cgi.GetCvar("editor");

  cg_viewMaterialAmbient = cgi.AddCvar("cg_viewMaterialAmbient", ".1", CVAR_DEVELOPER, "The ambient light of viewMaterial, as a map's ambient key.");
  cg_viewMaterialLightIntensity = cgi.AddCvar("cg_viewMaterialLightIntensity", "2", CVAR_DEVELOPER, "The intensity of viewMaterial's light.");
  cg_viewMaterialLightPitch = cgi.AddCvar("cg_viewMaterialLightPitch", "30", CVAR_DEVELOPER, "How far above the square's middle viewMaterial's light is, in degrees.");
  cg_viewMaterialLightYaw = cgi.AddCvar("cg_viewMaterialLightYaw", "30", CVAR_DEVELOPER, "How far to the right of the square's middle viewMaterial's light is, in degrees.");
  cg_viewMaterialScale = cgi.AddCvar("cg_viewMaterialScale", ".25", CVAR_DEVELOPER, "The texture scale of viewMaterial's square, as a map's.");
  cg_viewMaterialSky = cgi.AddCvar("cg_viewMaterialSky", "", CVAR_DEVELOPER, "The sky that metal mirrors in viewMaterial, and that tints its ambient light, in place of a grey one.");

  Cg_InitViewer();

  // add forward to server commands for tab completion

  cgi.AddCmd("wave", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("kill", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("say", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("sayTeam", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("info", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("god", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("noClip", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("spectate", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("join", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("playerList", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("chaseNext", NULL, CMD_CGAME, "Chase the next player, as a spectator or while dead.");
  cgi.AddCmd("chasePrevious", NULL, CMD_CGAME, "Chase the previous player, as a spectator or while dead.");
  cgi.AddCmd("chaseStop", NULL, CMD_CGAME, "Stop chasing and return to free spectator flight.");
#if G_WEAPONS
  cgi.AddCmd("use", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("drop", NULL, CMD_CGAME, NULL);
#endif
#if G_PICKUPS
  cgi.AddCmd("give", NULL, CMD_CGAME, NULL);
#endif
#if G_GAMEPLAY
  cgi.AddCmd("teamName", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("teamSkin", NULL, CMD_CGAME, NULL);
  cgi.AddCmd("ready", NULL, CMD_CGAME, "Start the match, once every player is ready.");
  cgi.AddCmd("notReady", NULL, CMD_CGAME, "Take back `ready`, before the match starts.");
#endif

  cgi.AddCmd("camera", Cg_CameraModeCycle_f, CMD_CGAME,
             "Cycle the first-person, third-person and follow cameras "
             "(demo playback and spectating).");

  Cg_InitGameInfo();

  Cg_InitHud();

  Cg_InitDiscord();

#if defined(G_TECH)
  Cg_Tech_Init();
#endif
#if defined(G_CTF)
  Cg_Ctf_Init();
#endif

  Cg_Vote_Init();
  Cg_Intermission_Init();

  Cg_Module_Init();

  // the main menu is the module's, from Cg_MainViewController, which the module has just installed
  Cg_InitUi();

  // the sound distances follow the module's scale, which it has just set
  cgi.stage->unitsPerMetre = cgameUnitsPerMetre;
  cgi.stage->referenceDistance = cgameSoundReference;
  cgi.stage->maxDistance = cgameSoundMax;

  Cg_Practice_Init();

  cge.ClipEntity = Cg_ClipEntity;

  cgi.Print("Client game module initialized\n");

  Cg_InitHudUi();
}

/**
 * @brief Called when switching game directories or quitting.
 */
static void Cg_Shutdown(void) {

  cgi.Print("Client game module shutdown...\n");

  Cg_ClearDemo();

  Cg_FreeMedia();

  Cg_ShutdownUi();

  Cg_Practice_Shutdown();

  Cg_ShutdownDiscord();

  Cg_Module_Shutdown();

  cgi.stage->unitsPerMetre = 0.f;
  cgi.stage->referenceDistance = cgi.stage->maxDistance = 0.f;

  cgi.FreeTag(MEM_TAG_CGAME_LEVEL);
  cgi.FreeTag(MEM_TAG_CGAME);
}

/**
 * @brief Resolve team info from team configstring
 */
static void Cg_ParseTeamInfo(const char *s) {

  PointerArray *info = $(alloc(PointerArray), initWithDestroy, free);

  char buf[MAX_STRING_CHARS];
  Str_Copy(buf, s, sizeof(buf));
  char *save = NULL;
  for (char *tok = Str_Tokenize(buf, "\\", &save); tok; tok = Str_Tokenize(NULL, "\\", &save)) {
    $(info, add, Str_Duplicate(tok));
  }

  const size_t count = info->count;

  if (count != lengthof(cgameState.teams) * 4) {
    release(info);
    Cg_Error("Invalid team data: %s\n", s);
  }

  CGameTeamInfo *team = cgameState.teams;
  for (size_t i = 0; i < count; i += 4, team++) {

    team->id = atoi((char *) $(info, get, i + 0));

    Str_Copy(team->name, (char *) $(info, get, i + 1), sizeof(team->name));

    team->hue = atoi((char *) $(info, get, i + 2));

    if (!Color_Parse((char *) $(info, get, i + 3), &team->color)) {
      team->color = COLOR_RGB_WHITE;
    }
  }

  release(info);
}

/**
 * @brief The tail of the `Cg_ParseConfigString` chain: nothing claimed, so common parses it.
 */
static bool Cg_ParseConfigString_Common(int32_t index) {
  return false;
}

CGameParseConfigStringHook Cg_ParseConfigString = Cg_ParseConfigString_Common;

/**
 * @brief An updated configuration string has just been received from the server.
 * Refresh related variables and media that aren't managed by the engine.
 */
static void Cg_UpdateConfigString(int32_t i) {

  if (Cg_ParseConfigString(i)) {
    return;
  }

  const char *s = cgi.ConfigString(i);

  switch (i) {
    case CS_GAMEPLAY:
      cgameState.gameplay = (GamePlayId) strtol(s, NULL, 10);
      return;
    case CS_NUM_TEAMS:
      cgameState.numTeams = Clampf(atoi(s), 0, MAX_TEAMS);
      return;
    case CS_TEAM_INFO:
      Cg_ParseTeamInfo(s);
      return;
    case CS_ITEM_SET:
      cgameState.items = (GameItems) strtol(s, NULL, 10);
      return;
    case CS_PRECIPITATION:
      Cg_ParsePrecipitation();
      return;
    case CS_SUN:
      Cg_ParseSun();
      return;
#if defined(G_HOOK)
    case CS_HOOK_PULL_SPEED: {
      char *end;
      cgameState.hookPullSpeed = strtof(s, &end);
      if (end == s || *end || !isfinite(cgameState.hookPullSpeed) || cgameState.hookPullSpeed <= 0.f) {
        Cg_Warn("Invalid hook pull speed \"%s\"\n", s);
        cgameState.hookPullSpeed = PM_SPEED_HOOK_PULL;
      }
      return;
    }
#endif
  }

  if (i >= CS_CORPSES && i < CS_CORPSES + MAX_CORPSES) {
    Cg_LoadClient(&cgameState.corpses[i - CS_CORPSES], s);
    return;
  }

  if (i >= CS_CLIENTS && i < CS_CLIENTS + MAX_CLIENTS) {

    CGameClientInfo *ci = &cgameState.clients[i - CS_CLIENTS];
    Cg_LoadClient(ci, s);

    // the server does not count connected clients for us: the entries it sends are the count
    cgameState.numClients = 0;
    for (int32_t j = 0; j < MAX_CLIENTS; j++) {
      if (*cgi.ConfigString(CS_CLIENTS + j)) {
        cgameState.numClients++;
      }
    }

    // restart the animation of everyone wearing this client info, since the frames it was
    // resolved against may not be the frames of whatever model just replaced it. A corpse is
    // excepted: it is not its owner, and it keeps the animation it died in however they go on
    // to dress. Without that, a client info sent for any reason at all -- and respawning is
    // one -- played a corpse's death over again where it lay.
    const int32_t clientNum = i - CS_CLIENTS;
    for (int32_t j = 0; j < MAX_ENTITIES; j++) {
      ClientEntity *ent = &cgi.client->entities[j];

      if (ent->current.effects & EF_CORPSE) {
        continue;
      }

      if ((ent->current.effects & EF_CLIENT) && ent->current.client == (uint8_t) clientNum) {
        ent->animation1.time = ent->animation2.time = 0;
        ent->animation1.frame = ent->animation2.frame = -1;
      }
    }
  }
}

/**
 * @see cg_main.h
 */
void Cg_LoadConfigStrings(void) {

  static const int32_t indexes[] = { CS_GAMEPLAY, CS_NUM_TEAMS, CS_TEAM_INFO, CS_ITEM_SET };

  for (size_t i = 0; i < lengthof(indexes); i++) {
    if (*cgi.ConfigString(indexes[i])) {
      Cg_UpdateConfigString(indexes[i]);
    }
  }
}

/**
 * @brief React to a parsed server command.
 */
/**
 * @brief Renders an incoming chat message.
 * @details The sender arrives as a client number rather than as text, so the message can be
 * attributed, coloured and filtered by who said it instead of by what it happens to say.
 */
static void Cg_Chat(int32_t client, uint8_t flags, const char *message) {

  const bool team = flags & CHAT_TEAM;
  const int32_t color = team ? ESC_COLOR_TEAM_CHAT : ESC_COLOR_CHAT;
  const SoundSample *sample = team ? cgameMedia.sounds.teamChat : cgameMedia.sounds.chat;

  cgi.PrintLevel(PRINT_CHAT, "%s^%d: %s\n", cgameState.clients[client].name, color, message);

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .flags = S_PLAY_UI
  });
}

/**
 * @brief Accepts an incoming voice frame.
 * @details Presentation only: the frame has already crossed the network, so declining it here
 * saves nothing. Muting is enforced by the server, which refuses to relay in the first place.
 */
static bool Cg_Voice(int32_t client, uint8_t flags) {
  return true;
}

static void Cg_ParsedMessage(int32_t cmd, void *data) {

  switch (cmd) {
    case SV_CMD_CONFIG_STRING:
      Cg_UpdateConfigString((int32_t) (intptr_t) data);
      break;

    case SV_CMD_PRINT:
      Cg_DemoSummaryPrint(data);
      break;
  }
}

/**
 * @brief The tail of the `Cg_ParseServerCommand` chain: nothing claimed, so common parses it.
 */
static bool Cg_ParseServerCommand_Common(int32_t cmd) {
  return false;
}

CGameParseServerCommandHook Cg_ParseServerCommand = Cg_ParseServerCommand_Common;

/**
 * @brief Parse a single server command, returning true on success.
 */
static bool Cg_ParseMessage(int32_t cmd) {

  if (Cg_ParseServerCommand(cmd)) {
    return true;
  }

  switch (cmd) {
    case SV_CMD_SOUND:
      Cg_ParseSound();
      return true;

    case SV_CMD_TEMP_ENTITY:
      Cg_ParseTempEntity();
      return true;

#if G_WEAPONS
    case SV_CMD_MUZZLE_FLASH:
      Cg_ParseMuzzleFlash();
      return true;
#endif

    case SV_CMD_SCORES:
      Cg_ParseScores();
      return true;

    case SV_CMD_MATCH_STATS:
      Cg_Intermission_ParseMatchStats();
      return true;

    case SV_CMD_SNAP_ANGLES:
      cgameState.snapViewAngles = cgi.ReadAngles();
      cgameState.snapAngles = true;
      return true;

    case SV_CMD_CENTER_PRINT:
      Cg_ParseCenterPrint();
      return true;

    case SV_CMD_VIEW_KICK:
      Cg_ParseViewKick();
      return true;

    default:
      break;
  }

  return false;
}

#if defined(G_HOOK)
/**
 * @brief Fetch the server's reported hook pull speed.
 */
float Cg_GetHookPullSpeed(void) {

  return cgameState.hookPullSpeed;
}
#endif

/**
 * @return The gameplay modes that the current game supports, in `gameplays` order, so the name
 * and label a menu offers are the table's own, as the server coerces `g_gameplay` to them.
 */
const GamePlay *Cg_ListGamePlays(size_t *count) {
  static GamePlay gamePlays[lengthof(gameplays)];

  *count = 0;

  for (size_t i = 0; i < lengthof(gameplays); i++) {
    if (GameInfo_HasGamePlay(&cgameInfo, gameplays[i].id)) {
      gamePlays[(*count)++] = gameplays[i];
    }
  }

  return gamePlays;
}

/**
 * @brief Clear any state that should not persist over multiple server connections.
 */
static void Cg_ClearState(void) {

  memset(&cgameState, 0, sizeof(cgameState));

  Cg_ClearDemo();

  Cg_ClearInput();

  Cg_ClearZoom();

  Cg_ClearDelayedSamples();

  Cg_FreeEntities();

  Cg_FreeEditorEntities();

#if G_NAV
  Cg_FreeNav();
#endif

  Cg_ClearHud();

  Cg_ClearScores();

  Cg_ClearUi();

  Cg_StateDidClear();
}

/**
 * @brief The tail of the `Cg_StateDidClear` chain: a notification, so it does nothing.
 */
static void Cg_StateDidClear_Common(void) {
}

CGameStateDidClearHook Cg_StateDidClear = Cg_StateDidClear_Common;

/**
 * @brief Prepares the scene so that early rendering operations may begin.
 */
static void Cg_PrepareScene(const ClientFrame *frame) {

  Cg_PrepareView(frame);

  Cg_PrepareStage(frame);

#if G_NAV
  Cg_PrepareNav(frame);
#endif

  Cg_Practice_CheckPause();

  Cg_UpdateWeather();

  Cg_SceneWillPopulate(frame);
}

/**
 * @brief The tail of the `Cg_SceneWillPopulate` chain: a notification, so it does nothing.
 */
static void Cg_SceneWillPopulate_Common(const ClientFrame *frame) {
}

CGameSceneWillPopulateHook Cg_SceneWillPopulate = Cg_SceneWillPopulate_Common;

/**
 * @brief Populates the scene with entities, sprites, samples, etc.. for the interpolated frame.
 */
static void Cg_PopulateScene(const ClientFrame *frame) {

  Cg_AddPortals(frame);

  Cg_AddEntities(frame);

  Cg_AddEffects();

  Cg_AddFlares();

#if G_NAV
  Cg_AddNav(frame);
#endif

  Cg_AddSprites();

  Cg_AddLights();

  Cg_AddDelayedSamples();

  Cg_AddWeather();

  Cg_SceneDidPopulate(frame);
}

/**
 * @brief The tail of the `Cg_SceneDidPopulate` chain: a notification, so it does nothing.
 */
static void Cg_SceneDidPopulate_Common(const ClientFrame *frame) {
}

CGameSceneDidPopulateHook Cg_SceneDidPopulate = Cg_SceneDidPopulate_Common;

/**
 * @brief Hands the frame to the HUD, and to what the HUD still does outside its View hierarchy.
 */
static void Cg_UpdateScreen(const ClientFrame *frame) {

  Cg_UpdateHud(frame);

  Cg_DrawHud(frame);

  Cg_CheckEditor();

  Cg_ScreenDidUpdate(frame);
}

/**
 * @brief The tail of the `Cg_ScreenDidUpdate` chain: a notification, so it does nothing.
 */
static void Cg_ScreenDidUpdate_Common(const ClientFrame *frame) {
}

CGameScreenDidUpdateHook Cg_ScreenDidUpdate = Cg_ScreenDidUpdate_Common;

/**
 * @brief Entry point that populates and returns the cgame export table with all function pointers.
 */
CGameExport *Cg_LoadCgame(CGameImport *import) {

  cgi = *import;

  cge.apiVersion = CGAME_API_VERSION;
  cge.protocol = PROTOCOL_MINOR;
  cge.name = GAME_NAME;
  cge.defaultVoiceChannel = VOICE_CHANNEL_ALL;

  cge.Init = Cg_Init;
  cge.Shutdown = Cg_Shutdown;
  cge.ClearState = Cg_ClearState;

  cge.LoadMedia = Cg_LoadMedia;
  cge.FreeMedia = Cg_FreeMedia;
  cge.MaterialVariant = Cg_ExportMaterialVariant;

  cge.ParsedMessage = Cg_ParsedMessage;
  cge.ParseMessage = Cg_ParseMessage;
  cge.ParseEditorEntity = Cg_ParseEditorEntity;
  cge.Chat = Cg_Chat;
  cge.Voice = Cg_Voice;

  cge.HandleEvent = Cg_HandleEvent;
  cge.Look = Cg_ExportLook;
  cge.Move = Cg_ExportMove;
  cge.BindKeys = Cg_ExportBindKeys;
  cge.AnalogAxisName = Cg_ExportAnalogAxisName;
  cge.AnalogAxisIsLever = Cg_ExportAnalogAxisIsLever;

  cge.Interpolate = Cg_Interpolate;
  cge.UsePrediction = Cg_ExportUsePrediction;
  cge.PredictMovement = Cg_PredictMovement;

  cge.UpdateLoading = Cg_UpdateLoading;
  cge.PrepareScene = Cg_PrepareScene;
  cge.PopulateScene = Cg_PopulateScene;
  cge.PopulateEditorScene = Cg_PopulateEditorScene;
  cge.UpdateScreen = Cg_UpdateScreen;
  cge.UpdateInstaller = Cg_UpdateInstaller;
  cge.Drop = Cg_Drop;
  cge.UpdateDiscord = Cg_UpdateDiscord;

  return &cge;
}

/**
 * @brief Entry point that names the product this client game belongs to, `GAME_PRODUCT`.
 * @details The client asks before `Cg_LoadCgame`, and before it initializes its renderer at
 * startup, so this can depend on nothing that the import provides.
 */
const char *Cg_Product(void) {
  return GAME_PRODUCT;
}

/**
 * @brief Entry point that names the music that plays in this client game's menus, `GAME_MENU_MUSIC`.
 * @details Like `Cg_Product`, the client asks before `Cg_LoadCgame`, and before it initializes its
 * sound at startup, so this can depend on nothing that the import provides.
 */
const char *Cg_MenuMusic(void) {
  return GAME_MENU_MUSIC;
}
