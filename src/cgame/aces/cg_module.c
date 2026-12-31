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
#include "cg_aces_menu.h"

#include "AcesMainViewController.h"
#include "AircraftViewerViewController.h"
#include "HomeViewController.h"
#include "PlayerModelView.h"
#include "DebriefViewController.h"
#include "RespawnViewController.h"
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
Cvar *cg_buildingDistance;
Cvar *cg_forceLiveries;
Cvar *cg_grassDensity;
Cvar *cg_grassDistance;
Cvar *cg_objectDistance;
Cvar *cg_shadowDistance;
Cvar *cg_markers;
Cvar *cg_chart;
Cvar *cg_chartAlpha;
Cvar *cg_chartSize;
Cvar *cg_chartZoom;
Cvar *cg_units;
Cvar *cg_stickCentering;
Cvar *cg_stickRange;
Cvar *cg_vegetationDistance;
Cvar *cg_hedgeDistance;
Cvar *cg_seats[MAX_AIRCRAFT];

static struct {
  CGameMediaDidLoadHook MediaDidLoad;
  CGameParseServerCommandHook ParseServerCommand;
  CGameSceneWillPopulateHook SceneWillPopulate;
  CGameParseConfigStringHook ParseConfigString;
  CGameMoveCommandWillRunHook MoveCommandWillRun;
  CGameMoveCommandDidRunHook MoveCommandDidRun;
  CGameSceneDidPopulateHook SceneDidPopulate;
  CGameStateDidClearHook StateDidClear;
  CGameEntityClassesHook EntityClasses;
  CGameModelDistanceHook ModelDistance;
} previous;

static bool installed;

/**
 * @brief The main menu, between whose menus the respawn menu shows; the respawn menu; the debrief, which
 * shows before it once a flight is over, and whether it is to; the aircraft viewer; when the pilot died, or began to wait to join, or 0 while they fly; whether the menu was opened for this wait; whether
 * it has been seen since it was opened, after which Escape may hide it; and whether the match is over, and
 * the debrief is its.
 */
static struct {
  MainViewController *mainMenu;
  RespawnViewController *respawn;
  DebriefViewController *debrief;
  bool debriefing;
  AircraftViewerViewController *viewer;
  uint32_t died, rested;
  bool respawnOpened, respawnShown;
  bool intermission;
} module;

/**
 * @brief The pilot's own choice of aircraft, while a mission's is chosen for them, or empty. It is archived, so
 * that a game that dies in mid-mission, with the mission's choice saved, still has theirs to give back.
 */
static Cvar *cg_ownAircraft;

/**
 * @brief The cvars whose defaults suit Quetoo's scale, an inch to the unit, and not aces', a metre:
 * the chase camera sits 14 m behind the aircraft and 3.5 m above it. And the zoom reaches further, to 30
 * degrees, to search the sky for aircraft. And the sun's shadows, which Quetoo casts in four cascades to 1024 units, a few metres
 * here, are cast in six to 2 km: squares of 8 m, 32 m, 128 m, 512 m and 2 km about the eye, in texels
 * of 4 mm to 1 m, and the whole map. Each default is kept, to be restored as the client game shuts
 * down. How far a map's buildings, trees and grass are drawn, and hangars, guns and balloons, is aces's
 * own, in `cg_buildingDistance` and its kin.
 */
static struct {
  const char *name;
  const char *value;
  char engine[MAX_STRING_CHARS];
} defaults[] = {
  { .name = "cg_thirdPersonX", .value = "-14" },
  { .name = "cg_thirdPersonY", .value = "0" },
  { .name = "cg_thirdPersonZ", .value = "3.5" },
  { .name = "cg_fovZoomMin", .value = "30" },
  // over open country hardly a block hides another, and the queries that would find it are work for nothing
  { .name = "r_occlude", .value = "0" },
  { .name = "r_shadowDirectionalCascades", .value = "6" },
  { .name = "r_shadowDirectionalDistance", .value = "2048" },
  // the sun on the fields and the clouds runs past what the display shows, where Quetoo's lights
  // indoors rarely do: ACES rolls it off where none would clip it
  { .name = "r_tonemap", .value = "1" },
  // and half a stop where Quetoo's dim rooms want a whole one: in full sun, a stop puts whatever is paler than
  // a middle gray past white, and none leaves an aircraft's shaded side almost black
  { .name = "r_exposure", .value = "0.5" },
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
 * @see cg_aces.h
 */
char *Cg_LevelFile(char *out, size_t size, const char *dir, const char *file) {

  char map[MAX_QPATH];
  StripExtension(Basename(cgi.ConfigString(CS_BSP)), map, sizeof(map));

  if (*map) {
    Str_Format(out, size, "%s/%s/%s", dir, map, file);
  } else {
    *out = '\0';
  }

  return out;
}

/**
 * @see cg_aces.h
 */
RespawnViewController *Cg_Respawn(void) {

  if (!module.respawn) {
    module.respawn = (RespawnViewController *) $((ViewController *) alloc(RespawnViewController), init);
  }

  return module.respawn;
}

/**
 * @brief Closes the aircraft viewer, if it is open, and so shows the menus that it stands over.
 */
static void Cg_CloseAircraftViewer(void) {

  if (module.viewer && cgi.TopViewController() == (ViewController *) module.viewer) {
    cgi.PopViewController();
  }
}

/**
 * @brief Opens the aircraft viewer over the menus: `viewAircraft [aircraft[/livery] [yaw [pitch [zoom]]]]`; or
 * closes it: `viewAircraft exit`.
 * The aircraft is the pilot's own, as their `aircraft` setting names it, if none is named. A yaw
 * stands it at that yaw, as a drag does, and a pitch and a zoom place the camera.
 */
static void Cg_ViewAircraft_f(void) {

  if (!Str_CaseCompare(cgi.Argv(1), "exit")) {
    Cg_CloseAircraftViewer();
    cgi.SetKeyDest(KEY_UI);
    return;
  }

  if (!module.viewer) {
    module.viewer = (AircraftViewerViewController *) $((ViewController *) alloc(AircraftViewerViewController), init);
  }

  const char *aircraft = cgi.Argv(1);
  $(module.viewer, setAircraft, *aircraft ? aircraft : cgi.GetCvar("aircraft")->string);

  AircraftModelView *model = module.viewer->model;

  if (*cgi.Argv(2)) {
    model->turning = false;
    model->yaw = strtof(cgi.Argv(2), NULL);
  }

  // as far as a drag pitches it, and as near and far as the mouse wheel brings it
  if (*cgi.Argv(3)) {
    model->pitch = Clampf(strtof(cgi.Argv(3), NULL), -AIRCRAFT_MODEL_VIEW_MAX_PITCH, AIRCRAFT_MODEL_VIEW_MAX_PITCH);
  }

  if (*cgi.Argv(4)) {
    model->zoom = Clampf(strtof(cgi.Argv(4), NULL), AIRCRAFT_MODEL_VIEW_MIN_ZOOM, AIRCRAFT_MODEL_VIEW_MAX_ZOOM);
  }

  if (cgi.TopViewController() != (ViewController *) module.viewer) {
    cgi.PushViewController((ViewController *) module.viewer);
  }

  cgi.SetKeyDest(KEY_UI);
}

/**
 * @brief Closes the aircraft viewer as the game takes the keys back: it
 * shows over the menus, which Escape hides, and would else be left among them. The console, which a
 * pilot tuning the picture types in, leaves it open.
 */
static void Cg_UpdateAircraftViewer(void) {

  if (cgi.GetKeyDest() == KEY_GAME) {
    Cg_CloseAircraftViewer();
  }
}

/**
 * @return True if the main menu shows the menu, between its menus.
 */
static bool Cg_MenuIsOpen(const ViewController *menu) {
  return module.mainMenu && menu && $(module.mainMenu->navigationViewController, topViewController) == menu;
}

/**
 * @return True if the main menu shows the respawn menu, or the debrief before it.
 */
static bool Cg_RespawnIsOpen(void) {
  return Cg_MenuIsOpen((ViewController *) module.respawn) || Cg_MenuIsOpen((ViewController *) module.debrief);
}

/**
 * @return The debrief, made as it is first asked for.
 */
static DebriefViewController *Cg_Debrief(void) {

  if (!module.debrief) {
    module.debrief = (DebriefViewController *) $((ViewController *) alloc(DebriefViewController), init);
  }

  return module.debrief;
}

/**
 * @brief Reads what the flight that the pilot has finished did, and readies its debrief.
 */
static void Cg_ParseDebrief(void) {

  CGameDebrief debrief = {
    .end = cgi.ReadByte()
  };

  Str_Copy(debrief.name, cgi.ReadString(), sizeof(debrief.name));

  debrief.time = cgi.ReadLong();
  debrief.points = cgi.ReadShort();
  debrief.objectives = cgi.ReadShort();
  debrief.kills = cgi.ReadShort();
  debrief.assists = cgi.ReadShort();
  debrief.last = cgi.ReadByte();

  const int32_t aircraft = cgi.client->frame.ps.stats[STAT_AIRCRAFT];
  Str_Copy(debrief.aircraft, Pm_Aircraft(aircraft)->title, sizeof(debrief.aircraft));

  $(Cg_Debrief(), setFlight, &debrief);
  module.debriefing = true;
}

/**
 * @return True if the flight that the pilot is debriefed on was their last, a single life's.
 */
static bool Cg_FlewLast(void) {
  return module.debriefing && module.debrief->lastFlight;
}

/**
 * @see cg_aces.h
 */
void Cg_EndDebrief(void) {

  module.debriefing = false;

  $(module.mainMenu, showViewController, (ViewController *) Cg_Respawn());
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
 * @brief Takes the keys from the game for the menu that shows between the main menu's, the first time it
 * may: at once, or as the console that had them closes. Once it has been seen, Escape hides it.
 */
static void Cg_ShowWaitingMenu(void) {

  if (cgi.TopViewController() != (ViewController *) module.mainMenu) {
    return;
  }

  if (cgi.GetKeyDest() == KEY_UI) {
    module.respawnShown = true;
  } else if (!module.respawnShown && cgi.GetKeyDest() == KEY_GAME) {
    cgi.SetKeyDest(KEY_UI);
    module.respawnShown = true;
  }
}

/**
 * @brief Debriefs the match once it is over: who won, what the pilot did in it, and what may be played next.
 * Escape hides it, for the scene, over which the HUD shows the scores and the vote.
 */
static void Cg_UpdateIntermission(void) {

  if (!module.mainMenu) {
    return;
  }

  DebriefViewController *debrief = Cg_Debrief();

  if (!module.intermission) {
    $(debrief, setMatch);
    $(module.mainMenu, showViewController, (ViewController *) debrief);

    module.intermission = true;
    module.respawnOpened = module.respawnShown = module.debriefing = false;
  } else if (!Cg_MenuIsOpen((ViewController *) debrief) && cgi.GetKeyDest() == KEY_GAME) {
    $(module.mainMenu, showViewController, (ViewController *) debrief);
  }

  if (Cg_MenuIsOpen((ViewController *) debrief)) {
    Cg_ShowWaitingMenu();
  }

  // a practice match, which the menu pauses, would never send its result
  Cg_Practice_Resume();

  $(debrief, update);
}

/**
 * @brief Opens the respawn menu as the pilot joins, as a spectator who has not chosen their team,
 * or a moment after they die; counts down in it while it is up; and closes it once they fly. It
 * shows in the main menu, between its menus, so that the pilot may change their settings, or
 * anything else, as they wait. It takes the keys from the game the first time it may: at once, or
 * as the console that had them closes. Once seen, Escape hides it, as any menu, and brings it back.
 * They may leave it for another of the main menu's, and it comes back as they return to the game,
 * so that a spectator, who has no other way in, is never stranded. A dead pilot may press fire to
 * respawn as ever. A pilot in flight may open it from Teams, to choose their next flight. One who has
 * finished a flight sees its debrief first, at once; as does one who has died in a practice match, once they
 * have watched their wreck. After the last flight of a single life, there is only the debrief.
 */
static void Cg_UpdateRespawn(void) {

  if (cgameState.nextMap.active && !cgi.client->demoServer) {
    Cg_UpdateIntermission();
    return;
  }

  if (module.intermission) {
    module.intermission = false;
    Cg_CloseRespawn();
  }

  const PlayerState *ps = &cgi.client->frame.ps;

  const bool joining = ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE] && ps->pmState.type != PM_FREEZE;
  const bool dead = ps->pmState.type == PM_DEAD && !ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE];

  if (cgi.client->demoServer || !(joining || dead)) {
    module.died = module.rested = 0;
    module.respawnShown = false;
    if (module.respawnOpened) {
      module.respawnOpened = module.debriefing = false;
      if (Cg_RespawnIsOpen()) {
        Cg_CloseRespawn();
        if (cgi.GetKeyDest() == KEY_UI) {
          cgi.SetKeyDest(KEY_GAME);
        }
      }
    }

    if (Cg_MenuIsOpen((ViewController *) module.respawn)) {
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

  // one who has finished a flight waits as a dead pilot does, but keeps their health
  const bool killed = dead && ps->stats[STAT_HEALTH] <= 0;

  // a dead pilot watches their wreck fall, strike the ground and burn a moment before it first opens
  if (!module.respawnOpened && dead && (killed || !module.debriefing)) {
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

  // from the debrief, they may go to Teams, which is the respawn menu, as well as by its Continue, but not
  // after their last flight
  if (Cg_MenuIsOpen((ViewController *) respawn)) {
    if (Cg_FlewLast()) {
      $(module.mainMenu, showViewController, (ViewController *) module.debrief);
    } else {
      module.debriefing = false;
    }
  }

  ViewController *menu = module.debriefing ? (ViewController *) module.debrief : (ViewController *) respawn;

  // as the wait begins, whether or not the main menu shows it already, as it does as it appears to a
  // spectator of no team; and as they return to the game from another menu they left it for
  if (!module.respawnOpened) {
    respawn->requested = false;

    $(module.mainMenu, showViewController, menu);

    module.respawnOpened = true;
    module.respawnShown = false;
  } else if (!Cg_RespawnIsOpen() && cgi.GetKeyDest() == KEY_GAME) {
    $(module.mainMenu, showViewController, menu);

    module.respawnShown = false;
  }

  if (Cg_RespawnIsOpen()) {
    Cg_ShowWaitingMenu();
  }

  if (module.debriefing) {
    $(module.debrief, update);
  }

  // behind the debrief it may never have shown, and so have no view yet, as after an `r_restart` in flight, which makes
  // it anew. It updates as it appears
  if (Cg_MenuIsOpen((ViewController *) respawn)) {
    $(respawn, update);
  }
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

  Cg_AddVehicleSounds();

  Cg_AddWindSound();

  Cg_AddSky();
}

/**
 * @brief Asks the game to end the flight, and returns to it, where the pilot sees their wreck if they had not landed;
 * a practice match that the menu paused resumes first, or the paused server would drop the command. A Dialog's Ok
 * runs it too, by when the flight may be over.
 */
static void Cg_FinishFlight(ident data) {

  if (!Cg_InFlight()) {
    return;
  }

  Cg_Practice_Resume();

  cgi.Cbuf("finishFlight\n");

  cgi.SetKeyDest(KEY_GAME);
}

/**
 * @see cg_aces.h
 * @remarks A pilot who has not landed, or still rolls too fast to climb out, is asked first whether they are sure.
 */
void Cg_FlyOrFinishFlight(void) {

  if (module.intermission || Cg_FlewLast()) {
    return;
  }

  if (module.debriefing && Cg_MenuIsOpen((ViewController *) module.debrief)) {
    Cg_EndDebrief();
  } else if (Cg_InFlight()) {
    if (Pm_MayClimbOut(&cgi.client->frame.ps.pmState)) {
      Cg_FinishFlight(NULL);
    } else {
      $(module.mainMenu, presentDialog, &(const Dialog) {
        .message = "Are you sure? You will forfeit all points for this flight.",
        .ok = "Yes",
        .cancel = "No",
        .okFunction = Cg_FinishFlight
      });
    }
  } else {
    $(Cg_Respawn(), fly);
  }
}

/**
 * @brief Titles the secondary menu's button for what it does: Finish Flight while the pilot flies; Continue
 * at the debrief of a flight; and else Fly, which waits on their choosing where. Once the match is over, it
 * does nothing, and counts down to the next, which a practice match has none of. Nor has a practice match,
 * which is the player's own, a server to disconnect from.
 */
static void Cg_UpdateSecondaryMenu(void) {

  const AcesMainViewController *mainMenu = (AcesMainViewController *) module.mainMenu;

  Button *fly = mainMenu ? mainMenu->fly : NULL;
  if (!fly) {
    return;
  }

  $((View *) mainMenu->disconnect, setVisibility,
    cgi.GetCvarInteger("sv_practice") ? ViewVisibilityHidden : ViewVisibilityVisible);

  char title[MAX_QPATH];
  bool enabled = true;

  if (module.intermission) {
    char *time = MVC_StripColorEscapes(cgi.ConfigString(CS_TIME));
    Str_Copy(title, cgameState.nextMap.practice ? "Battle over" : va("Next battle in %s", time + strspn(time, " ")), sizeof(title));
    free(time);

    enabled = false;
  } else if (Cg_FlewLast()) {
    Str_Copy(title, "Sortie over", sizeof(title));

    enabled = false;
  } else if (module.debriefing && Cg_MenuIsOpen((ViewController *) module.debrief)) {
    Str_Copy(title, "Continue", sizeof(title));
  } else if (Cg_InFlight()) {
    Str_Copy(title, "Finish Flight", sizeof(title));
  } else {
    Str_Copy(title, "Fly", sizeof(title));
    enabled = Cg_ChosenSpawnPlace() || !cgameState.numTeams;
  }

  if (Str_Compare(fly->title->text ?: "", title)) {
    $(fly->title, setText, title);
  }

  Control *control = (Control *) fly;

  const unsigned int state = enabled ? control->state & ~ControlStateDisabled : control->state | ControlStateDisabled;
  if (state != control->state) {
    control->state = state;

    // only stateDidChange recomputes the style that carries the disabled appearance
    $(control, stateDidChange);
  }
}

/**
 * @brief Opens, updates and closes the respawn menu, on the main thread, as a menu must be, colors the
 * view's light and sky for the time of day, and lands the rain on the pilot's goggles, in front of the view,
 * which is prepared by now.
 */
static void Cg_SceneWillPopulate_Aces(const ClientFrame *frame) {

  previous.SceneWillPopulate(frame);

  Cg_UpdateWind();

  Cg_UpdateSky();

  Cg_UpdateRespawn();

  Cg_UpdateAircraftViewer();

  Cg_UpdateSecondaryMenu();

  Cg_UpdateMusic();

  Cg_AddRaindrops();

  Cg_AddHedges();
  Cg_AddOrchards();
}

/**
 * @brief Parses the effects of aircraft and their weapons, and the debrief of a flight.
 */
static bool Cg_ParseServerCommand_Aces(int32_t cmd) {

  if (cmd == SV_CMD_WAKES) {
    Cg_ParseWakes();
    return true;
  }

  if (cmd == SV_CMD_DEBRIEF) {
    Cg_ParseDebrief();
    return true;
  }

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
        Cg_Gunfire(ent, Cg_CrewMuzzle(ent, index, mount), bullet, velocity);
        Cg_CrewFired(ent, mount, velocity);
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
    case AE_TREE: {
      const Vec3 point = cgi.ReadPosition();
      const bool trunk = cgi.ReadByte() != 0;
      Cg_TreeStruck(point, trunk, cgi.ReadByte());
      break;
    }
    case AE_BURST: {
      const Vec3 origin = cgi.ReadPosition();
      const float scale = Pm_BombScale(Pm_Bomb(cgi.ReadByte()));
      Cg_Burst(origin, scale, cgi.ReadByte() != 0);
      break;
    }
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
    case AE_HANGAR_DESTROYED:
    case AE_VEHICLE_DESTROYED: {
      const Vec3 middle = cgi.ReadPosition();
      const float halfX = cgi.ReadByte();
      const float halfY = cgi.ReadByte();
      if (effect == AE_HANGAR_DESTROYED) {
        Cg_HangarDestroyed(middle, halfX, halfY);
      } else {
        Cg_VehicleDestroyed(middle, halfX, halfY);
      }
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
  Cg_UpdateWakes();

  // our own aircraft never feels its own wake
  Pm_SetWakeOwner(cgi.client->frame.valid ? cgi.client->frame.ps.client : -1);

  previous.MoveCommandWillRun(pm, cmd);
}

/**
 * @brief Sees our own crash as soon as the command that strikes is predicted, where it strikes.
 */
static void Cg_MoveCommandDidRun_Aces(const PMove *pm, const ClientCmd *cmd) {

  previous.MoveCommandDidRun(pm, cmd);

  Pm_SetWakeOwner(-1);

  Cg_PredictCrash(pm);
}

/**
 * @brief Gives the pilot back the aircraft, and the livery of it, that they had chosen before a mission chose
 * another for them.
 */
static void Cg_RestoreAircraft(void) {

  if (*cg_ownAircraft->string) {
    cgi.SetCvarString("aircraft", cg_ownAircraft->string);
    cgi.SetCvarString(cg_ownAircraft->name, "");
  }
}

/**
 * @brief Chooses for a mission's player, in the respawn menu, what its mission has them fly: their team, their
 * field and their aircraft, in the livery that the mission names, else the one that they wear of it.
 */
static void Cg_ParseMission(void) {

  const char *mission = cgi.ConfigString(CS_MISSION);

  char team[MAX_QPATH] = "", field[MAX_QPATH] = "", aircraft[MAX_QPATH] = "";
  InfoString_Get(mission, "team", team, sizeof(team));
  InfoString_Get(mission, "field", field, sizeof(field));
  InfoString_Get(mission, "aircraft", aircraft, sizeof(aircraft));

  char livery[MAX_QPATH] = "";
  InfoString_Get(mission, "livery", livery, sizeof(livery));

  if (!*team) {
    return;
  }

  cgi.SetCvarString("team", team);
  cgi.SetCvarString("spawn", field);

  const char *own = cgi.GetCvar("aircraft")->string;

  char worn[MAX_QPATH];
  Str_Copy(worn, own, sizeof(worn));
  worn[strcspn(worn, "/")] = '\0';

  // once for a level, so that what they choose instead of it stands
  if (*aircraft && !*cg_ownAircraft->string && (*livery || Str_CaseCompare(worn, aircraft))) {
    cgi.SetCvarString(cg_ownAircraft->name, own);
    cgi.SetCvarString("aircraft", va("%s/%s", aircraft, *livery ? livery : "default"));
  }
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
 * @brief The preview's figure is a pilot, drawn at the world's scale, a metre to the unit, with their
 * origin at the seat: they stand 1.6 m tall, their feet 0.5 m below it, with no weapon and no podium.
 */
static void Cg_PreparePlayerModelView_Aces(PlayerModelView *view) {

  view->height = 1.6f;
  view->middle = .28f;
}

/**
 * @brief Aces plays none of Quetoo's weapon, ambient or effect sounds.
 */
static void Cg_LoadSounds_Aces(void) {
}

/**
 * @brief Aces draws none of Quetoo's weapon or effect sprites or beams, but its clouds' puffs, and the
 * raindrops on the pilot's goggles.
 */
static void Cg_LoadSprites_Aces(RenderAtlas *atlas) {
  Cg_LoadCloudSprites(atlas);
  Cg_LoadRaindrops(atlas);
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
 * @brief Loads the aircraft that the level's clients, wrecks and parked aircraft are, their crews, the bomb, the
 * balloons, the windsocks and the weather.
 */
static void Cg_MediaDidLoad_Aces(void) {

  previous.MediaDidLoad();

  Cg_ParseWind();
  Cg_ParseMission();

  Cg_LoadRoster();

  // the level's media are new: only the aircraft its clients, its wrecks and its parked aircraft are, are loaded,
  // and the pilot model that their crews wear
  Cg_ClearAircraft();
  Cg_ClearEngines();
  Cg_LoadCrew();

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    Cg_LoadAircraftByInfo(CS_CLIENTS + i);
  }

  for (int32_t i = 0; i < MAX_CORPSES; i++) {
    Cg_LoadAircraftByInfo(CS_CORPSES + i);
  }

  Cg_LoadParkedAircraft();

  Cg_ClearBullets();
  Cg_ClearWakes();
  Cg_ClearDebris();
  Cg_LoadDebris();
  Cg_LoadSearchlights();
  Cg_ClearEntities();
  Cg_ClearControls();

  Cg_LoadBalloons();
  Cg_LoadVehicles();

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
    assert(numClasses + 4 <= lengthof(classes));

    memcpy(classes, quetoo, numClasses * sizeof(*classes));

    classes[numClasses++] = &cgameMiscGrass;
    classes[numClasses++] = &cgameMiscVegetation;
    classes[numClasses++] = &cgameMiscHedges;
    classes[numClasses++] = &cgameMiscTerraces;
  }

  *count = numClasses;
  return classes;
}

/**
 * @brief A map's buildings, its models under `models/mapobjects/buildings/`, are drawn to
 * `cg_buildingDistance`, and its other models as far as the previous answers.
 */
static float Cg_ModelDistance_Aces(const RenderModel *model) {

  if (model && Str_HasPrefix(model->media.name, "models/mapobjects/buildings/")) {
    return Maxf(cg_buildingDistance->value, 0.f) * cgameUnitsPerMetre;
  }

  return previous.ModelDistance(model);
}

/**
 * @brief A mission is won by its player's team if the player accomplished it, and else by the other. A match
 * is won on objective points, where the level plays for them, or else on points, as the game announces it and
 * its debrief tells it.
 */
static int32_t Cg_WinningTeam_Aces(const GameScore *teams, size_t count) {

  char id[MAX_QPATH] = "", won[MAX_QPATH] = "";
  InfoString_Get(cgi.ConfigString(CS_MISSION), "id", id, sizeof(id));
  InfoString_Get(cgi.ConfigString(CS_MISSION), "won", won, sizeof(won));

  if (*id && *won) {
    for (size_t i = 0; i < count; i++) {
      if (((teams[i].flags & ~SCORE_AGGREGATE) == atoi(id)) == (*won == '1')) {
        return (int32_t) i;
      }
    }
  }

  int32_t points[MAX_TEAMS], objectives[MAX_TEAMS];

  for (size_t i = 0; i < count; i++) {
    points[i] = teams[i].score;
    objectives[i] = teams[i].objectives;
  }

  bool onObjectives;
  return Cg_LeadingTeam(points, objectives, count, &onObjectives);
}

/**
 * @brief The main menu is aces's own, AcesMainViewController. The module keeps it, without a reference
 * of its own, to show the respawn menu between its menus.
 */
static MainViewController *Cg_MainViewController_Aces(void) {

  module.mainMenu = $((MainViewController *) alloc(AcesMainViewController), init);

  return module.mainMenu;
}

/**
 * @brief aces's look, doped linen: the stencil of a fuselage's serial for the menus, the tabs and
 * the titles, and Libre Franklin for the rest. Both faces ship in aces-data.
 */
static Stylesheet *Cg_Stylesheet_Aces(void) {

  Cg_CacheFont("ui/fonts/StardosStencil-Bold.ttf", "Stardos Stencil");
  Cg_CacheFont("ui/fonts/LibreFranklin-Regular.ttf", "Libre Franklin");
  Cg_CacheFont("ui/fonts/LibreFranklin-SemiBold.ttf", "Libre Franklin SemiBold");

  Stylesheet *stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/aces.css");

  // a name in the HUD's text is drawn by its escapes, in the palette that the stylesheet spells, and the
  // HUD draws nothing before it is read
  Cg_InstallNameColors(stylesheet);

  return stylesheet;
}

/**
 * @brief Closes the respawn menu as the client leaves the server, or the server changes its level,
 * so that the main menu shows no chart of a level that is gone, and the wait begins anew.
 */
static void Cg_StateDidClear_Aces(void) {

  previous.StateDidClear();

  Cg_CloseRespawn();
  Cg_RestoreAircraft();
  Cg_ClearHedges();
  Cg_ClearOrchards();

  module.died = 0;
  module.respawnOpened = module.respawnShown = module.debriefing = module.intermission = false;
}

/**
 * @brief Installs the flight controls, the aircraft, and the cockpit and chase cameras.
 */
void Cg_Module_Init(void) {

  cgameUnitsPerMetre = ACES_UNITS_PER_METRE;

  // the follow camera swings about an aircraft from a wing's length to a furball's breadth
  cgameFollowNear = 6.f;
  cgameFollowFar = 400.f;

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
  cg_ownAircraft = cgi.AddCvar("cg_ownAircraft", "", CVAR_ARCHIVE, "The aircraft that you had chosen before a mission chose its own for you, while you fly it; else empty.");
  Cg_RestoreAircraft();

  cgi.AddCvar("spawn", "none", CVAR_USER_INFO | CVAR_ARCHIVE, "The aerodrome to spawn at, by its name, which you choose on the spawn menu's chart, and with it your team: a field, to start on it, or one aloft, to start in the air. none until you choose.");
  cgi.AddCvar("fuel", "100", CVAR_USER_INFO | CVAR_ARCHIVE, "The share of the aircraft's tank to spawn with, in percent. The server clamps it to what the tank holds.");
  cgi.AddCvar("salvo", "1", CVAR_USER_INFO | CVAR_ARCHIVE, "The bombs that a press of the release drops at once, as a stick: 1, 2, 4 or 8. bombSalvo steps through them.");
  cgi.AddCvar("bombLoad", "1", CVAR_USER_INFO | CVAR_ARCHIVE, "The bomb load to spawn with, which you choose on the spawn menu: 0 for none, or the number of one of the aircraft's loads, counting from 1, each whole and then halved. The server gives you the first for one the aircraft has not.");

  cgi.AddCmd("wakes", Cg_Wakes_f, CMD_CGAME, "Reports the propeller wakes that are held, and the nearest to the view.");
  cgi.AddCmd("nextAircraft", Cg_NextAircraft_f, CMD_CGAME, "Choose the next aircraft that your team flew. With cheats enabled, you fly it at once, in place.");
  cgi.AddCmd("prevAircraft", Cg_PrevAircraft_f, CMD_CGAME, "Choose the previous aircraft that your team flew. With cheats enabled, you fly it at once, in place.");
  cgi.AddCmd("viewAircraft", Cg_ViewAircraft_f, CMD_CGAME, "Open the aircraft viewer, which shows an aircraft in a light of its own, to turn and look about: viewAircraft [aircraft[/livery] [yaw [pitch [zoom]]]]. Your own aircraft if none is named. viewAircraft exit closes it.");
  cgi.AddCmd("nextLivery", Cg_NextLivery_f, CMD_CGAME, "Choose the next livery of your aircraft, which you wear at once.");
  cgi.AddCmd("prevLivery", Cg_PrevLivery_f, CMD_CGAME, "Choose the previous livery of your aircraft, which you wear at once.");

  cg_forceLiveries = cgi.AddCvar("cg_forceLiveries", "0", CVAR_ARCHIVE, "Force all other pilots' aircraft, and their wrecks, into their type's default livery, so that their liveries, each of which takes much video memory, are not loaded.");

  cg_grassDensity = cgi.AddCvar("cg_grassDensity", "1", CVAR_ARCHIVE, "The density of the grass a map grows around the camera (misc_grass), as a multiple of the map's, or 0 for none.");

  cg_buildingDistance = cgi.AddCvar("cg_buildingDistance", "512", CVAR_ARCHIVE, "The distance, in metres, to which a map's buildings are drawn, dissolving over the last eighth of it, or 0 to draw them to the horizon.");
  cg_objectDistance = cgi.AddCvar("cg_objectDistance", "2048", CVAR_ARCHIVE, "The distance, in metres, to which hangars, artillery, anti-aircraft guns and machine-gun nests are drawn, dissolving over the last eighth of it, or 0 to draw them at any distance. Balloons are drawn four times as far. Aircraft that fly are drawn at any distance.");
  cg_shadowDistance = cgi.AddCvar("cg_shadowDistance", "2048", CVAR_ARCHIVE, "The distance, in metres, to which aircraft, wrecks, hangars, guns and balloons cast shadows, or 0 for any distance. Your own aircraft, and the one you follow, always casts its own; the land and its buildings keep theirs.");
  cg_hedgeDistance = cgi.AddCvar("cg_hedgeDistance", "400", CVAR_ARCHIVE, "The distance, in metres, to which the hedges and stone walls along the fields are drawn, dissolving over the last eighth of it, from 100 to 1500.");
  cg_vegetationDistance = cgi.AddCvar("cg_vegetationDistance", "1024", CVAR_ARCHIVE, "The distance, in metres, to which the trees and plants a map scatters (misc_vegetation) are drawn, dissolving over the last eighth of it, or 0 to draw them at any distance.");
  cg_grassDistance = cgi.AddCvar("cg_grassDistance", "128", CVAR_ARCHIVE, "The distance, in metres, to which the grass a map grows around the camera (misc_grass) is drawn, dissolving over the last eighth of it, or 0 for none.");

  cg_markers = cgi.AddCvar("cg_markers", "0", CVAR_ARCHIVE, "Whether to mark the aerodromes and other places on the screen, with their distances, if the server allows it.");

  cgi.AddCmd("markers", Cg_Markers_f, CMD_CGAME, "Show or hide the markers of the aerodromes and other places, with their distances.");

  cg_chart = cgi.AddCvar("cg_chart", "0", CVAR_ARCHIVE, "Whether to show the chart in flight, if the server allows it.");
  cg_chartAlpha = cgi.AddCvar("cg_chartAlpha", "0.66", CVAR_ARCHIVE, "The opacity of the chart in flight.");
  cg_chartSize = cgi.AddCvar("cg_chartSize", "0.4", CVAR_ARCHIVE,
                             "The height of the chart in flight, as a share of the screen's. Its width is in the chart's own proportion.");
  cg_chartZoom = cgi.AddCvar("cg_chartZoom", "1", CVAR_ARCHIVE,
                             "The range at which the chart in flight follows the aircraft: 0, 2.5 km, to 3, the whole chart.");

  cg_units = cgi.AddCvar("cg_units", "0", CVAR_ARCHIVE,
                         "The units of the HUD's measures: 0 for those of the nation that built the aircraft, imperial for British and American ones and metric for the rest, 1 for metric, 2 for imperial.");

  cgi.AddCmd("chart", Cg_Chart_f, CMD_CGAME, "Show or hide the chart in flight.");
  cgi.AddCmd("chartZoomIn", Cg_ChartZoomIn_f, CMD_CGAME, "Zoom the chart in flight in, toward 2.5 km.");
  cgi.AddCmd("chartZoomOut", Cg_ChartZoomOut_f, CMD_CGAME, "Zoom the chart in flight out, toward the whole chart.");
  cgi.AddCmd("autoLevel", Cg_AutoLevel_f, CMD_CGAME, "Engage or release the auto-level, which rolls the wings level and holds the flight path level.");
  cgi.AddCmd("bombSalvo", Cg_BombSalvo_f, CMD_CGAME, "Step the bombs that a press of the release drops at once: 1, 2, 4, 8, and 1 again.");
  cgi.AddCmd("bombSight", Cg_BombSight_f, CMD_CGAME, "Look through the bomb sight of a level bomber, at where a bomb released now would fall in still air, or look away again. The wind is yours to allow for.");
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
  cgi.AddCmd("+attack2", Cg_Attack2_down_f, CMD_CGAME, "Fire the second guns, which some aircraft carry apart from their first: the Bristol Scout's side Lewis.");
  cgi.AddCmd("-attack2", Cg_Attack2_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+attack3", Cg_Attack3_down_f, CMD_CGAME, "Release a bomb, one each press.");
  cgi.AddCmd("-attack3", Cg_Attack3_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+attack4", Cg_Attack4_down_f, CMD_CGAME, "Fire a signal flare, one each press.");
  cgi.AddCmd("-attack4", Cg_Attack4_up_f, CMD_CGAME, NULL);

  // Quetoo's walk, which nothing here does. A config that began as Quetoo's binds Shift to it, and Shift is held for
  // chords: unknown, it went to the server at each press, which said so
  cgi.AddCmd("+speed", Cg_NoCommand_f, CMD_CGAME, NULL);
  cgi.AddCmd("-speed", Cg_NoCommand_f, CMD_CGAME, NULL);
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
    Cg_PreparePlayerModelView = Cg_PreparePlayerModelView_Aces;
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

    Cg_MainViewController = Cg_MainViewController_Aces;
    Cg_Stylesheet = Cg_Stylesheet_Aces;

    previous.StateDidClear = Cg_StateDidClear;
    Cg_StateDidClear = Cg_StateDidClear_Aces;

    Cg_FormatNames = Cg_FormatNames_Aces;

    Cg_WindAt = Cg_WindAt_Aces;

    Cg_PrecipitationCeiling = Cg_PrecipitationCeiling_Aces;

    Cg_SkyOvercast = Cg_SkyOvercast_Aces;

    Cg_AmbientGain = Cg_AmbientGain_Aces;

    Cg_MaterialVariant = Cg_MaterialVariant_Aces;

    Cg_WinningTeam = Cg_WinningTeam_Aces;

    previous.EntityClasses = Cg_EntityClasses;
    Cg_EntityClasses = Cg_EntityClasses_Aces;

    previous.ModelDistance = Cg_ModelDistance;
    Cg_ModelDistance = Cg_ModelDistance_Aces;
  }
}

/**
 * @brief Releases aces's menus, and restores the engine's defaults that aces replaced.
 */
void Cg_Module_Shutdown(void) {

  Cg_WaitCloudShadows();

  Cg_RestoreNameColors();

  // before the engine writes its config, which a quit does after this
  Cg_RestoreAircraft();

  // the main menu is already released, with its Fly button, and let go of the respawn menu as it was
  module.mainMenu = NULL;

  module.respawn = release(module.respawn);
  module.debrief = release(module.debrief);
  module.debriefing = module.intermission = false;
  module.viewer = release(module.viewer);
  module.respawnOpened = module.respawnShown = false;
  module.died = 0;

  // the renderer may free the aircraft's media before a level loads them anew, as `r_restart` does at the menus, and
  // the viewer would draw what was freed
  Cg_ClearAircraft();

  for (size_t i = 0; i < lengthof(defaults); i++) {
    if (*defaults[i].engine) {
      cgi.RestoreCvarDefault(defaults[i].name, defaults[i].engine);
      *defaults[i].engine = '\0';
    }
  }
}
