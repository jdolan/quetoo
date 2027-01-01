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

#include "cl_local.h"

#include <Objectively/RESTClient.h>
#include <Objectively/URLCache.h>

static void *handle;

/**
 * @brief The client game's ThreadPool, created for each client game and released when it is
 * unloaded, so that no client game work runs after its module is closed.
 */
static ThreadPool *pool;

/**
 * @brief The client game's RESTClient, created for each client game with a URLSession of its
 * own, so that its requests can be cancelled when it is unloaded.
 */
static RESTClient *restClient;

/**
 * @brief The client game whose default binds were last applied.
 */
static char boundCgame[MAX_QPATH];

/**
 * @brief Fetch the active debug mask.
 */
static DebugFlags Cl_CgameDebugMask(void) {
  return quetoo.debugMask;
}

/**
 * @brief Forwards a debug message from the client game module to the engine console.
 */
static void Cl_CgameDebug(const DebugFlags debug, const char *func, const char *fmt, ...) __attribute__((format(printf, 3, 4)));
static void Cl_CgameDebug(const DebugFlags debug, const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Debugv_(debug, func, fmt, args);

  va_end(args);
}

/**
 * @brief Forwards a warning message from the client game module to the engine console.
 */
static void Cl_CgameWarn(const char *func, const char *fmt, ...) __attribute__((format(printf, 2, 3)));
static void Cl_CgameWarn(const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Warnv_(func, fmt, args);

  va_end(args);
}

/**
 * @brief Handle a client game error. This wraps `Com_Error`, always emitting `ERROR_DROP`.
 */
static void Cl_CgameError(const char *func, const char *fmt, ...) __attribute__((noreturn, format(printf, 2, 3)));
static void Cl_CgameError(const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Errorv_(ERROR_DROP, func, fmt, args);

  va_end(args);
}

/**
 * @brief Message parsing facilities.
 */

static void Cl_ReadData(void *data, size_t len) {
  Net_ReadData(&netMessage, data, len);
}

static int32_t Cl_ReadChar(void) {
  return Net_ReadChar(&netMessage);
}

static int32_t Cl_ReadByte(void) {
  return Net_ReadByte(&netMessage);
}

static int32_t Cl_ReadShort(void) {
  return Net_ReadShort(&netMessage);
}

static int32_t Cl_ReadLong(void) {
  return Net_ReadLong(&netMessage);
}

static char *Cl_ReadString(void) {
  return Net_ReadString(&netMessage);
}

static float Cl_ReadFloat(void) {
  return Net_ReadFloat(&netMessage);
}

static Vec3 Cl_ReadPosition(void) {
  return Net_ReadPosition(&netMessage);
}

static Vec3 Cl_ReadDir(void) {
  return Net_ReadDir(&netMessage);
}

static float Cl_ReadAngle(void) {
  return Net_ReadAngle(&netMessage);
}

static Vec3 Cl_ReadAngles(void) {
  return Net_ReadAngles(&netMessage);
}

/**
 * @brief Returns the current list of known servers for the client game module.
 */
static PointerArray *Cl_Servers(void) {
  return cls.servers;
}

/**
 * @brief Returns the config string at the given index for the client game module.
 */
static char *Cl_ConfigString(int32_t index) {

  if (index < 0 || index > MAX_CONFIG_STRINGS) {
    Com_Warn("Bad index %i\n", index);
    return "";
  }

  return cl.configStrings[index];
}

/**
 * @brief Appends a formatted message to the consoles at the given level.
 */
static void Cl_CgamePrintLevel(int32_t level, const char *fmt, ...) {
  char string[MAX_PRINT_MSG];

  va_list args;
  va_start(args, fmt);
  vsnprintf(string, sizeof(string), fmt, args);
  va_end(args);

  Con_Append(level, string);
}

/**
 * @brief Creates the client game's RESTClient, whose URLSession shares the URLCache of the
 * engine's shared URLSession, so that cached responses survive a client game reload.
 */
static RESTClient *Cl_InitCgame_restClient(void) {

  URLSessionConfiguration *shared = $$(URLSession, sharedInstance)->configuration;
  if (shared->urlCache == NULL) {
    shared->urlCache = $(alloc(URLCache), init);
  }

  URLSessionConfiguration *configuration = $(alloc(URLSessionConfiguration), init);
  configuration->urlCache = retain(shared->urlCache);

  URLSession *session = $(alloc(URLSession), initWithConfiguration, configuration);
  RESTClient *client = $(alloc(RESTClient), initWithSession, session);

  release(session);
  release(configuration);

  return client;
}

/**
 * @return The product that the open client game `library` names with `Cg_Product`, or
 * `DEFAULT_PRODUCT` for one that names none. The string is the module's, and lives only as long as
 * the module stays open.
 */
static const char *Cl_LibraryProduct(void *library) {

  const char *(*func)(void) = (const char *(*)(void)) Sys_LibrarySymbol(library, "Cg_Product");
  const char *product = func ? func() : NULL;

  return product && *product ? product : DEFAULT_PRODUCT;
}

/**
 * @return The music that plays in the menus of the open client game `library`, which it names with
 * `Cg_MenuMusic`, or `DEFAULT_MENU_MUSIC` for one that names none. The string is the module's, and
 * lives only as long as the module stays open.
 */
static const char *Cl_LibraryMenuMusic(void *library) {

  const char *(*func)(void) = (const char *(*)(void)) Sys_LibrarySymbol(library, "Cg_MenuMusic");
  const char *music = func ? func() : NULL;

  return music && *music ? music : DEFAULT_MENU_MUSIC;
}

/**
 * @return The product of the client game that `Com_Cgame` names, or `DEFAULT_PRODUCT`.
 * @details The client asks at startup, before it initializes the renderer that the product's
 * config configures, and so before the client game can run. The module is opened only to ask, and
 * `Cl_InitCgame` opens it again.
 */
const char *Cl_CgameProduct(void) {
  static char product[MAX_QPATH];

  Str_Copy(product, DEFAULT_PRODUCT, sizeof(product));

  void *library = *Com_Cgame() ? Sys_OpenLibrary(Com_Cgame(), "cgame") : NULL;
  if (library) {
    Str_Copy(product, Cl_LibraryProduct(library), sizeof(product));
    Sys_CloseLibrary(library);
  }

  return product;
}

/**
 * @return The menu music of the client game that `Com_Cgame` names, or `DEFAULT_MENU_MUSIC`.
 * @details The client asks at startup, before it initializes the sound that plays it, as
 * `Cl_CgameProduct` is asked before the renderer.
 */
const char *Cl_CgameMenuMusic(void) {
  static char music[MAX_QPATH];

  Str_Copy(music, DEFAULT_MENU_MUSIC, sizeof(music));

  void *library = *Com_Cgame() ? Sys_OpenLibrary(Com_Cgame(), "cgame") : NULL;
  if (library) {
    Str_Copy(music, Cl_LibraryMenuMusic(library), sizeof(music));
    Sys_CloseLibrary(library);
  }

  return music;
}

/**
 * @brief Initializes the client game subsystem, running the client game that
 * `Com_Cgame` names.
 */
void Cl_InitCgame(void) {
  CGameImport import;

  const char *dir = Com_Cgame();

  if (!*dir) {
    Com_Error(ERROR_DROP, "Neither %s nor %s provides a client game module\n", Com_Game(), DEFAULT_GAME);
  }

  void *library = Sys_OpenLibrary(dir, "cgame");
  if (!library) {
    Com_Error(ERROR_DROP, "Failed to open %s's client game module\n", dir);
  }

  Com_Print("Client game initialization...\n");

  memset(&import, 0, sizeof(import));

  import.client = &cl;
  import.state = &cls.state;
  import.server = &cls.server;
  import.demo = &cls.demo;
  import.context = &renderContext;
  import.view = &clientView;
  import.stage = &clientStage;

  import.Print = Com_Print;
  import.PrintLevel = Cl_CgamePrintLevel;
  import.Debug = Cl_CgameDebug;
  import.DebugMask = Cl_CgameDebugMask;
  import.Warn = Cl_CgameWarn;
  import.Error = Cl_CgameError;
  import.Backtrace = Sys_Backtrace;
  import.Tail = Con_Tail;

  import.Malloc = Mem_TagMalloc;
  import.LinkMalloc = Mem_LinkMalloc;
  import.Realloc = Mem_Realloc;
  import.Free = Mem_Free;
  import.FreeTag = Mem_FreeTag;

  import.StatFile = Fs_Stat;
  import.OpenFile = Fs_OpenRead;
  import.SeekFile = Fs_Seek;
  import.ReadFile = Fs_Read;
  import.OpenFileWrite = Fs_OpenWrite;
  import.WriteFileAt = Fs_WriteAt;
  import.WriteFile = Fs_Write;
  import.CloseFile = Fs_Close;
  import.DeleteFile = Fs_Delete;
  import.LoadFile = Fs_Load;
  import.FreeFile = Fs_Free;
  import.EnumerateFiles = Fs_Enumerate;
  import.Game = Com_Game;
  import.RealDir = Fs_RealDir;
  import.EnumerateGames = Com_EnumerateGames;

  import.AddCvar = Cvar_Add;
  import.GetCvar = Cvar_Get;
  import.GetCvarInteger = Cvar_GetInteger;
  import.GetCvarString = Cvar_GetString;
  import.GetCvarValue = Cvar_GetValue;
  import.SetCvarInteger = Cvar_SetInteger;
  import.SetCvarString = Cvar_SetString;
  import.SetCvarValue = Cvar_SetValue;
  import.ForceSetCvarString = Cvar_ForceSetString;
  import.ForceSetCvarValue = Cvar_ForceSetValue;
  import.SetCvarDefault = Cvar_SetDefault;
  import.RestoreCvarDefault = Cvar_RestoreDefault;
  import.ToggleCvar = Cvar_Toggle;
  import.AddCmd = Cmd_Add;
  import.Argv = Cmd_Argv;
  import.AutocompleteMatch = Con_AutocompleteMatch;
  import.Cbuf = Cbuf_AddText;

  import.InstallerConsent = Installer_Consent;

  import.Theme = Ui_Theme;
  import.TopViewController = Ui_TopViewController;
  import.PushViewController = Ui_PushViewController;
  import.PopToViewController = Ui_PopToViewController;
  import.PopViewController = Ui_PopViewController;
  import.PopAllViewControllers = Ui_PopAllViewControllers;
  import.SetHudViewController = Ui_SetHudViewController;
  import.LoadingProgress = Cl_LoadingProgress;

  import.KeyForBind = Cl_KeyForBind;
  import.KeyName = Cl_KeyName;
  import.BindKey = Cl_Bind;
  import.NumJoysticks = Cl_NumJoysticks;
  import.JoystickInfo = Cl_JoystickInfo;
  import.JoystickAxis = Cl_JoystickAxis;
  import.AxisBinding = Cl_GetAxisBinding;
  import.BindAxis = Cl_BindAxis;
  import.UnbindAxis = Cl_UnbindAxis;
  import.BindDefault = Cl_BindDefault;
  import.SetKeyDest = Cl_SetKeyDest;
  import.GetKeyDest = Cl_GetKeyDest;
  import.KeyDown = Cl_KeyDown;
  import.KeyUp = Cl_KeyUp;
  import.KeyState = Cl_KeyState;

  import.Servers = Cl_Servers;
  import.GetServers = Cl_Servers_f;
  import.PollServers = Cl_PollServers;
  import.ServerInfo = Cl_ServerInfo;
  import.Connect = Cl_Connect;
  import.Mapshots = Cl_Mapshots;

  import.ConfigString = Cl_ConfigString;
  import.ReadData = Cl_ReadData;
  import.ReadChar = Cl_ReadChar;
  import.ReadByte = Cl_ReadByte;
  import.ReadShort = Cl_ReadShort;
  import.ReadLong = Cl_ReadLong;
  import.ReadString = Cl_ReadString;
  import.ReadFloat = Cl_ReadFloat;
  import.ReadPosition = Cl_ReadPosition;
  import.ReadDir = Cl_ReadDir;
  import.ReadAngle = Cl_ReadAngle;
  import.ReadAngles = Cl_ReadAngles;
  import.WriteEntityInfoCommand = Cl_WriteEntityInfoCommand;

  import.Bsp = Cm_Bsp;
  import.Worldspawn = Cm_Worldspawn;
  import.EntityValue = Entity_Value;
  import.ScenarioTitle = Cm_ScenarioTitle;
  import.EntityAssign = Entity_Assign;
  import.EntityBrushes = Entity_Brushes;
  import.AllocEntity = Entity_Alloc;
  import.FreeEntity = Entity_Free;
  import.SetEntityKeyValue = Entity_SetKeyValue;
  import.SetEntityPair = Entity_SetPair;
  import.EntityToInfoString = Entity_ToInfoString;
  import.EntityFromInfoString = Entity_FromInfoString;
  import.LoadEntities = Entity_LoadAll;
  import.PointContents = Cl_PointContents;
  import.BoxContents = Cl_BoxContents;
  import.BoxLeafnums = Cm_BoxLeafnums;
  import.PointInsideBrush = Cm_PointInsideBrush;
  import.Trace = Cl_Trace;
  import.TraceToBrush = Cm_TraceToBrush;
  import.BoxTrace = Cm_BoxTrace;
  import.PointLeafnum = Cm_PointLeafnum;

  import.LoadSample = S_LoadSample;
  import.LoadClientModelSample = S_LoadClientModelSample;
  import.LoadClientModelSamples = S_LoadClientModelSamples;
  import.AddSample = S_AddSample;
  import.FilterMusic = S_FilterMusic;
  import.StartVoice = S_StartVoice;
  import.StopVoice = S_StopVoice;
  import.CaptureLevel = S_CaptureLevel;

  import.CreateFramebuffer = R_CreateFramebuffer;
  import.ResizeFramebuffer = R_ResizeFramebuffer;
  import.DestroyFramebuffer = R_DestroyFramebuffer;

  import.LoadSurface = Img_LoadSurface;
  import.LoadSurfaceFromData = Img_LoadSurfaceFromData;
  import.BlurSurface = Img_BlurSurface;
  import.LoadImage = R_LoadImage;
  import.LoadAtlas = R_LoadAtlas;
  import.LoadAtlasImage = R_LoadAtlasImage;
  import.CompileAtlas = R_CompileAtlas;
  import.CreateAnimation = R_CreateAnimation;
  import.LoadMaterial = R_LoadMaterial;
  import.ReloadMaterial = R_ReloadMaterial;
  import.MaterialLightStage = Material_LightStage;
  import.MaterialLights = Material_Lights;
  import.MaterialLightColor = Material_LightColor;
  import.AddMaterialStage = Material_AddStage;
  import.RemoveMaterialStage = Material_RemoveStage;
  import.ResolveMaterialStage = Material_ResolveStage;
  import.ReloadMaterialStages = R_ReloadMaterialStages;
  import.LoadModel = R_LoadModel;
  import.WorldModel = R_WorldModel;
  import.CreateInstanceBuffer = R_CreateInstanceBuffer;
  import.UpdateInstanceBuffer = R_UpdateInstanceBuffer;
  import.FreeInstanceBuffer = R_FreeInstanceBuffer;

  import.InitView = R_InitView;
  import.AddEntity = R_AddEntity;
  import.AddLight = R_AddLight;
  import.AddSprite = R_AddSprite;
  import.AddBeam = R_AddBeam;
  import.AddDecal = R_AddDecal;
  import.AddPortal = R_AddPortal;
  import.DrawPlayerModelView = R_DrawPlayerModelView;
  import.DrawMaterialView = R_DrawMaterialView;
  import.SaveScreenshot = R_SaveScreenshot;
  import.Draw3DLines = R_Draw3DLines;
  import.Draw3DBox = R_Draw3DBox;

  // the module we hold comes down before the new one is asked for anything, so
  // that its Cg_LoadCgame cannot have work undone by the outgoing module's
  // teardown. Nothing below may fail without leaving us no client game at all
  Cl_ShutdownCgame();

  // between the two, as at startup before any client game, so that a change of product swaps the
  // configs before the incoming module registers its cvars, and binds the keys it leaves unbound
  Cl_SetProduct(Cl_LibraryProduct(library));

  // and the menu music, which plays until a level names a playlist of its own
  S_SetMenuMusic(Cl_LibraryMenuMusic(library));

  pool = $(alloc(ThreadPool), initWithSize, 4);
  import.threadPool = pool;

  restClient = Cl_InitCgame_restClient();
  import.restClient = restClient;

  handle = library;

  CGameExport *cgame = Sys_LoadLibrary(handle, "Cg_LoadCgame", &import);

  if (!cgame) {
    handle = Sys_CloseLibrary(handle);
    Com_Error(ERROR_FATAL, "Failed to load %s's client game\n", dir);
  }

  if (cgame->apiVersion != CGAME_API_VERSION) {
    const int32_t version = cgame->apiVersion;
    handle = Sys_CloseLibrary(handle);
    Com_Error(ERROR_FATAL, "%s's client game is version %i, not %i\n", dir, version, CGAME_API_VERSION);
  }

  // ObjectivelyMVC binds Views by class name, from JSON hierarchies and CSS
  // selectors, and the module is opened RTLD_LOCAL so that two modules' symbols
  // cannot coalesce - which leaves it out of the namespace Objectively would
  // otherwise search, and Windows has no such namespace at all. The export
  // table is a static within the module, which is the address Objectively
  // resolves the module by, so that it can drop its Classes when it comes down.
  addClassImage(handle, cgame);

  cls.cgame = cgame;
  cls.cgame->Init();

  Cl_ResolveAxisBindings();

  if (Str_Compare(boundCgame, dir)) {
    Str_Copy(boundCgame, dir, sizeof(boundCgame));
    cls.cgame->BindKeys();
  }

  Com_Print("Client game initialized\n");
  Com_InitSubsystem(QUETOO_CGAME);
}

/**
 * @brief Shuts down the client game subsystem.
 */
void Cl_ShutdownCgame(void) {

  if (!cls.cgame) {
    return;
  }

  Com_Print("Client game shutdown...\n");

  S_StopVoices();

  cls.cgame->Shutdown();
  cls.cgame = NULL;

  // the variant of the textures is the client game's, and outlives it in no other's
  R_SetMaterialVariant(NULL);

  Cl_ResolveAxisBindings();

  Cl_PollServers(false);

  Ui_ResetTheme();

  $(restClient->session, invalidateAndCancel);

  pool = release(pool);

  restClient = release(restClient);

  Cmd_RemoveAll(CMD_CGAME);

  Mem_FreeTag(MEM_TAG_CGAME_LEVEL);
  Mem_FreeTag(MEM_TAG_CGAME);

  Com_Print("Client game down\n");
  Com_QuitSubsystem(QUETOO_CGAME);

  // last, and while the handle is still open: the menus are gone by now, and
  // the Classes this image declared must not outlive it
  removeClassImage(handle);

  handle = Sys_CloseLibrary(handle);
}
