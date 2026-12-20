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

#include "cg_aces.h"

#include "MainViewController.h"
#include "HomeViewController.h"
#include "FlightControlsViewController.h"
#include "RespawnViewController.h"
#include "SettingsViewController.h"
#include "CreateServerViewController.h"
#include "MarkersView.h"
#include "ChartView.h"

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

Cvar *cg_aircraft;
Cvar *cg_forceLiveries;
Cvar *cg_grassDensity;
Cvar *cg_markers;
Cvar *cg_chart;
Cvar *cg_chartAlpha;
Cvar *cg_chartSize;
Cvar *cg_chartZoom;
Cvar *cg_stickCentering;
Cvar *cg_stickRange;
Cvar *cg_vegetationDensity;
Cvar *cg_seats[MAX_AIRCRAFT];

static struct {
  CGameMediaDidLoadHook MediaDidLoad;
  CGameParseServerCommandHook ParseServerCommand;
  CGameSceneWillPopulateHook SceneWillPopulate;
  CGameParseConfigStringHook ParseConfigString;
  CGameMoveCommandWillRunHook MoveCommandWillRun;
  CGameMoveCommandDidRunHook MoveCommandDidRun;
  CGameSceneDidPopulateHook SceneDidPopulate;
  CGameMainMenuDidLoadHook MainMenuDidLoad;
  CGameSettingsDidLoadHook SettingsDidLoad;
  CGameCreateServerDidLoadHook CreateServerDidLoad;
  CGameCreateServerWillWriteMapListEntryHook CreateServerWillWriteMapListEntry;
  CGameStateDidClearHook StateDidClear;
  CGameEntityClassesHook EntityClasses;
} previous;

static bool installed;

/**
 * @brief The main menu, between whose menus the respawn menu shows; the respawn menu; when the pilot
 * died, or began to wait to join, or 0 while they fly; whether the menu was opened for this wait;
 * and whether it has been seen since it was opened, after which Escape may hide it.
 */
static struct {
  MainViewController *mainMenu;
  RespawnViewController *respawn;
  uint32_t died, rested;
  Button *fly;
  bool respawnOpened, respawnShown;
} module;

/**
 * @brief The cvars whose defaults suit Quetoo's scale, an inch to the unit, and not aces', a metre:
 * a tree 256 m away is far enough to light by its vertices, a map's models and trees are drawn to
 * 4 km, where Quetoo draws them at any distance, and the chase camera sits 14 m behind the aircraft
 * and 3.5 m above it. And the zoom reaches further, to 30 degrees, to search the sky for aircraft. And
 * the sun's shadows, which Quetoo casts in four cascades to 1024 units, a few metres here, are
 * cast in six to 2 km: squares of 8 m, 32 m, 128 m, 512 m and 2 km about the eye, in texels of
 * 4 mm to 1 m, and the whole map. Each default is kept, to be restored as the client game shuts
 * down.
 */
static struct {
  const char *name;
  const char *value;
  char engine[MAX_STRING_CHARS];
} defaults[] = {
  { .name = "r_lightingDistance", .value = "256" },
  { .name = "r_entityDistance", .value = "4096" },
  { .name = "cg_thirdPersonX", .value = "-14" },
  { .name = "cg_thirdPersonY", .value = "0" },
  { .name = "cg_thirdPersonZ", .value = "3.5" },
  { .name = "cg_fovZoomMin", .value = "30" },
  { .name = "r_shadowDirectionalCascades", .value = "6" },
  { .name = "r_shadowDirectionalDistance", .value = "2048" },
};

/**
 * @brief How long, in milliseconds, after their wreck comes to rest, a dead pilot watches it burn
 * before the respawn menu opens.
 */
#define CG_RESPAWN_MENU_DELAY 2000

/**
 * @brief The speed, in metres per second, below which a dead pilot's wreck has come to rest.
 */
#define CG_RESPAWN_REST_SPEED 1.f

/**
 * @brief The longest, in milliseconds, that the respawn menu waits for a wreck to come to rest: a dead
 * pilot's aircraft may glide on a long way.
 */
#define CG_RESPAWN_MENU_WAIT 60000

/**
 * @return The respawn menu, made as it is first asked for, and kept from one showing to the next, so
 * that its chart stays where the pilot left it.
 */
static RespawnViewController *Cg_Respawn(void) {

  if (!module.respawn) {
    module.respawn = (RespawnViewController *) $((ViewController *) alloc(RespawnViewController), init);
  }

  return module.respawn;
}

/**
 * @return True if the main menu shows the respawn menu, between its menus.
 */
static bool Cg_RespawnIsOpen(void) {

  if (!module.mainMenu || !module.respawn) {
    return false;
  }

  return $(module.mainMenu->navigationViewController, topViewController) == (ViewController *) module.respawn;
}

/**
 * @brief Returns the main menu from the respawn menu to its home, if it shows it.
 */
static void Cg_CloseRespawn(void) {

  if (Cg_RespawnIsOpen()) {
    $(module.mainMenu, navigateToViewController, _HomeViewController());
  }
}

/**
 * @brief Opens the respawn menu as the pilot joins, as a spectator who has not chosen their team,
 * or a moment after they die; counts down in it while it is up; and closes it once they fly. It
 * shows in the main menu, between its menus, so that the pilot may change their settings, or
 * anything else, as they wait. It takes the keys from the game the first time it may: at once, or
 * as the console that had them closes. Once seen, Escape hides it, as any menu, and brings it back.
 * They may leave it for another of the main menu's, and it comes back as they return to the game,
 * so that a spectator, who has no other way in, is never stranded. A dead pilot may press fire to
 * respawn as ever. A pilot in flight may open it from Teams, to choose their next flight.
 */
static void Cg_UpdateRespawn(void) {

  const PlayerState *ps = &cgi.client->frame.ps;

  const bool joining = ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE] && ps->pmState.type != PM_FREEZE;
  const bool dead = ps->pmState.type == PM_DEAD && !ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE];

  if (cgi.client->demoServer || !(joining || dead)) {
    module.died = module.rested = 0;
    module.respawnShown = false;
    if (module.respawnOpened) {
      module.respawnOpened = false;
      if (Cg_RespawnIsOpen()) {
        Cg_CloseRespawn();
        if (cgi.GetKeyDest() == KEY_UI) {
          cgi.SetKeyDest(KEY_GAME);
        }
      }
    }

    if (Cg_RespawnIsOpen()) {
      $(module.respawn, update);
    }
    return;
  }

  if (!module.mainMenu) {
    return;
  }

  if (!module.died) {
    module.died = cgi.client->unclampedTime ?: 1;
  }

  // a dead pilot watches their wreck fall, strike the ground and burn a moment before it first opens
  if (!module.respawnOpened && dead) {
    const uint32_t now = cgi.client->unclampedTime;

    if (Vec3_Length(ps->pmState.velocity) < CG_RESPAWN_REST_SPEED) {
      if (!module.rested) {
        module.rested = now ?: 1;
      }
    } else {
      module.rested = 0;
    }

    const bool burned = module.rested && now - module.rested >= CG_RESPAWN_MENU_DELAY;
    if (!burned && now - module.died < CG_RESPAWN_MENU_WAIT) {
      return;
    }
  }

  RespawnViewController *respawn = Cg_Respawn();

  // as the wait begins, whether or not the main menu shows it already, as it does as it appears to a
  // spectator of no team; and as they return to the game from another menu they left it for
  if (!module.respawnOpened) {
    respawn->requested = false;

    $(module.mainMenu, showViewController, (ViewController *) respawn);

    module.respawnOpened = true;
    module.respawnShown = false;
  } else if (!Cg_RespawnIsOpen() && cgi.GetKeyDest() == KEY_GAME) {
    $(module.mainMenu, showViewController, (ViewController *) respawn);

    module.respawnShown = false;
  }

  if (Cg_RespawnIsOpen() && cgi.TopViewController() == (ViewController *) module.mainMenu) {
    if (cgi.GetKeyDest() == KEY_UI) {
      module.respawnShown = true;
    } else if (!module.respawnShown && cgi.GetKeyDest() == KEY_GAME) {
      cgi.SetKeyDest(KEY_UI);
      module.respawnShown = true;
    }
  }

  $(respawn, update);
}

/**
 * @brief Adds the bullets in flight to the scene, the reports of the guns that reach the listener, the
 * pieces shed from aircraft, the windsocks and the gusts' sound, the sun's glare and the clouds.
 */
static void Cg_SceneDidPopulate_Aces(const ClientFrame *frame) {

  previous.SceneDidPopulate(frame);

  Cg_AddBullets();

  Cg_AddReports();

  Cg_AddFlakTrails();

  Cg_AddPieces();
  Cg_AddFires();

  Cg_AddWindsocks();

  Cg_AddWindSound();

  Cg_AddSky();
}

/**
 * @brief ButtonDelegate for Fly, or Finish Flight. Flying, it asks the game to end the flight, and
 * returns to it, where the game's answer shows if it refuses; a practice match the menu paused
 * resumes first, or the paused server would drop the command. Not, it flies where, and in what, the
 * respawn menu has chosen.
 */
static void Cg_Fly_didClick(Button *button) {

  if (Cg_InFlight()) {
    Cg_Practice_Resume();

    cgi.Cbuf("finishFlight\n");

    cgi.SetKeyDest(KEY_GAME);
  } else {
    $(Cg_Respawn(), fly);
  }
}

/**
 * @brief Titles the secondary menu's button for what it does: Finish Flight while the pilot flies, and
 * Fly while they do not, which waits on their choosing where.
 */
static void Cg_UpdateFlyButton(void) {

  if (!module.fly) {
    return;
  }

  const bool flying = Cg_InFlight();

  const char *title = flying ? "Finish Flight" : "Fly";
  if (Str_Compare(module.fly->title->text ?: "", title)) {
    $(module.fly->title, setText, title);
  }

  Control *control = (Control *) module.fly;

  const bool enabled = flying || Cg_ChosenSpawnPlace() || !cgameState.numTeams;
  const unsigned int state = enabled ? control->state & ~ControlStateDisabled : control->state | ControlStateDisabled;
  if (state != control->state) {
    control->state = state;

    // only stateDidChange recomputes the style that carries the disabled appearance
    $(control, stateDidChange);
  }
}

/**
 * @brief Opens, updates and closes the respawn menu, on the main thread, as a menu must be, and
 * colors the view's light and sky for the time of day.
 */
static void Cg_SceneWillPopulate_Aces(const ClientFrame *frame) {

  previous.SceneWillPopulate(frame);

  Cg_UpdateWind();

  Cg_UpdateSky();

  Cg_UpdateRespawn();

  Cg_UpdateFlyButton();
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
    case AE_ARTILLERY_FIRE: {
      const Vec3 muzzle = cgi.ReadPosition();
      const Vec3 dir = cgi.ReadPosition();
      const int32_t calibre = cgi.ReadByte();
      const int32_t fuse = cgi.ReadShort();
      Cg_ArtilleryFire(muzzle, dir, calibre);
      if (fuse > 0) {
        Cg_FlakShell(muzzle, dir, fuse);
      }
      break;
    }
    case AE_SHELL_BURST: {
      const Vec3 point = cgi.ReadPosition();
      const int32_t calibre = cgi.ReadByte();
      Cg_ShellBurst(point, calibre, cgi.ReadByte() != 0);
      break;
    }
    case AE_ARTILLERY_DESTROYED:
      Cg_ArtilleryDestroyed(cgi.ReadPosition());
      break;
    case AE_FLAK_BURST:
      Cg_FlakBurst(cgi.ReadPosition());
      break;
    case AE_GROUND_GUNFIRE: {
      const Vec3 muzzle = cgi.ReadPosition();
      const int32_t bullet = cgi.ReadShort();
      Cg_GroundGunfire(muzzle, bullet, cgi.ReadPosition());
      break;
    }
    case AE_CRASH: {
      const Vec3 origin = cgi.ReadPosition();
      const Vec3 velocity = cgi.ReadPosition();
      Cg_AircraftCrash(origin, velocity, cgi.ReadShort());
      break;
    }
    default:
      Cg_Error("Bad aircraft effect %d\n", effect);
  }

  return true;
}

/**
 * @brief Moves each predicted command through the wind as it blows at the client's time.
 */
static void Cg_MoveCommandWillRun_Aces(PMove *pm, const ClientCmd *cmd) {

  Pm_SetWindTime(cgi.client->time);

  previous.MoveCommandWillRun(pm, cmd);
}

/**
 * @brief Sees our own crash as soon as the command that strikes is predicted, where it strikes.
 */
static void Cg_MoveCommandDidRun_Aces(const PMove *pm, const ClientCmd *cmd) {

  previous.MoveCommandDidRun(pm, cmd);

  Cg_PredictCrash(pm);
}

/**
 * @brief Loads the aircraft that a client's or a corpse's changed info names, if it is new to the
 * level, and leaves the info itself to the built-in handling.
 */
static bool Cg_ParseConfigString_Aces(int32_t index) {

  if (index == CS_WIND) {
    Cg_ParseWind();
  }

  if (index == CS_CLOUDS) {
    Cg_ParseClouds();
  }

  if (index >= CS_AERODROMES && index < CS_AERODROMES + MAX_AERODROMES) {
    Cg_SpawnPlacesChanged();
  }

  if (index >= CS_ARTILLERY && index < CS_ARTILLERY + MAX_ARTILLERY) {
    Cg_ArtilleryChanged();
  }

  if ((index >= CS_CLIENTS && index < CS_CLIENTS + MAX_CLIENTS) ||
      (index >= CS_CORPSES && index < CS_CORPSES + MAX_CORPSES)) {
    Cg_LoadAircraftByInfo(index);
    Cg_ClientInfoChanged(index);
  }

  return previous.ParseConfigString(index);
}

/**
 * @brief The pilot is a person at aircraft scale, one unit to a metre: its own bounds, not the
 * default's player box, which would cull and shadow it as a marine many times its size.
 */
static Box3 Cg_ClientBounds_Aces(const RenderModel *model) {
  return model->bounds;
}

/**
 * @brief Whether the last component of `dir`, or of its parent (an archive in the game's
 * directory), names the game.
 */
static bool Cg_IsGameDir(const char *dir, const char *game) {

  char path[MAX_OS_PATH];
  Str_Copy(path, dir, sizeof(path));

  for (int32_t i = 0; i < 2; i++) {
    char *slash = strrchr(path, '/');
    const char *name = slash ? slash + 1 : path;
    if (!Str_Compare(name, game)) {
      return true;
    }
    if (!slash) {
      break;
    }
    *slash = '\0';
  }

  return false;
}

/**
 * @brief The Player tab offers the pilots aces ships, not the marines `default` supplies beneath
 * it: those whose files resolve in aces's own directory.
 */
static bool Cg_OffersPlayerModel_Aces(const char *model) {

  const char *dir = cgi.RealDir(va("players/%s", model));

  return dir && Cg_IsGameDir(dir, cgi.Game());
}

/**
 * @brief Aces plays none of Quetoo's weapon, ambient or effect sounds.
 */
static void Cg_LoadSounds_Aces(void) {
}

/**
 * @brief Aces draws none of Quetoo's weapon or effect sprites or beams, but its clouds' puffs.
 */
static void Cg_LoadSprites_Aces(RenderAtlas *atlas) {
  Cg_LoadCloudSprites(atlas);
}

/**
 * @brief Aces leaves none of Quetoo's bullet burns or slug marks, but craters, which only
 * aces-data holds.
 */
static void Cg_LoadDecals_Aces(RenderAtlas *atlas) {
  char name[MAX_QPATH];

  for (size_t i = 0; i < lengthof(cgameMedia.decals.crater); i++) {
    Str_Format(name, sizeof(name), "decals/crater_%zd", i);
    cgameMedia.decals.crater[i] = cgi.LoadAtlasImage(atlas, name, IMG_SPRITE);
  }
}

/**
 * @brief Loads the aircraft that the level's clients and wrecks are, their crews, the bomb, the
 * balloons, the windsocks and the weather.
 */
static void Cg_MediaDidLoad_Aces(void) {

  previous.MediaDidLoad();

  Cg_ParseWind();

  Cg_LoadRoster();

  // the level's media are new: only the aircraft its clients and its wrecks are, are loaded, and the
  // pilot model that their crews wear
  Cg_ClearAircraft();
  Cg_ClearEngines();
  Cg_LoadCrew();

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    Cg_LoadAircraftByInfo(CS_CLIENTS + i);
  }

  for (int32_t i = 0; i < MAX_CORPSES; i++) {
    Cg_LoadAircraftByInfo(CS_CORPSES + i);
  }

  Cg_ClearBullets();
  Cg_ClearDebris();
  Cg_LoadDebris();
  Cg_ClearEntities();
  Cg_ClearControls();

  Cg_LoadBalloons();

  Pm_SetWindTime(cgi.client->time);
  Cg_LoadWindsocks();
  Cg_LoadWindSound();

  Cg_LoadBomb();
  Cg_LoadArtillery();

  Cg_LoadSky();
}

/**
 * @brief The level's textures are its season's: the ground under snow in winter, and the leaves
 * turned in autumn and fresh in spring. Summer is a season as the others are: a texture with no
 * season's of its own, as a tree's in summer, is itself, and the ground's is named for each.
 */
static const char *Cg_MaterialVariant_Aces(void) {
  return Cg_LoadSeason();
}

/**
 * @brief The most classes of entity that the client game makes from a level's: Quetoo's and aces's.
 */
#define CG_MAX_ENTITY_CLASSES 32

/**
 * @brief Aces's grass and trees, which it alone makes, besides Quetoo's entities.
 */
static const CGameEntityClass *const *Cg_EntityClasses_Aces(size_t *count) {

  static const CGameEntityClass *classes[CG_MAX_ENTITY_CLASSES];
  static size_t numClasses;

  if (!numClasses) {
    const CGameEntityClass *const *quetoo = previous.EntityClasses(&numClasses);
    assert(numClasses + 2 <= lengthof(classes));

    memcpy(classes, quetoo, numClasses * sizeof(*classes));

    classes[numClasses++] = &cgameMiscGrass;
    classes[numClasses++] = &cgameMiscVegetation;
  }

  *count = numClasses;
  return classes;
}

/**
 * @brief Offers Fly, or Finish Flight, in the main menu.
 */
static void Cg_MainMenuDidLoad_Aces(MainViewController *mainMenu) {

  previous.MainMenuDidLoad(mainMenu);

  module.mainMenu = mainMenu;

  module.fly = $(mainMenu, secondaryButton, "Finish Flight", &(const ButtonDelegate) {
    .didClick = Cg_Fly_didClick,
    .self = mainMenu
  });
}

/**
 * @brief Adds the aircraft's settings to the Graphics tab, beneath its display, view and quality:
 * whether the other pilots' aircraft are drawn in their default liveries; and the vegetation's,
 * beneath its lighting and effects: how dense the grass and the trees grow.
 */
static void Cg_SettingsDidLoad_Aces(SettingsViewController *settings) {

  previous.SettingsDidLoad(settings);

  const struct {
    const char *column, *resource;
  } boxes[] = {
    { "displayColumn", "ui/settings/AircraftSettings.json" },
    { "lightingColumn", "ui/settings/VegetationSettings.json" },
  };

  for (size_t i = 0; i < lengthof(boxes); i++) {

    View *column = $(((ViewController *) settings)->view, descendantWithIdentifier, boxes[i].column);
    assert(column);

    View *box = $$(View, viewWithResourceName, boxes[i].resource, NULL);
    assert(box);

    $(column, addSubview, box);
    release(box);
  }
}

/**
 * @brief The time, the season and the weather that the Create Server menu offers, in its Time, Wind
 * and Sky boxes: each Select's options, and the keys of the map list entry that each writes for every
 * map and scenario selected. Each Select's first option, Scenario, writes none, so that the
 * scenario's own setting holds, or the map's, or the built-in default.
 * @remarks The times are local solar time, at which the sun is due south at noon: early morning and
 * late afternoon are a low sun in winter, and evening is the golden hour in summer and dark in winter.
 * A cloud height sets the clouds' bases and tops together, so that the tops are never beneath the
 * bases, where no cloud forms. A precipitation sets the rain, the snow and the ash together, so that
 * rain over a winter scenario stops its snow. The wind blows from the point that its Select names,
 * toward the yaw that `wind_angle` keeps: 0 is east, and so from the west.
 */
static const struct {
  const char *select;
  struct {
    const char *title, *keys;
  } options[8];
} worldSettings[] = {
  { "time", {
    { "Early morning", "\ttime 07:30\n" },
    { "Late morning", "\ttime 10:30\n" },
    { "Early afternoon", "\ttime 13:30\n" },
    { "Late afternoon", "\ttime 16:30\n" },
    { "Evening", "\ttime 19:00\n" },
    { "Night", "\ttime 23:00\n" },
  } },
  { "timeRate", {
    { "Stopped", "\ttime_rate 0\n" },
    { "Real time", "\ttime_rate 1\n" },
    { "Twice as fast", "\ttime_rate 2\n" },
    { "Ten times as fast", "\ttime_rate 10\n" },
    { "An hour a minute", "\ttime_rate 60\n" },
  } },
  { "season", {
    { "Spring", "\tseason spring\n" },
    { "Summer", "\tseason summer\n" },
    { "Autumn", "\tseason autumn\n" },
    { "Winter", "\tseason winter\n" },
  } },
  { "moon", {
    { "New", "\tmoon new\n" },
    { "First quarter", "\tmoon first\n" },
    { "Full", "\tmoon full\n" },
    { "Last quarter", "\tmoon last\n" },
  } },
  { "windSpeed", {
    { "Calm", "\twind_speed 0\n" },
    { "Light", "\twind_speed 3\n" },
    { "Moderate", "\twind_speed 6\n" },
    { "Fresh", "\twind_speed 9\n" },
    { "Strong", "\twind_speed 12\n" },
  } },
  { "windFrom", {
    { "North", "\twind_angle 270\n" },
    { "Northeast", "\twind_angle 225\n" },
    { "East", "\twind_angle 180\n" },
    { "Southeast", "\twind_angle 135\n" },
    { "South", "\twind_angle 90\n" },
    { "Southwest", "\twind_angle 45\n" },
    { "West", "\twind_angle 0\n" },
    { "Northwest", "\twind_angle 315\n" },
  } },
  { "windGust", {
    { "None", "\twind_gust 0\n" },
    { "Light", "\twind_gust 1\n" },
    { "Moderate", "\twind_gust 2.5\n" },
    { "Strong", "\twind_gust 4\n" },
  } },
  { "windTurbulence", {
    { "None", "\twind_turbulence 0\n" },
    { "Light", "\twind_turbulence 0.5\n" },
    { "Moderate", "\twind_turbulence 1\n" },
    { "Strong", "\twind_turbulence 2\n" },
  } },
  { "clouds", {
    { "Clear", "\tclouds 0\n" },
    { "Few", "\tclouds 0.2\n" },
    { "Scattered", "\tclouds 0.4\n" },
    { "Broken", "\tclouds 0.65\n" },
  } },
  { "cloudHeight", {
    { "Low", "\tcloud_base 800\n\tcloud_top 1500\n" },
    { "Medium", "\tcloud_base 1300\n\tcloud_top 2100\n" },
    { "High", "\tcloud_base 2000\n\tcloud_top 2800\n" },
    { "Towering", "\tcloud_base 1200\n\tcloud_top 3500\n" },
  } },
  { "overcast", {
    { "None", "\tovercast 0\n" },
    { "Partial", "\tovercast 0.5\n" },
    { "Full", "\tovercast 1\n" },
  } },
  { "precipitation", {
    { "None", "\train 0\n\tsnow 0\n\tash 0\n" },
    { "Light rain", "\train 0.15\n\tsnow 0\n\tash 0\n" },
    { "Rain", "\train 0.35\n\tsnow 0\n\tash 0\n" },
    { "Heavy rain", "\train 0.7\n\tsnow 0\n\tash 0\n" },
    { "Light snow", "\train 0\n\tsnow 0.15\n\tash 0\n" },
    { "Snow", "\train 0\n\tsnow 0.3\n\tash 0\n" },
    { "Heavy snow", "\train 0\n\tsnow 0.6\n\tash 0\n" },
    { "Falling ash", "\train 0\n\tsnow 0\n\tash 0.35\n" },
  } },
};

/**
 * @brief Adds the time, the season and the weather to the Create Server menu: its Time beneath the
 * game's settings, and its Wind and its Sky, side by side, beneath the map list, which aces's own
 * stylesheet shortens to make room for them. Each starts at Scenario.
 */
static void Cg_CreateServerDidLoad_Aces(CreateServerViewController *createServer) {

  previous.CreateServerDidLoad(createServer);

  View *view = ((ViewController *) createServer)->view;

  const struct {
    const char *column, *resource, *stylesheet;
  } boxes[] = {
    { "settingsColumn", "ui/play/TimeSettings.json", NULL },
    { "listsColumn", "ui/play/WeatherSettings.json", "ui/play/CreateServer.css" },
  };

  for (size_t i = 0; i < lengthof(boxes); i++) {

    View *column = $(view, descendantWithIdentifier, boxes[i].column);
    assert(column);

    View *box = $$(View, viewWithResourceName, boxes[i].resource, NULL);
    assert(box);

    if (boxes[i].stylesheet) {
      box->stylesheet = $$(Stylesheet, stylesheetWithResourceName, boxes[i].stylesheet);
      assert(box->stylesheet);
    }

    $(column, addSubview, box);
    release(box);
  }

  for (size_t i = 0; i < lengthof(worldSettings); i++) {

    Select *select = (Select *) $(view, descendantWithIdentifier, worldSettings[i].select);
    assert(select);

    $(select, addOption, "Scenario", NULL);

    for (size_t j = 0; j < lengthof(worldSettings[i].options) && worldSettings[i].options[j].title; j++) {
      $(select, addOption, worldSettings[i].options[j].title, (ident) worldSettings[i].options[j].keys);
    }

    $(select, selectOptionWithValue, NULL);
  }
}

/**
 * @brief Writes the time, the season and the weather chosen in the Create Server menu into the map
 * list entry, where each outranks the scenario's.
 */
static void Cg_CreateServerWillWriteMapListEntry_Aces(CreateServerViewController *createServer, String *entry) {

  previous.CreateServerWillWriteMapListEntry(createServer, entry);

  const View *view = ((ViewController *) createServer)->view;

  for (size_t i = 0; i < lengthof(worldSettings); i++) {

    const Select *select = (Select *) $(view, descendantWithIdentifier, worldSettings[i].select);
    if (select) {

      const Option *option = $(select, selectedOption);
      if (option && option->value) {
        $(entry, appendCharacters, (const char *) option->value);
      }
    }
  }
}

/**
 * @brief Closes the respawn menu as the client leaves the server, or the server changes its level,
 * so that the main menu shows no chart of a level that is gone, and the wait begins anew.
 */
static void Cg_StateDidClear_Aces(void) {

  previous.StateDidClear();

  Cg_CloseRespawn();

  module.died = 0;
  module.respawnOpened = module.respawnShown = false;
}

/**
 * @brief A pilot joins by choosing on the chart where to spawn, which in team play chooses their
 * team: the teams menu is the respawn menu.
 */
static ViewController *Cg_TeamsViewController_Aces(void) {
  return retain(Cg_Respawn());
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

  cgameUnitsPerMetre = ACES_UNITS_PER_METRE;

  // an aircraft's engine carries far beyond a footstep's 52 m: full within 15 m, half at about
  // 400 m and silent at 800 m, so an enemy closing is heard and a distant furball is not a roar
  cgameSoundReference = 15.f;
  cgameSoundMax = 800.f;

  for (size_t i = 0; i < lengthof(defaults); i++) {
    const Cvar *var = cgi.GetCvar(defaults[i].name);

    // an init that follows another with no shutdown between would capture aces' own default as the engine's
    if (var && !*defaults[i].engine) {
      Str_Copy(defaults[i].engine, var->defaultString, sizeof(defaults[i].engine));
      cgi.SetCvarDefault(defaults[i].name, defaults[i].value);
    }
  }

  Cg_InstallNameColors();

  cg_stickCentering = cgi.AddCvar("cg_stickCentering", "0.4", CVAR_ARCHIVE, "The time, in seconds, in which the mouse stick eases most of the way back to the middle, or 0 to hold it where it is left.");
  cg_stickRange = cgi.AddCvar("cg_stickRange", "15", CVAR_ARCHIVE, "The mouse movement, in degrees of looking around, that deflects the stick fully.");

  Cg_LoadRoster();

  // each aircraft's seat is named for its make and model, camel-cased: sopwith-camel, cg_seatSopwithCamel
  for (int32_t i = 0; i < Pm_NumAircraft() && i < MAX_AIRCRAFT; i++) {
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
  cg_aircraft = cgi.AddCvar("aircraft", CG_DEFAULT_AIRCRAFT, CVAR_USER_INFO | CVAR_ARCHIVE, "The aircraft to fly, and its livery, as <aircraft>/<livery>, which you choose on the spawn menu. A new livery is worn at once; a new aircraft waits for your next flight, or with cheats enabled, is swapped in at once. Your skin is your pilot.");
  cgi.AddCvar("spawn", "none", CVAR_USER_INFO | CVAR_ARCHIVE, "The aerodrome to spawn at, by its name, which you choose on the spawn menu's chart, and with it your team: a field, to start on it, or one aloft, to start in the air. none until you choose.");
  cgi.AddCvar("fuel", "100", CVAR_USER_INFO | CVAR_ARCHIVE, "The share of the aircraft's tank to spawn with, in percent. The server clamps it to what the tank holds.");
  cgi.AddCvar("salvo", "1", CVAR_USER_INFO | CVAR_ARCHIVE, "The bombs that a press of the release drops at once, as a stick: 1, 2, 4 or 8. bombSalvo steps through them.");
  cgi.AddCvar("bombs", "-1", CVAR_USER_INFO | CVAR_ARCHIVE, "The bombs to spawn with, or -1 for as many as the aircraft carries. The server clamps it to what the aircraft carries.");

  cgi.AddCmd("nextAircraft", Cg_NextAircraft_f, CMD_CGAME, "Choose the next aircraft that your team flew. With cheats enabled, you fly it at once, in place.");
  cgi.AddCmd("prevAircraft", Cg_PrevAircraft_f, CMD_CGAME, "Choose the previous aircraft that your team flew. With cheats enabled, you fly it at once, in place.");
  cgi.AddCmd("nextLivery", Cg_NextLivery_f, CMD_CGAME, "Choose the next livery of your aircraft, which you wear at once.");
  cgi.AddCmd("prevLivery", Cg_PrevLivery_f, CMD_CGAME, "Choose the previous livery of your aircraft, which you wear at once.");

  cg_forceLiveries = cgi.AddCvar("cg_forceLiveries", "0", CVAR_ARCHIVE, "Force all other pilots' aircraft, and their wrecks, into their type's default livery, so that their liveries, each of which takes much video memory, are not loaded.");

  cg_grassDensity = cgi.AddCvar("cg_grassDensity", "1", CVAR_ARCHIVE, "The density of the grass a map grows around the camera (misc_grass), as a multiple of the map's, or 0 for none.");
  cg_vegetationDensity = cgi.AddCvar("cg_vegetationDensity", "3", CVAR_ARCHIVE, "The density of the trees and plants a map scatters (misc_vegetation), as a multiple of the map's, or 0 for none.");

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
  cgi.AddCmd("bombSalvo", Cg_BombSalvo_f, CMD_CGAME, "Step the bombs that a press of the release drops at once: 1, 2, 4, 8, and 1 again.");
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

    Cg_InstallControls();
    Cg_InstallEntities();
    Cg_InstallView();

    Cg_ClientBounds = Cg_ClientBounds_Aces;
    Cg_OffersPlayerModel = Cg_OffersPlayerModel_Aces;
    Cg_LoadSounds = Cg_LoadSounds_Aces;
    Cg_LoadSprites = Cg_LoadSprites_Aces;
    Cg_LoadDecals = Cg_LoadDecals_Aces;

    previous.MediaDidLoad = Cg_MediaDidLoad;
    Cg_MediaDidLoad = Cg_MediaDidLoad_Aces;

    previous.ParseServerCommand = Cg_ParseServerCommand;
    Cg_ParseServerCommand = Cg_ParseServerCommand_Aces;

    previous.ParseConfigString = Cg_ParseConfigString;
    Cg_ParseConfigString = Cg_ParseConfigString_Aces;

    previous.MoveCommandWillRun = Cg_MoveCommandWillRun;
    Cg_MoveCommandWillRun = Cg_MoveCommandWillRun_Aces;

    previous.MoveCommandDidRun = Cg_MoveCommandDidRun;
    Cg_MoveCommandDidRun = Cg_MoveCommandDidRun_Aces;

    previous.SceneWillPopulate = Cg_SceneWillPopulate;
    Cg_SceneWillPopulate = Cg_SceneWillPopulate_Aces;

    previous.SceneDidPopulate = Cg_SceneDidPopulate;
    Cg_SceneDidPopulate = Cg_SceneDidPopulate_Aces;

    previous.MainMenuDidLoad = Cg_MainMenuDidLoad;
    Cg_MainMenuDidLoad = Cg_MainMenuDidLoad_Aces;

    previous.SettingsDidLoad = Cg_SettingsDidLoad;
    Cg_SettingsDidLoad = Cg_SettingsDidLoad_Aces;

    previous.CreateServerDidLoad = Cg_CreateServerDidLoad;
    Cg_CreateServerDidLoad = Cg_CreateServerDidLoad_Aces;

    previous.CreateServerWillWriteMapListEntry = Cg_CreateServerWillWriteMapListEntry;
    Cg_CreateServerWillWriteMapListEntry = Cg_CreateServerWillWriteMapListEntry_Aces;

    previous.StateDidClear = Cg_StateDidClear;
    Cg_StateDidClear = Cg_StateDidClear_Aces;

    Cg_ControlsViewController = Cg_ControlsViewController_Aces;

    Cg_TeamsViewController = Cg_TeamsViewController_Aces;

    Cg_FormatNames = Cg_FormatNames_Aces;

    Cg_WindAt = Cg_WindAt_Aces;

    Cg_PrecipitationCeiling = Cg_PrecipitationCeiling_Aces;

    Cg_SkyOvercast = Cg_SkyOvercast_Aces;

    Cg_AmbientGain = Cg_AmbientGain_Aces;

    Cg_MaterialVariant = Cg_MaterialVariant_Aces;

    previous.EntityClasses = Cg_EntityClasses;
    Cg_EntityClasses = Cg_EntityClasses_Aces;
  }
}

/**
 * @brief Releases the respawn menu, and restores the engine's defaults that aces replaced.
 */
void Cg_Module_Shutdown(void) {

  Cg_WaitCloudShadows();

  Cg_RestoreNameColors();

  // the main menu is already released, with its Fly button, and let go of the respawn menu as it was
  module.mainMenu = NULL;
  module.fly = NULL;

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
